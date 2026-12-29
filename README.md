# JPE-3.1 (`tt_um_jpe30`) — Hardcaml Universal Protocol Fabric ASIC

[![GDS + Precheck + GL Sim](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/gds.yaml/badge.svg)](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/gds.yaml)
[![RTL Tests (16/16)](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/test.yaml/badge.svg)](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/test.yaml)
[![Lean 4 Proofs](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/formal.yaml/badge.svg)](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/formal.yaml)
[![PVT + Monte Carlo SPICE](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/spice.yaml/badge.svg)](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/spice.yaml)
[![Docs](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/docs.yaml/badge.svg)](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/docs.yaml)

**Submission for the [Jane Street Protocol Emulator ASIC Competition](https://blog.janestreet.com/protocol-emulator-asic-competition/)**  
**Process & Shuttle:** IHP 130nm CMOS5L (`ihp-sg13cmos5l`) · Tiny Tapeout `ttihp27a` · **8×4 tiles** (`1724.16 × 710.64 µm`) · **60 MHz** (`16.67 ns`)  
**HDL:** Written from scratch in **[Hardcaml](https://hardcaml.org/)** (OCaml) → synthesized to Verilog (`src/tt_um_jpe30_hardcaml.v`)  
**Formal Spec:** Mathematically proved in **Lean 4.14.0** (`formal/Jpe30Spec.lean`, 29 theorems, `0 sorry`) before RTL  
**Interactive 3D GDS Viewer:** [a-lalit.github.io/jpe30-hardcaml-asic](https://a-lalit.github.io/jpe30-hardcaml-asic/) · **License:** Apache-2.0

---

## 1. What Makes JPE-3.1 Different: Universal Composable Protocol Primitives

Instead of hardcoding fixed protocol peripherals, **JPE-3.1** pairs two deterministic 16-bit Protocol Execution Engines (`PEE0`, `PEE1`) and dual `512×16`-bit IHP hard SRAM macros (`RM_IHPSG13_1P_512x16_c2_bm_bist`) with **five mathematically proved universal primitives**:

1. **Universal 8-Entry Programmable LUT Line-Coder (`LUT_CFG`)**: A single 8-bit lookup table indexed by `(prevWire, dataBit, phase)` natively implements **NRZ (`0xCC`)**, **USB/HDLC NRZI (`0xC3`)**, **IEEE 802.3 Manchester (`0x99`)**, **G.E. Thomas Manchester (`0x66`)**, **Token Ring Differential Manchester (`0x69`)**, and **AES3/SPDIF Biphase-Mark (`0x87`)** — all formally proved exact and strictly injective in `formal/Jpe30Spec.lean`.
2. **Polarity-Agnostic Run-Length Bit-Stuffer & Destuffer (`CODEC_EXT`)**: Supports `off`, `onesOnly` (`len=6` USB, `len=5` HDLC), and `bothPolarities` (`len=5` **CAN 2.0A/B** — stuffing opposite polarity after 5 consecutive `0`s *or* `1`s) with hardware `PC`/`OSR` auto-repeat. Proved round-trip invertible for *all* arbitrary bit streams in Lean 4 (`destuff_stuff_inverse`).
3. **Universal 1–32-Bit MSB-First / LSB-First Programmable CRC/LFSR Engine (`CRC_POLY`, `CRC_SEED`, `CRC_WIDTH_EXT`)**: Computes **CAN CRC-15 (`0x4599`, MSB-first)**, **SD Card CRC-7 (`0x09`, MSB-first)**, **SMBus CRC-8 (`0x07`, MSB-first)**, **USB CRC-5/16 (LSB-first)**, and **IEEE 802.3 CRC-32 (LSB-first)** in hardware.
4. **Split-Use Hard SRAM On-Chip Packet Buffer (`ST_PKT` / `LD_PKT`)**: Partitions each `512×16` hard SRAM into `0..383` instruction space and `384..511` (**128-word (128 usable bytes via 8-bit OSR/ISR) on-chip packet buffer per engine**, provably disjoint in Lean 4 Theorem 4.1) for autonomous packet buffering and replay without host SPI latency.
5. **Zero-Host Hardware Stream Crossbar (`SYS_CTRL[7:6]`)**: Pipes `PEE0_RX_FIFO ↔ PEE1_TX_FIFO` directly in silicon with zero host intervention, turning the chip into a standalone hardware protocol bridge.

---

## 2. Demonstrated Protocols & Verification Matrix (16 / 16 Cocotb PASS)

| Test | Protocol / Capability | Verified Behavior |
|---|---|---|
| `T1`–`T2` | Host SPI, SRAM, Safe Halt, Atomic 16×8 FIFOs | Reset sync, SRAM R/W, 0-cycle OE release on halt (even under SE0), zero-bubble back-to-back `PULL` |
| `T3` | **UART 8N1** | Cycle-exact `b"JS27"`, fractional NCO `0x55` (`32 cyc/bit`), NCO-latched `WAIT EDGE` |
| `T4` | **SPI Modes 0 & 3** | Full-duplex `MOSI=0xA5` / `MISO=0x3C` with single-cycle side-set SCK |
| `T5` | **I²C Master** | Open-drain `START`, `0x5A`, **18-cycle slave clock stretching**, ACK=`0`, `STOP` |
| `T6` | **USB 1.1 Low-Speed** | LS `J`-idle, SYNC+PID+payload+on-wire CRC-16, 15 NRZI toggles w/ auto-stuff, SE0 EOP, HW CRC-5/16 |
| `T7` | **10BASE-T Ethernet** | NLP + 2-phase IEEE 802.3 Manchester payload & on-wire 4-byte CRC-32 FCS (`0x7C9CA35A`) |
| `T8` | Dual-Engine Isolation + CALL Stack | Independent `PEE0`/`PEE1` SE0 + 2-level `CALL`/`RET` & safe post-overflow unwind |
| `T9` | **IEEE 1149.1 JTAG TAP** *(firmware only)* | Full TAP FSM traversal (`TLR → IDLE → SHIFT_DR → EXIT1_DR → UPDATE_DR → IDLE`), `TDI=0xA5`, `TDO=0x5C` |
| `T10` | **Dallas/Maxim 1-Wire** *(firmware only)* | Open-drain Reset/Presence handshake, Write `0xCC` (`SKIP ROM`), Read `0x42` |
| `T11` | **CAN 2.0A Arbitration** *(firmware only)* | Wired-AND SOF/ID (`0x55`) + live hardware collision detection (`JMP COLL`) releasing bus at bit 1 |
| `T12` | **CAN 5-Bit Stuffing + MSB CRC-15 & SD CRC-7** | Polarity-agnostic 5-bit stuffing on `[0x00, 0xFF]`, CAN CRC-15 (`0x0A8D`), SD Card CMD0 CRC-7 (`0x4A`) |
| `T13` | **AES3 Biphase-Mark (`0x87`) & Diff Manchester (`0x69`)** | Universal 8-entry LUT line-coder wire-decoded bit-exact (`0xA5` and `0x3C`) via register config alone |
| `T14` | **Split-SRAM Packet Buffer + Zero-Host Crossbar** | Autonomous store/replay (`[0xDE,0xAD,0xBE,0xEF]` at `SRAM[384..387]`, `SRAM[0]` untouched) + live `PEE0 → PEE1` crossbar bridge |

---

## 3. Reproducibility

```bash
# 1. Verify Lean 4.14.0 mathematical proofs (0 sorry)
lean formal/Jpe30Spec.lean

# 2. Run all 16 self-checking Cocotb RTL tests
cd test && make && python3 -m cocotb_tools.check_results results.xml

# 3. Run 4-suite PVT + Differential Eye + Open-Drain + 25-Run Monte Carlo SPICE
python3 spice/run_jpe30_spice.py
```

## Verified Post-Route Silicon Metrics (`ttihp27a` / IHP SG13CMOS5L)

Measured directly from the official Tiny Tapeout LibreLane + KLayout `ttihp27a` flow (`tt_submission/stats/metrics.csv` and `precheck_reports/results.md`):

| Metric | Measured Value | Target / Requirement |
| :--- | :--- | :--- |
| **Die / Core Area** | `1.225 mm²` / `1.208 mm²` (`8×4` tiles) | ≤ 8×4 tiles |
| **Hard Macros & Stdcells** | `2× RM_IHPSG13_1P_512x16_c2_bm_bist` + `13,743` stdcells (`24.73%` util) | Dual 512×16 SRAM |
| **Worst-Case Fmax (SS `1.08V, 125°C`)** | **`65.16 MHz`** (`+1.322 ns` setup slack, `+0.969 ns` hold slack) | ≥ 60.0 MHz (`0` vio) |
| **Typical / Fast Fmax (TT / FF)** | **`104.44 MHz`** (TT) / **`161.06 MHz`** (FF), `0` setup/hold violations | `0` violations |
| **Total Power (`nom_fast`)** | **`6.71 mW`** (`57.7 µW` leakage) | Low-power shuttle |
| **LVS / Routing DRC / Antenna** | **`0` LVS errors, `0` routing DRC errors, `0` antenna violations** | `0` errors |
| **Tiny Tapeout Official Precheck** | **10/10 PASS** (incl. KLayout SG13CMOS5L DRC, Pin, Boundary, Layer) | Clean precheck |
| **Verification Suite** | **21 Lean 4 theorems (`0 sorry`)**, **16/16 Cocotb RTL + GL tests**, **4/4 SPICE** | Full-stack sign-off |

*Note on `src/config.json`:* Single-layer `Metal4` PDN macro straps are extended via the `Project.ExtendPowerStripes` ODB plugin (`librelane_plugin_sram_pdn.py` / `odb_stripes.py`), and final foundry KLayout SG13CMOS5L DRC, pin-label, zero-area, layer, and boundary sign-off checks are enforced cleanly by Tiny Tapeout's official `precheck` workflow.

## AI Tool Usage Disclosure

In accordance with the [Jane Street Protocol Emulator ASIC Competition](https://blog.janestreet.com/protocol-emulator-asic-competition/) rules: AI coding assistants (Gemini) were used during architecture exploration, Hardcaml RTL authoring, Lean 4 proof drafting, Cocotb/SPICE testbench development, and documentation drafting. Every architectural claim, theorem, RTL module, firmware image, and physical layout artifact was independently machine-verified via Lean 4.14.0 (`0 sorry`), OCaml/Hardcaml `dune runtest`, Verilator (`-Wall`, `0` warnings), Icarus Verilog + Cocotb RTL and post-route Gate-Level simulation (`16/16`), ngspice BSIM4 PVT/Monte Carlo simulation (`4/4`), and Tiny Tapeout's official `ttihp27a` LibreLane + KLayout precheck CI (`10/10`).
