# JPE-3.2 Instruction Set Architecture (ISA) & Assembler Reference

Each of the two independent Protocol Execution Engines (`PEE0`, `PEE1`) in `tt_um_jpe30` executes a deterministic **16-bit fixed-width ISA** out of its dedicated `512×16`-bit IHP CMOS5L hard SRAM macro (`RM_IHPSG13_1P_512x16_c2_bm_bist`).

---

## 1. Architectural State & Memory Map

| Resource | Width / Depth | Notes |
| :--- | :--- | :--- |
| **Instruction SRAM** | `384 × 16-bit` (`0x000..0x17F`) | Hardware-clamped `PC < 384` (formally proved in `formal/jpe32_formal.sv`). |
| **Packet Buffer SRAM** | `128 × 16-bit` (`0x180..0x1FF`, addresses `384..511`) | Accessed via `ST_PKT`/`LD_PKT` or SRAM auto-pull/auto-push (`128` usable bytes via 8-bit `OSR`/`ISR`). Hardware guarantees `sram_data_addr >= 384`. |
| **Registers** | `X[7:0]`, `Y[7:0]`, `OSR[7:0]`, `ISR[7:0]`, `DPTR[6:0]` | General counters, shift registers, and 7-bit packet-buffer pointer (`384 + DPTR`). |
| **CALL Stack** | `2 × 9-bit` | `CALL` pushes return PC; `RET` pops. Overflow sets sticky `stack_ovf` and suppresses the jump. |
| **TX / RX FIFOs** | `16 × 8-bit` each (FWFT) | Atomic simultaneous push+pop when full; count provably bounded to `[0, 16]`. |
| **Held Instruction Register (`IR`)** | `16-bit` + `ir_is_code` / `dout_is_code` | Decouples instruction execution from SRAM data reads (`LD_PKT`, auto-pull prefetch). Formal property `bad_exec_sticky == 0` guarantees SRAM data is never executed as code. |
| **Line Coder (`LUT_CFG`)** | `8-bit` LUT indexed by `(prevWire, dataBit, phase)` | NRZ (`0xCC`), NRZI (`0xC3`), IEEE 802.3 Manchester (`0x99`), G.E. Thomas (`0x66`), Diff Manchester (`0x69`), AES3 Biphase-Mark (`0x87`). |
| **Bit Stuffer / Destuffer** | `off`, `onesOnly` (`len=5/6`), `bothPolarities` (`len=5`) | Auto-holds `PC` and `OSR` on stuff bit insertion; strips stuffed bits on RX. |
| **CRC / LFSR Engine** | `1..32-bit`, MSB-first or LSB-first | Programmable `CRC_POLY`, `CRC_SEED`, `CRC_WIDTH_EXT`. Direct TX via `OUT PINS_CRCN`. |
| **Fractional NCO / DPLL** | `16-bit` accumulator + `16-bit` `CLKDIV_INC` | Optional cycle pacing (`cfg_reg[13] = nco_pace_en`); `dpll_tick` on overflow; edge phase-lock via `rx_pin_sel`. |

---

## 2. Side-Set vs. Delay Field (`bits [12:10]`)

All non-`JMP` instructions share a 3-bit field `side_dly = instr[12:10]`. The engine configuration register `cfg_reg[1:0]` (`ss_bits ∈ {0, 1, 2}`) partitions those 3 bits between **side-set pin outputs** and **post-instruction delay cycles**:

| `ss_bits` (`cfg_reg[1:0]`) | Side-Set Bits | Delay Bits (`dly`) | Delay Range |
| :---: | :---: | :---: | :---: |
| `0` | None | `instr[12:10]` (3 bits) | `0..7` cycles |
| `1` | `instr[12]` → `pout[1]` | `instr[11:10]` (2 bits) | `0..3` cycles |
| `2` | `instr[12:11]` → `pout[2:1]` | `instr[10]` (1 bit) | `0..1` cycles |

