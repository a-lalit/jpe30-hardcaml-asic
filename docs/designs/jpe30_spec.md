# JPE-3.0 (`tt_um_jpe30`) Architecture & Micro-Architecture Specification

## 1. Overview
**JPE-3.0** is a dual-engine, deterministic, Hardcaml-generated Universal Protocol Execution ASIC targeting **IHP SG13CMOS5L (`ttihp27a`)** in an **8×4 Tiny Tapeout tile allocation** (`1.225 mm²` die) at **60 MHz** (`16.67 ns` period).

Each of the two independent Protocol Execution Engines (`PEE0`, `PEE1`) pairs a 16-bit deterministic microcontroller core with:
- **Split-Use Hard SRAM** (`RM_IHPSG13_1P_512x16_c2_bm_bist`): addresses `0..383` store up to 384 16-bit instructions (hardware-clamped so `pc < 384` unconditionally), and addresses `384..511` provide a 128-word autonomous packet buffer accessed via `ST_PKT` (`FIFO PUSH sel=6`) and `LD_PKT` (`FIFO PULL sel=6`).
- **Universal 8-Entry Programmable LUT Line-Coder (`LUT_CFG` `0x12`/`0x32`, `CODEC_EXT` `0x13`/`0x33`)**: symmetric TX encoding and 4-gate hardware RX decoding (`NRZ 0xCC`, `USB NRZI 0xC3`, `IEEE 802.3 Manchester 0x99`, `G.E. Thomas Manchester 0x66`, `Differential Manchester 0x69`, `AES3/S/PDIF Biphase-Mark 0x87`).
- **Polarity-Agnostic Bit Stuffer & Destuffer (`CODEC_EXT[6:2]`)**: supports off (`0`), ones-only (`1`, USB run=6 / HDLC run=5), and both-polarity (`2`, CAN run=5) with automatic PC/OSR hold on TX and stuffed-bit suppression on RX.
- **Universal 1–32-bit MSB/LSB Programmable CRC Engine (`CRC_WIDTH_EXT` `0x16`/`0x36`, `CODEC_EXT[7]`)**: hardware-clamped width `1..32`, arbitrary 32-bit polynomial and seed (verified on USB CRC-5/16, SD CRC-7, SMBus CRC-8, CAN CRC-15, and IEEE 802.3 CRC-32).
- **Zero-Host Hardware Stream Crossbar (`SYS_CTRL[7:6]`)**: direct `PEE0_RX → PEE1_TX` (`bit 6`) and `PEE1_RX → PEE0_TX` (`bit 7`) streaming with host-priority collision-free arbitration.
- **0-Cycle Safe Pin Release & Open-Drain Bus Arbitration**: halting or resetting an engine immediately drops `pins_oe` to `0` combinationally even under active USB SE0 override; `JMP COLL` detects wired-AND arbitration loss (CAN / I²C).

