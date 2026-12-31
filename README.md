# JPE-3.2 (`tt_um_jpe30`) — Hardcaml Universal Protocol Fabric ASIC

[![GDS + Precheck + GL Sim](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/gds.yaml/badge.svg)](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/gds.yaml)
[![RTL Tests (21/21)](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/test.yaml/badge.svg)](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/test.yaml)
[![Formal + Lockstep + Regen](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/formal.yaml/badge.svg)](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/formal.yaml)
[![Behavioral SPICE](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/spice.yaml/badge.svg)](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/spice.yaml)
[![Docs](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/docs.yaml/badge.svg)](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/docs.yaml)

**Submission for the [Jane Street Protocol Emulator ASIC Competition](https://blog.janestreet.com/protocol-emulator-asic-competition/)**  
**Process & Shuttle:** IHP 130nm CMOS5L (`ihp-sg13cmos5l`) · Tiny Tapeout `ttihp27a` · **8×4 tiles** (`1724.16 × 710.64 µm`) · **60 MHz** (`16.67 ns`) · **3.3 V demo-board I/O** (`1.2 V` on-die core)  
**HDL & Assembler:** Written in **[Hardcaml](https://hardcaml.org/)** (OCaml) → generated Verilog (`src/tt_um_jpe30_hardcaml.v`, CI-verified against regeneration diff) · Two-pass text assembler (`sw/jpe_asm.py`) · Full ISA reference (`docs/ISA.md`)  
**Interactive 3D GDS Viewer:** [a-lalit.github.io/jpe30-hardcaml-asic](https://a-lalit.github.io/jpe30-hardcaml-asic/) · **License:** Apache-2.0

## 1. Architecture: Five Universal Composable Primitives

Instead of hardcoding fixed peripherals, **JPE-3.2** pairs two independent 16-bit Protocol Execution Engines (`PEE0`, `PEE1`) and dual `512×16`-bit IHP hard SRAM macros (`RM_IHPSG13_1P_512x16_c2_bm_bist`) with five programmable hardware primitives:

1. **Universal 8-Entry LUT Line-Coder (`LUT_CFG`)**: Indexed by `(prevWire, dataBit, phase)`, implementing NRZ (`0xCC`), USB/HDLC NRZI (`0xC3`), IEEE 802.3 Manchester (`0x99`), G.E. Thomas Manchester (`0x66`), Differential Manchester (`0x69`), and AES3/SPDIF Biphase-Mark (`0x87`).
2. **Polarity-Agnostic Bit-Stuffer & Destuffer (`CODEC_EXT`)**: `off`, `onesOnly` (USB `len=6`, HDLC `len=5`), and `bothPolarities` (CAN `len=5`) with automatic `PC`/`OSR` repeat on TX and automatic bit-drop on RX.
3. **1–32-Bit Programmable CRC/LFSR + Direct `OUT PINS_CRCN`**: Hardware MSB-first or LSB-first CRC (CAN CRC-15, SD CRC-7, SMBus CRC-8, USB CRC-5/16, Ethernet CRC-32) with zero-overhead direct inverted-CRC wire shifting (`OUT PINS_CRCN`).
4. **Zero-Overhead Multi-Bit `OUT`/`IN` + Auto-Pull/Auto-Push + Split-SRAM Packet Buffer**: Multi-bit `OUT cnt=N` and `IN cnt=N` (`1..32` bits), zero-cycle reload from TX FIFO or background-prefetched `SRAM[384..511]` packet buffer, zero-cycle auto-push to RX FIFO or SRAM, and a 4-bit `rx_pin_sel` mux (`io_ext[3:0]`) allowing decoded `IN` to sample `uio[4]`/`uio[6]` (USB `D+` / I²C `SDA`).
5. **Zero-Host Hardware Stream Crossbar (`SYS_CTRL[7:6]`)**: Pipes `PEE0_RX_FIFO ↔ PEE1_TX_FIFO` directly in silicon.

## 2. Protocol Capability Matrix (20 / 20 External-Pin Cocotb PASS)

All protocol tests below decode directly from external chip pins (`uo_out`, `uio_out`, `uio_oe`) without reading DUT internals:

| Protocol | Direction | Verified Rate @ 60 MHz | Test | External Hardware (Pmod) |
| :--- | :---: | :--- | :---: | :--- |
| **USB 1.1 Low-Speed** | TX + RX | **1.500 Mbps** exact (`40 clk/bit`, NCO `inc=1638`, ±1.5% RX clock offset + jitter) | `T6`, `T18`, `T20`, `T21` | 1.5 kΩ `D-` pull-up + 22–33 Ω series resistors |
| **10BASE-T Ethernet** | TX | **10.000 Mbps** exact (`3 clk/half-bit`, unpaced `dly=2`, 100% edges 3 or 6 clk, SRAM auto-pull + HW CRC-32) | `T7`, `T19` | Magnetics / diff driver + ±50 ppm 60 MHz osc |
| **UART 8N1** | TX + RX | **7.500 Mbps** TX (`8 clk/bit`), **1.500 Mbps** RX (±2% clock offset + jitter) | `T3`, `T20` | None (3.3 V CMOS) or RS-232/485 transceiver |
| **SPI Modes 0 & 3** | Master + Target RX | **5.000 Mbps** Master / **3.750 Mbps** Target RX (jittered SCK) | `T4`, `T20` | None (3.3 V CMOS) |
| **I²C** | Master TX + RX + ACK | **1.000+ Mbps** (with 18-cycle slave clock stretching + ACK) | `T5`, `T20` | External pull-up resistors to 3.3 V |
| **IEEE 1149.1 JTAG** | Master (full TAP) | **3.000 Mbps** (firmware-only TAP FSM) | `T9` | None (3.3 V CMOS) |
| **Dallas 1-Wire** | Master TX + RX | Standard / Overdrive (open-drain Reset/Presence + R/W) | `T10` | External pull-up resistor to 3.3 V |
| **CAN 2.0A/B** | TX + Arbitration | Up to **1.000 Mbps** (5-bit polarity-agnostic stuffing, CRC-15, wired-AND `JMP COLL`) | `T11`, `T12` | External 3.3 V CAN transceiver |
| **AES3 / Diff Manchester** | TX (LUT-only) | Up to **10.000 Mbps** (register config only: `0x87`, `0x69`) | `T13` | Line driver / transformer if coax |
| **Split-SRAM + Crossbar** | Bridge / Replay | `60 MHz` internal (`128`-byte buffer + zero-host `PEE0 → PEE1`) | `T14`, `T17` | None |

## 3. Two Bugs Caught by Adversarial Review — And How We Proved Them Out

Independent adversarial review of earlier revisions caught two serious bugs that passed the original unit tests:

1. **SRAM Data-as-Code Execution Hijack (`LD_PKT` with `dly > 0`)**: Reordering the delay countdown inside `pkt_rd_wait` caused `LD_PKT dly=2` reading byte `0x07` from the packet buffer to leak `0x07` into the instruction decoder as `JMP 7`, allowing received packet data to hijack control flow.  
   **Fix & Formal Proof**: JPE-3.2 adds a held 16-bit instruction register (`ir`) with explicit `dout_is_code` / `ir_is_code` qualification and captures `pkt_rd_wait` / `pkt_pref_wait` outside `dly_cnt` and `pace_stall`. A dedicated hardware assertion signal `bad_exec = exec_en & ~cur_is_code` (latched in `pee*_status[2]`) is now **formally proved `== 0` directly on the generated Verilog** (`formal/jpe32_formal.sv`, Yosys SAT BMC-20) and regression-tested across all 16 `dly=0..7 × {unpaced, paced}` combinations in `T17` plus 50 random programs in the OCaml lockstep fuzzer.
2. **USB Low-Speed & 10BASE-T Wire Timing Stretch**: Single-bit `OUT` + `JMP` loops cost 3 ticks per bit and ~6 ticks at byte boundaries, stretching 10BASE-T Manchester edges to 7–11 clocks and inserting extra bits into 1.5 Mbps USB packets (masked previously because `T6` ran unpaced).  
   **Fix**: JPE-3.2 implements multi-bit `OUT cnt=N`, zero-cycle FIFO/SRAM auto-pull with sticky `tx_underrun`, and direct hardware inverted-CRC transmit (`OUT PINS_CRCN`). External-pin wire monitors now verify **48/48 exact USB LS bits at 40 clocks/bit (`0x80, 0xC3, ...`)** (`T18`) and **92/92 10BASE-T edges strictly 3 or 6 clocks** (`T19`).

## 4. Verification Architecture (Four Independent Layers)

| Layer | Scope & Tooling | What It Verifies (and Does Not Verify) |
| :--- | :--- | :--- |
| **1. RTL Formal Proofs** | `formal/jpe32_formal.sv` · Yosys SAT (`BMC-20`) directly on `src/tt_um_jpe30_hardcaml.v` | Proves `bad_exec_sticky == 0`, `pc < 384`, `(!run_en \|\| soft_rst) => pins_oe == 0`, `sram_data_addr >= 384`, and `jpe_fifo` count `∈ [0, 16]` with exact `empty`/`full`. |
| **2. OCaml Lockstep Fuzzer + Regen Check** | `hardcaml/test/test_hardcaml_sim.ml` · `dune runtest` + CI `git diff --exit-code` | Independent OCaml instruction-level reference model run in cycle-accurate lockstep against Hardcaml `Cyclesim` across 50 random programs (6,000 cycles, 121 `LD_PKT`, 0 mismatches). CI regenerates Verilog from Hardcaml and fails on any diff. |
| **3. External-Pin Cocotb RTL + Gate-Level** | `test/test.py` (`21/21`) · Icarus Verilog + Verilator `-Wall` (`0` warnings) | Wire-level edge-timing and bit-exact protocol decoders (TX + RX with clock offset & jitter) reading external pins only, run on both RTL and post-route gate-level netlist. |
| **4. Algorithmic Proofs & Behavioral SPICE** | `formal/Jpe30Spec.lean` (29 theorems, `0 sorry`) · `spice/run_jpe30_spice.py` (5/5) | Lean 4 proves mathematical properties of the LUT line-coder, bit-stuffer invertibility, and SRAM partitioning (separate abstract model, not RTL equivalence). SPICE uses behavioral BSIM4 cards for illustrative PVT/RC sanity checks (not foundry IHP sign-off). |

## 5. Reproducibility

```bash
# 1. RTL Formal Proofs directly on generated Verilog (7 assertions, BMC-20)
yosys -q -p "read_verilog -sv -formal src/tt_um_jpe30_hardcaml.v formal/jpe32_formal.sv; prep -top jpe32_formal; flatten; memory_map; opt -fast; async2sync; dffunmap; sat -verify -prove-asserts -seq 20 -set-init-zero"

# 2. Hardcaml Cyclesim + 50-Program OCaml Lockstep Fuzzer + Verilog Regen Check
cd hardcaml && dune build && dune runtest && dune exec bin/generate.exe -- ../src/tt_um_jpe30_hardcaml.v && cd .. && git diff --exit-code src/tt_um_jpe30_hardcaml.v

# 3. Lean 4.14.0 algorithmic proofs (29 theorems, 0 sorry)
lean formal/Jpe30Spec.lean

# 4. All 20 self-checking external-pin Cocotb RTL tests
cd test && make && python3 -m cocotb_tools.check_results results.xml

# 5. Text assembler self-test
python3 sw/jpe_asm.py list && python3 sw/jpe_asm.py verify-crc
```

## 6. Post-Route Silicon Metrics & Power Connectivity (`ttihp27a`)

`src/config.json` follows Tiny Tapeout's official `TinyTapeout/ttihp-cmos5l-sram-example` PDN flow (`Project.ExtendPowerStripes` after `OpenROAD.GeneratePDN`, with `ERROR_ON_PDN_VIOLATIONS: 0` solely because `pdngen` runs prior to stripe extension). Post-route power connectivity is verified by `Project.VerifyPowerConnectivity` (`odb_verify_pdn.py`), which substitutes `OpenROAD.IRDropReport` (Dec-2026 OpenROAD aborts with a false-positive `PSM-0043` where `VPWR` crosses the `RM_IHPSG13_1P_512x16_c2_bm_bist.lef` `Metal4 OBS` gap at `y=149.915..156.035 µm`; no Metal4 exists in that gap in the GDS, as confirmed by KLayout DRC).

Measured directly from the passing `ttihp27a` LibreLane / KLayout / Netgen / gate-level CI build (commit `c0a3bbe`):

| Metric | Verified Post-Route Result |
| :--- | :--- |
| **Target Clock / Tile Area** | **60 MHz** (`16.67 ns`) · **8×4 tiles** (`1724.16 × 710.64 µm`) · Core `1,208,172.67 µm²` |
| **Active Silicon Area (excl. fill)** | `301,645.6 µm²` (**25.0%** of core) · **14,716** non-fill instances (`2` SRAM macros, `1,417` sequential, `8,155` combinational, `2,378` buffers, `2,050` timing-repair buffers, `334` clock buffers, `1` clock inverter, `358` inverters, `21` antenna diodes) · `96,574` vias |
| **Post-Route $F_{\max}$ (`nom_slow_1p08V_125C`)** | **65.98 MHz** (`+1.513 ns` setup / `+0.590 ns` hold slack; **0** violations) |
| **Post-Route $F_{\max}$ (`nom_typ_1p20V_25C`)** | **97.87 MHz** (`+6.452 ns` setup / `+0.276 ns` hold slack; **0** violations) |
| **Post-Route $F_{\max}$ (`nom_fast_1p32V_m40C`)** | **110.63 MHz** (`+7.631 ns` setup / `+0.097 ns` hold slack; **0** violations) |
| **SRAM Power Connectivity (`odb_verify_pdn.py`)** | **PASS** — `u_sram0` & `u_sram1` logically & physically connected on Metal4 (`VDD!`: 11 `VPWR` stripes, `VDDARRAY!`: 9 `VPWR` stripes, `VSS!`: 11 `VGND` stripes each; `49 VPWR` / `48 VGND` stripes total) |
| **DRC / LVS / Antenna** | **0** routing DRC (`Checker.TrDRC`) · **0** Netgen LVS errors (`Checker.LVS`) · Antenna **PASS** · Full IHP-SG13CMOS5L KLayout DRC precheck (`Minimum DRC enabled: false`) **PASS** |
| **Post-Route Gate-Level Sim (`gl_test`)** | **21/21 PASS** (`T1`–`T21`, 0 failures) |

## AI Tool Usage Disclosure

In accordance with the [Jane Street Protocol Emulator ASIC Competition](https://blog.janestreet.com/protocol-emulator-asic-competition/) rules: AI coding assistants (Gemini) were used during architecture exploration, Hardcaml RTL authoring, formal harness drafting, Cocotb testbench development, and documentation drafting. All RTL, formal, simulation, and physical layout results are reproduced directly by the automated CI workflows in `.github/workflows/`.
