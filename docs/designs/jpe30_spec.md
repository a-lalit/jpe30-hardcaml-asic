# JPE-3.2 (`tt_um_jpe30`) Architecture & Micro-Architecture Specification

## 1. Overview
**JPE-3.2** is a dual-engine, deterministic, Hardcaml-generated Software-Defined Protocol Fabric ASIC targeting **IHP SG13CMOS5L (`ihp-sg13cmos5l`)** on **Tiny Tapeout `ttihp27a`** in an **8×4 tile allocation** (`1724.16 × 710.64 µm`, `1,208,172.67 µm²` core) at **60 MHz** (`16.67 ns` period).

Each of the two independent Protocol Execution Engines (`PEE0`, `PEE1`) pairs a 16-bit deterministic microcontroller core with:
- **Split-Use Hard SRAM** (`RM_IHPSG13_1P_512x16_c2_bm_bist`): addresses `0..383` store up to 384 16-bit instructions (hardware-clamped so `pc < 384` unconditionally), and addresses `384..511` provide a 128-word packet buffer accessed via `ST_PKT`, `LD_PKT`, zero-cycle SRAM auto-pull (`autopull_src=1`), and SRAM auto-push (`autopush_pkt=1`). A held 16-bit `IR` and `dout_is_code` qualifier prevent SRAM data from ever executing as instructions (`bad_exec_sticky == 0`).
- **Universal 8-Entry Programmable LUT Line-Coder (`LUT_CFG` `0x12`/`0x32`, `CODEC_EXT` `0x13`/`0x33`)**: symmetric TX encoding and hardware RX decoding (`NRZ 0xCC`, `USB NRZI 0xC3`, `IEEE 802.3 Manchester 0x99`, `G.E. Thomas Manchester 0x66`, `Differential Manchester 0x69`, `AES3/S/PDIF Biphase-Mark 0x87`).
- **Polarity-Agnostic Bit Stuffer & Destuffer (`CODEC_EXT[6:2]`)**: supports off (`0`), ones-only (`1`, USB run=6 / HDLC run=5), and both-polarity (`2`, CAN run=5) with automatic PC/OSR hold on TX and stuffed-bit suppression on RX.
- **Universal 1–32-bit MSB/LSB Programmable CRC Engine (`CRC_WIDTH_EXT` `0x16`/`0x36`, `CODEC_EXT[7]`)**: hardware-clamped width `1..32`, arbitrary 32-bit polynomial and seed, plus direct hardware inverted-CRC transmit (`OUT PINS_CRCN`).
- **Zero-Host Hardware Stream Crossbar (`SYS_CTRL[7:6]`)**: direct `PEE0_RX → PEE1_TX` (`bit 6`) and `PEE1_RX → PEE0_TX` (`bit 7`) streaming with host-priority arbitration.
- **0-Cycle Safe Pin Release & Open-Drain Bus Arbitration**: halting, resetting, or asserting `sram_load_mode` immediately drops `pins_oe` to `0` combinationally even under active USB SE0 override; `JMP COLL` detects wired-AND arbitration loss (CAN / I²C).

## 2. CSR Address Map (Host SPI / QSPI)
| Addr | Access | Name | Description |
| :--- | :--- | :--- | :--- |
| `0x00` | R/W | `SYS_CTRL` | `[0]` run PEE0, `[1]` run PEE1, `[2]` soft_rst PEE0, `[3]` soft_rst PEE1, `[4]` sram_load_mode, `[5]` QSPI host, `[6]` xbar PEE0→PEE1, `[7]` xbar PEE1→PEE0 |
| `0x01 / 0x02` | R | `PEE0/1_ERR` | `[0]` `bad_exec_sticky`, `[1]` `tx_underrun`, `[2]` `rx_overrun`, `[3]` `stack_ovf` |
| `0x04` | R | `SYS_STATUS` | `[0]` PEE0_TX_FULL, `[1]` PEE1_TX_FULL, `[2]` PEE0_RX_VALID, `[3]` PEE1_RX_VALID, `[4]` SE0, `[5]` STACK_OVF, `[6]` PEE0_IRQ, `[7]` PEE1_IRQ |
| `0x0A..0x0B` | R | `SRAM_RD_LO/HI` | 16-bit SRAM readback data |
| `0x0E..0x0F` | R | `PEE0_PC / PEE1_PC` | Lower 8 bits of engine PC |
| `0x10..0x11 / 0x30..0x31` | W | `PEE0/1_CFG` | Shift direction, codec/stuff/DPLL flags, `nco_pace_en`, `autopull_en`, `autopull_src` |
| `0x12 / 0x32` | W | `PEE0/1_LUT_CFG` | 8-entry programmable line-coder truth table `LUT[(prev<<2)\|(d<<1)\|phase]` |
| `0x13 / 0x33` | W | `PEE0/1_CODEC_EXT` | `[0]` lut_en, `[1]` lut_2phase, `[3:2]` stuff_mode, `[6:4]` stuff_len (1..7), `[7]` crc_msb_first |
| `0x14..0x15 / 0x34..0x35` | W | `PEE0/1_CLKDIV` | 16-bit fractional NCO phase increment |
| `0x16 / 0x36` | W | `PEE0/1_CRC_WIDTH_EXT` | `[5:0]` CRC width `1..32`, `[6]` `autopush_en`, `[7]` `autopush_pkt` |
| `0x17 / 0x37` | W | `PEE0/1_IO_EXT` | `[3:0]` `rx_pin_sel` (0..9 selects `ui[2:7]` or `uio[4:7]` for decoded `IN` & DPLL resync) |
| `0x18..0x1B / 0x38..0x3B` | W | `PEE0/1_CRC_POLY` | 32-bit programmable CRC polynomial |
| `0x1C..0x1F / 0x3C..0x3F` | W | `PEE0/1_CRC_SEED` | 32-bit programmable CRC initial seed |
| `0x20 / 0x40` | W | `PEE0/1_TX_FIFO` | Push byte to 16-byte atomic TX FIFO |
| `0x24 / 0x44` | R | `PEE0/1_RX_FIFO` | Pop byte from 16-byte atomic RX FIFO |