## 2. CSR Address Map (Host SPI / QSPI)
| Addr | Access | Name | Description |
| :--- | :--- | :--- | :--- |
| `0x00` | R/W | `SYS_CTRL` | `[0]` run PEE0, `[1]` run PEE1, `[2]` soft_rst PEE0, `[3]` soft_rst PEE1, `[4]` sram_load_mode, `[5]` QSPI host, `[6]` xbar PEE0→PEE1, `[7]` xbar PEE1→PEE0 |
| `0x04` | R | `SYS_STATUS` | `[0]` PEE0_TX_FULL, `[1]` PEE1_TX_FULL, `[2]` PEE0_RX_VALID, `[3]` PEE1_RX_VALID, `[4]` SE0, `[5]` STACK_OVF, `[6]` PEE0_IRQ, `[7]` PEE1_IRQ |
| `0x0A..0x0B` | R | `SRAM_RD_LO/HI` | 16-bit SRAM readback data |
| `0x0E..0x0F` | R | `PEE0_PC / PEE1_PC` | Lower 8 bits of engine PC |
| `0x10 / 0x30` | W | `PEE0/1_CFG` | Engine shift direction, legacy codec/stuff flags, differential/SE0 flags |
| `0x12 / 0x32` | W | `PEE0/1_LUT_CFG` | 8-entry programmable line-coder truth table `LUT[(prev<<2)\|(d<<1)\|phase]` |
| `0x13 / 0x33` | W | `PEE0/1_CODEC_EXT` | `[0]` lut_en, `[1]` lut_2phase, `[3:2]` stuff_mode (0=off,1=1s,2=both), `[6:4]` stuff_len (1..7), `[7]` crc_msb_first |
| `0x14..0x15 / 0x34..0x35` | W | `PEE0/1_CLKDIV` | 16-bit fractional NCO phase increment |
| `0x16 / 0x36` | W | `PEE0/1_CRC_WIDTH_EXT` | Explicit CRC width `1..32` (`0` = legacy 2-bit selector) |
| `0x18..0x1B / 0x38..0x3B` | W | `PEE0/1_CRC_POLY` | 32-bit programmable CRC polynomial |
| `0x1C..0x1F / 0x3C..0x3F` | W | `PEE0/1_CRC_SEED` | 32-bit programmable CRC initial seed |
| `0x20 / 0x40` | W | `PEE0/1_TX_FIFO` | Push byte to 16-byte atomic TX FIFO |
| `0x24 / 0x44` | R | `PEE0/1_RX_FIFO` | Pop byte from 16-byte atomic RX FIFO |

## 3. Formal & Silicon Verification
- **Lean 4.14.0 (`formal/Jpe30Spec.lean`)**: 29 machine-checked theorems (`0 sorry`, plus 3-FF CDC alignment, QSPI turnaround guard, `ena=0` safe idle, crossbar `soft_rst` isolation, invalid 2-phase LUT symbol flagging, and `crcWidthClamp_in_bounds`) covering LUT TX/RX invertibility across all 6 line codes, polarity-agnostic stuffer/destuffer round-trip, 5 golden CRCs, hardware PC `< 384` SRAM disjointness, 0-cycle halt OE release, and crossbar host-priority FIFO conservation.
- **Simulation**: 16/16 Cocotb RTL + post-route Gate-Level (`gl_test`) tests passing + 5/5 IHP BSIM4 PVT/Monte Carlo/TT-Mux-RC SPICE suites.

## 4. JPE-3.1 Hardening Upgrades
- **Uniform 3-FF CDC Alignment**: `HOST_CS_N`, `HOST_SCLK`, and `HOST_IO[3:0]` all pass through 3-FF synchronizers (`cs_sync[2:0]`, `sclk_sync[2:0]`, `io_s1..s3`).
- **QSPI Turnaround Dead-Cycle Guard**: `qspi_rd_armed` holds `host_io_oe = 4'b0000` until the `sclk_fall` dead cycle preloads `host_io_out`.
- **`ena` Pin Qualification**: `host_cs_n` and `run_en` are qualified with Tiny Tapeout `ena`, guaranteeing safe idle when deselected.
- **Data-Byte RX FIFO Pop & Unknown-CSR Sentinel**: `0x24`/`0x44` pop on data-byte completion (not command byte); unmapped CSR reads deterministically return `0xA5`.
- **One-Sided `soft_rst` Crossbar Isolation**: `xbar_0to1_xfer`/`xbar_1to0_xfer` are gated when either `SYS_CTRL[2]` or `SYS_CTRL[3]` is asserted.
- **`LD_PKT` Wait-Before-Delay Ordering**: SRAM readback latches before any `dly_cnt` stall, with uniform `pc >= 383` wrap clamping.
- **Electrical & Interface Notes**: Core I/O is 1.2 V nominal (use external level shifters for 3.3 V/5 V buses). Recommended host SPI read ceiling: `f_sclk_max = 4 MHz`. Raw Tiny Tapeout mux (`R_mux = 200 Ω`, `C_load = 15 pF` SS) measured at `tr = 32.50 ns`, `tf = 25.88 ns`, open-drain `VOL = 88.4 mV`.