Side-set updates take effect on the execution cycle of the instruction (simultaneously with the instruction's primary action). Delay `dly` stalls the *next* instruction for `dly` ticks after the current instruction completes.

---

## 3. 16-Bit Instruction Encodings

### `000` — `JMP` / `CALL`
```
15:13 = 3'b000 | 12 = call | 11:9 = cond[2:0] | 8:0 = addr[8:0] (0..383)
```
- `call = 0`: branch to `addr`. `call = 1`: push return PC onto 2-deep stack and branch to `addr` (if stack full, sets `stack_ovf` and does not branch).
- **Conditions (`cond`)**:
  - `0`: always
  - `1`: `!X` (`X == 0`)
  - `2`: `X--` (branch if `X != 0`, then decrement `X`)
  - `3`: `!Y` (`Y == 0`)
  - `4`: `Y--` (branch if `Y != 0`, then decrement `Y`)
  - `5`: `PIN` (`pins_in[cfg_reg[7:5]] == 1`)
  - `6`: `SE0` (USB single-ended zero detected)
  - `7`: `COLL` (wired-AND bus collision detected)
- **Cycle cost**: `1` tick if not taken; `2` ticks if taken (`1` execute + `1` SRAM fetch refill). Does **not** use `side_dly`.

### `001` — `WAIT`
```
15:13 = 3'b001 | 12:10 = side_dly | 9 = pol | 8:7 = src[1:0] | 6:4 = idx[2:0] | 3:0 = 0
```
- Stalls until condition is met:
  - `src = 0`: `pins_in[idx] == pol` (level)
  - `src = 1`: edge on `pins_in[idx]` (`pol=1` rising, `pol=0` falling; combines live edge with NCO-latched edge so edges between NCO ticks are never missed)
  - `src = 2`: `irq_in` / peer trigger
  - `src = 3`: `se0_detect == pol`
- **Cycle cost**: `1 + wait_cycles + dly` ticks.

### `010` — `IN` (Single-Bit or Multi-Bit Shift + Auto-Push)
```
15:13 = 3'b010 | 12:10 = side_dly | 9:7 = src[2:0] | 6:2 = cnt[4:0] | 1 = crc | 0 = cod
```
- **`src`**:
  - `0` (`PINS`): shifts 1 bit from the pin selected by `rx_pin_sel` (`io_ext[3:0]`, default `ui[2]` for PEE0 / `ui[5]` for PEE1; `6` selects `uio[4]`/`uio[6]` for USB `D+` / I²C `SDA`).
  - `1` (`X`), `2` (`Y`), `3` (`ZERO`), `4` (`MBOX`), `5` (`SDA` = `pins_in[6]`).
- **`cnt`**: `1..31` shifts `cnt` bits; `0` shifts `32` bits. Multi-bit `IN` holds `PC` and `IR` across all bits (`in_rem`) with zero loop overhead.
- **`cod = 1`**: passes incoming bit through the programmed line-code decoder and bit-destuffer (stuffed bits are automatically dropped without incrementing `in_rem` or `isr_bits_cnt`).
- **`crc = 1`**: feeds the decoded data bit into the hardware CRC/LFSR.
- **Auto-push** (`crc_width_ext[6] = 1`): every 8th accepted bit automatically pushes the completed byte (`next_isr_shift`) to RX FIFO (`crc_width_ext[7] = 0`) or SRAM packet buffer `384 + DPTR` (`crc_width_ext[7] = 1`, auto-incrementing `DPTR`). Sets sticky `rx_overrun` if RX FIFO is full.
- **Cycle cost**: `N * (1 + dly)` ticks for `N` data bits (plus `1` tick per destuffed bit when `cod = 1`).

### `011` — `OUT` (Single-Bit or Multi-Bit Shift + Auto-Pull + Hardware CRC)
```
15:13 = 3'b011 | 12:10 = side_dly | 9:7 = dst[2:0] | 6:2 = cnt[4:0] | 1 = crc | 0 = cod
```
- **`dst`**:
  - `0` (`PINS`): drives `pout[0]` (and differential `pout[4:5]` + `poe[1:0]=2'b11` when `usb_diff` is enabled).
  - `1` (`PINDIRS` / open-drain): drives `poe[0] = ~out_bit` (for I²C / 1-Wire / CAN).
  - `2` (`X`): `X ← OSR`.
  - `3` (`Y`): `Y ← OSR`.
  - `4` (`PC`): computed jump `PC ← clamp(OSR)`.
  - `6` (`PINS_CRCN`): shifts **inverted hardware CRC bits** (`~crc_val`) directly to `pout[0]` (and `pout[4:5]` if `usb_diff`), LSB-first or MSB-first per `crc_msb_first`, with zero `PULL`/`ALU INV` overhead!
- **`cnt`**:
  - `cnt = 1`: executes a single phase (100% legacy-compatible; 2-phase Manchester consumes 1 half-bit per `OUT cnt=1`).
  - `cnt = 2..31`, or `cnt = 0` (`32`): holds `PC` and `IR` for `N` complete data bits (for 2-phase codes such as IEEE 802.3 Manchester, automatically emits both half-bit phases per bit with identical `dly` spacing).
- **Auto-pull** (`cfg_reg[14] = 1`): when `osr_bits_rem == 0`, reloads `OSR` on the **exact same edge** that shifts out bit 0 of the next byte — from TX FIFO (`cfg_reg[15] = 0`) or from the background-prefetched SRAM packet buffer (`cfg_reg[15] = 1`). On underrun, aborts multi-bit `OUT` and sets sticky `tx_underrun`.
- **Bit-stuffing** (`cod = 1` + stuffer enabled): automatically inserts a stuffed bit and holds `OSR`/`out_rem` for 1 symbol with zero software overhead.
- **Cycle cost**: `N * phases * (1 + dly)` ticks (plus `1` symbol per inserted stuff bit).

### `100` — `FIFO` / `ST_PKT` / `LD_PKT`
```
15:13 = 3'b100 | 12:10 = side_dly | 9 = pull | 8 = block | 7 = 0 | 6:4 = sel[2:0] | 3:0 = 0
```
- **`pull = 1` (`PULL`)**:
  - `sel = 0`: pop TX FIFO → `OSR` (`osr_bits_rem ← 8`). If `block = 1` and TX FIFO empty, stalls until data arrives.
  - `sel = 1`: `OSR ← mbox_in`.
  - `sel = 2..5`: `OSR ← crc_val[7:0]`, `[15:8]`, `[23:16]`, `[31:24]`.
  - `sel = 6` (`LD_PKT`): 1-cycle SRAM read from `384 + DPTR` → `OSR`, increments `DPTR`. Hardware clears `ir_valid` and captures the SRAM response outside `dly_cnt` and `pace_stall`, so `LD_PKT` is immune to data-as-code execution across all `dly = 0..7`, paced and unpaced.
  - `sel = 7`: `OSR ← 0`.
- **`pull = 0` (`PUSH`)**:
  - `sel = 0`: push `ISR` → RX FIFO (`isr_bits_cnt ← 0`). If `block = 1` and RX FIFO full, stalls.
  - `sel = 1`: `mbox_out ← ISR`.
  - `sel = 6` (`ST_PKT`): 1-cycle SRAM write `SRAM[384 + DPTR] ← ISR`, increments `DPTR`.
- **Cycle cost**: `1 + dly` ticks (`2 + dly` for `ST_PKT`; `3 + dly` for `LD_PKT` including 1-cycle SRAM read + 1-cycle code refill).

### `101` — `ALU` / `RET`
```
15:13 = 3'b101 | 12:10 = side_dly | 9:7 = dst[2:0] | 6:4 = op[2:0] | 3:1 = src[2:0] | 0 = 0
```
- **`dst`**: `0=X`, `1=Y`, `2=ISR`, `3=OSR`, `4=RET` (pops return PC from stack; `1` tick if stack empty, `2` ticks if popped), `5=DPTR`.
- **`src`**: `0=X`, `1=Y`, `2=ISR`, `3=OSR`, `4=PINS_IN`, `5=CRC[7:0]`, `6=MBOX_IN`, `7=0`.
- **`op`**: `0=MOV`, `1=INV (~src)`, `2=XOR (X ^ src)`, `3=AND (X & src)`, `4=INC (src+1)`, `5=DEC (src-1)`, `6=BITREV8`, `7=MOV`.
- **Cycle cost**: `1 + dly` ticks (`2` ticks for taken `RET`).

### `110` — `SET`
```
15:13 = 3'b110 | 12:10 = side_dly | 9:7 = dst[2:0] | 6:2 = imm5[4:0] | 1:0 = 0
```
- **`dst`**:
  - `0` (`PINS`): sets `pout[4:0] ← imm5` (in `usb_diff` mode, `imm5=0` drives `SE0`, else drives differential `J`/`K`).
  - `1` (`PINDIRS`): if `imm5[2]=1`, updates `poe[1] ← imm5[1]`; else updates `poe[1:0] ← imm5[1:0]`.
  - `2` (`X`): `X ← imm5`.
  - `3` (`Y`): `Y ← imm5`.
  - `4` (`IRQ`): `irq_out ← imm5[0]`.
  - `5` (`USB_PINS`): `pout[4] ← imm5[0]`, `pout[5] ← imm5[1]`.
  - `6` (`DPTR`): `DPTR ← imm5`.
- **Cycle cost**: `1 + dly` ticks.

### `111` — `CFG`
```
15:13 = 3'b111 | 12:10 = side_dly | 9:7 = sub[2:0] | 6:2 = imm5[4:0] | 1:0 = 0
```
- `sub = 0`: `CRC_INIT` (loads `crc_val ← crc_seed`, clears `crc_bit_idx` and stuffer state).
- `sub = 1`: `STUFF_CLR` (clears bit-stuffer/destuffer state).
- `sub = 2`: `PHASE_CLR` (resets `manch_phase ← 0`, `nrzi_state ← imm5[0]`).
- `sub = 3`: `DPTR_RST` (`DPTR ← 0`, invalidates auto-pull SRAM prefetch buffer).
- **Cycle cost**: `1 + dly` ticks.

---

## 4. Host SPI Control & Status Register Map

Host SPI Mode 0 frames: `[1'b1 (W) / 1'b0 (R), addr[6:0]]` followed by data byte(s).

| Addr | Name | Access | Description |
| :---: | :--- | :---: | :--- |
| `0x00` | `SYS_CTRL` | R/W | `[0]` run PEE0, `[1]` run PEE1, `[2]` soft_rst PEE0, `[3]` soft_rst PEE1, `[4]` host SRAM access, `[5]` QSPI mode, `[7:6]` crossbar (`01`: PEE0→PEE1, `10`: PEE1→PEE0). |
| `0x01` | `SYS_STATUS` | R | `[0]` PEE0 IRQ, `[1]` PEE1 IRQ, `[2]` PEE0 TX full, `[3]` PEE0 RX empty, `[4]` PEE1 TX full, `[5]` PEE1 RX empty, `[6]` PEE0 `stack_ovf`, `[7]` PEE1 `stack_ovf`. |
| `0x02` | `CHIP_ID` | R | Fixed `0x30` (JPE-3.x family). |
| `0x06` / `0x07` | `PEE0_STATUS` / `PEE1_STATUS` | R | `[0]` sticky `tx_underrun`, `[1]` sticky `rx_overrun`, `[2]` sticky `bad_exec_sticky`, `[3]` `stack_ovf`, `[4]` `pc_dbg[8]`. |
| `0x08`–`0x0C` | `SRAM_*` | R/W | `0x08` addr_lo, `0x09` `[0]` addr_hi / `[1]` sram_sel / `[7]` read trigger, `0x0A`/`0x0B` rdata lo/hi, `0x0C` auto-incrementing 16-bit stream write. |
| `0x10`/`0x30` | `PEE0/1_CFG_LO` | R/W | `[1:0]` `ss_bits`, `[2]` `shift_r`, `[4:3]` `line_mode`, `[7:5]` `jmp_pin`. |
| `0x11`/`0x31` | `PEE0/1_CFG_HI` | R/W | `[0]` `usb_diff`, `[2:1]` `crc_width`, `[3]` `stuff_en`, `[4]` `dpll_en`, `[5]` `nco_pace_en`, `[6]` `autopull_en`, `[7]` `autopull_src` (`0`=FIFO, `1`=SRAM). |
| `0x12`–`0x13` / `0x32`–`0x33` | `CLKDIV_INC` | R/W | 16-bit fractional NCO increment (`inc = round(65536 * f_tick / f_clk)`). |
| `0x14` / `0x34` | `CODEC_EXT` | R/W | `[0]` `lut_en`, `[2:1]` `stuff_mode_ext` (`01`=onesOnly, `10`=bothPolarities), `[5:3]` `stuff_len`, `[6]` `crc_msb_first`, `[7]` `two_phase_en`. |
| `0x15` / `0x35` | `LUT_CFG` | R/W | 8-entry line-coder LUT (`0xCC` NRZ, `0xC3` NRZI, `0x99` 802.3 Manchester, `0x66` G.E. Thomas, `0x69` Diff Manch, `0x87` AES3). |
| `0x16` / `0x36` | `CRC_WIDTH_EXT` | R/W | `[5:0]` exact CRC width (`1..32`, `0` = legacy `crc_width`), `[6]` `autopush_en`, `[7]` `autopush_pkt` (`0`=FIFO, `1`=SRAM). |
| `0x17` / `0x37` | `IO_EXT` | R/W | `[3:0]` `rx_pin_sel` (`0`=`ui[2]`/`ui[5]`, `6`=`uio[4]`/`uio[6]` USB `D+` / I²C `SDA`). |
| `0x18`–`0x1F` / `0x38`–`0x3F` | `CRC_POLY` / `CRC_SEED` | R/W | 32-bit little-endian CRC polynomial and initial seed. |
| `0x20`–`0x23` | `FIFO` | R/W | `0x20` PEE0 TX push, `0x21` PEE0 RX pop, `0x22` PEE1 TX push, `0x23` PEE1 RX pop. |

---

## 5. Text Assembler (`sw/jpe_asm.py`)

`sw/jpe_asm.py` provides both a **two-pass text assembler** (`assemble_text()` and CLI `python3 sw/jpe_asm.py assemble <file.jpe>`) with labels, comments (`;` or `#`), and strict operand range validation on every field (rejecting out-of-range `addr`, `imm5`, `cnt`, `dly`, `dst`, `src`, or undefined labels with `ValueError`).

Example — **Zero-Overhead 10BASE-T Ethernet TX** (unpaced, `dly=2` → exact 3 clocks/half-bit, SRAM auto-pull + direct `PINS_CRCN`):

```asm
; 10BASE-T 10 Mbps Manchester TX from SRAM packet buffer (384..511)
        CFG DPTR_RST                ; reset packet buffer pointer
        CFG CRC_INIT                ; seed CRC-32 = 0xFFFFFFFF
        CFG PHASE_CLR 0             ; reset Manchester phase
        OUT PINS, 32, cod=1, crc=1, dly=2    ; 4 payload bytes via SRAM auto-pull
        OUT PINS_CRCN, 32, cod=1, dly=2      ; 4 inverted CRC-32 FCS bytes directly from HW
        SET IRQ, 1                  ; notify host
done:   JMP done
```

Example — **UART 8N1 Receiver** (NCO-paced, `rx_pin_sel=0`, auto-push to RX FIFO):

```asm
loop:   WAIT FALL, 0                ; wait for start-bit falling edge
        IN PINS, 8, dly=0           ; sample 8 data bits + auto-push byte on bit 8
        SET IRQ, 1                  ; signal byte ready
        JMP loop
```

---

## 9. Collision & Arbitration Rules (Verified in `T22`)

| Collision Path | Hardware Resolution Rule | Firmware / Software Requirement |
| :--- | :--- | :--- |
| **Host SPI vs. Stream Crossbar** | Host SPI push/pop has strict combinational priority (`~host_tx_push & ~host_rx_pop`). The crossbar yields on the collision cycle and transfers on the next cycle with zero lost or duplicated bytes. | None; safe to push/pop FIFOs while `SYS_CTRL[7:6]` is active. |
| **Wired-AND Bus (`JMP COLL`)** | `pee0_coll = ~pee0_pins_oe[0] & ~bidir_in_s2[0]` (`uio[4]`), `pee1_coll = ~pee1_pins_oe[0] & ~bidir_in_s2[2]` (`uio[6]`). Independent per engine. | After releasing open-drain `PINDIRS 1→0`, wait **≥ 3 cycles** (`dly >= 3`) before `JMP COLL` so the 2-FF input synchronizer settles. |
| **Host `sram_load_mode` vs. Engine** | Setting `SYS_CTRL[4] = 1` immediately forces `run_en = 0` on both engines and drops `pins_oe = 0` combinationally in 0 cycles, granting exclusive host SRAM access. | Clear `SYS_CTRL[4] = 0` to resume engines from `PC = 0`. |
| **Single-Port SRAM & `CFG DPTR_SET`** | Priority order: `ST_PKT`/`LD_PKT`/`autopush_pkt` > `want_code_fetch` > background `pkt_pref_issue`. `CFG DPTR_SET` clears `pkt_pref_valid`, and `is_sram_ap_stall` stalls `OUT` until the new `DPTR` byte is prefetched. | Avoid mixing `ST_PKT`/`autopush_pkt` and `autopull_src=1` on the same engine simultaneously because they share `DPTR[6:0]`. |
| **Simultaneous FIFO Push + Pop** | On a full FIFO (`count == 16`), simultaneous push+pop preserves `count == 16` without dropping data. On an empty FIFO (`count == 0`), only push executes (`count == 1`). | None; handled atomically in `jpe_fifo.ml`. |