## 3. Electrical & Board Interface Notes
- **Demo-Board I/O Voltage**: The Tiny Tapeout `ttihp27a` demo board exposes **3.3 V CMOS digital I/O** on the Pmod headers (the IHP SG13CMOS5L core supply is `1.2 V` nominal on-die behind the Tiny Tapeout I/O ring). **Do not** add 1.2 V level shifters for 3.3 V Pmods; only add level shifters when interfacing with 5 V logic or protocol-specific transceivers (e.g., CAN, RS-485, Ethernet magnetics).
- **Host SPI Clocking**: Recommended host SPI read ceiling is `f_sclk_max = 4 MHz` (due to uniform 3-FF CDC alignment on `HOST_CS_N`, `HOST_SCLK`, and `HOST_IO[3:0]`).
- **Clock Accuracy for 10BASE-T**: The RP2350 demo-board oscillator can sit near ~+92 ppm; use an external ±50 ppm 60 MHz clock source for IEEE 802.3 (±100 ppm) 10BASE-T compliance.

## 4. Verification Scope (Simulated vs. Bounded-Checked vs. Modelled vs. Untested)
- **Simulated (RTL & Post-Route Gate-Level)**: **23/23** Cocotb external-pin tests (`T1`–`T23` in `test/test.py`) run on both Icarus Verilog RTL and the post-route gate-level netlist (`gl_test`), plus Verilator `-Wall` (`0` warnings) and the 50-program OCaml `Cyclesim` lockstep fuzzer (`hardcaml/test/test_hardcaml_sim.ml`).
- **Bounded-Checked (RTL Formal)**: 7 safety assertions in `formal/jpe32_formal.sv` proven directly on the generated Verilog via Yosys SAT at **BMC depth 20** (`bad_exec_sticky == 0`, `pc < 384`, halt/reset `pins_oe == 0`, `sram_data_addr >= 384`, FIFO count `∈ [0, 16]`).
- **Modelled (Not Foundry Sign-Off / Not RTL Equivalence)**: Lean 4 (`formal/Jpe30Spec.lean`, 29 theorems, `0 sorry`) verifies mathematical properties of an abstract model (not linked by equivalence proof to RTL). SPICE (`spice/run_jpe30_spice.py`, 5/5) uses hand-written behavioral BSIM4 cards for illustrative PVT/RC checks (not IHP foundry PDK sign-off).
- **Untested**: Physical silicon bring-up, analog Pmod signal integrity (USB eye, Ethernet return loss, real CAN bus transceiver delays), and unbounded (`k`-induction / full-depth) RTL formal equivalence.

## 5. Collision & Arbitration Behavior (Verified in `T22`)
1. **Host SPI vs. Stream Crossbar (`SYS_CTRL[7:6]`)**: `xbar_0to1_xfer` and `xbar_1to0_xfer` are gated by `~host_tx_push & ~host_rx_pop & ~soft_rst_p0 & ~soft_rst_p1`. On any cycle where the host pushes to the destination TX FIFO or pops from the source RX FIFO, the host wins unconditionally and the crossbar defers to the next cycle with zero dropped or duplicated bytes.
2. **Wired-AND Bus Collision (`JMP COLL`)**: `pee0_coll = ~pee0_pins_oe[0] & ~bidir_in_s2[0]` (`uio[4]`) and `pee1_coll = ~pee1_pins_oe[0] & ~bidir_in_s2[2]` (`uio[6]`). Because `bidir_in_s2` passes through a 2-FF input synchronizer, firmware releasing open-drain from dominant (`oe=1`) to recessive (`oe=0`) must wait **≥ 3 cycles** (`dly >= 3`) before executing `JMP COLL` so the synchronizer reflects the released bus rather than the engine's prior dominant drive. PEE0 and PEE1 collision wires are completely independent.
3. **Host `sram_load_mode` vs. Running Engine**: Asserting `SYS_CTRL[4] = 1` immediately gates `run_en = 0` for both engines and drops `pins_oe = 0` combinationally in 0 cycles, giving the host exclusive SRAM access without partial-instruction hazards.
4. **Single-Port SRAM Arbitration & `CFG DPTR_SET`**: Within each engine, explicit `ST_PKT`/`LD_PKT` and `autopush_pkt` take priority over `want_code_fetch`, and `want_code_fetch` takes priority over background `pkt_pref_issue`. Executing `CFG DPTR_SET` clears `pkt_pref_valid`, guaranteeing the next `OUT` with `autopull_src=1` stalls cleanly (`is_sram_ap_stall`) and fetches the newly addressed byte rather than stale prefetched data.
5. **Atomic Simultaneous FIFO Push + Pop**: Simultaneous push and pop on a full (`count == 16`) FIFO preserves `count == 16` without data loss; simultaneous push and pop on an empty (`count == 0`) FIFO performs only the push (`count == 1`).
