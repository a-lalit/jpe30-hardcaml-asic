<!---
This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.
-->

## How it works

**JPE-3.0 (`tt_um_jpe30`)** is a dual-engine, software-reprogrammable Universal Protocol Fabric ASIC written in **Hardcaml (OCaml)** and mathematically verified in **Lean 4.14.0** (`formal/Jpe30Spec.lean`), targeting **IHP 130nm CMOS5L (`ihp-sg13cmos5l`)** on **Tiny Tapeout `ttihp27a`** (`8×4` tiles, `60 MHz`).

Each of the two independent **Protocol Execution Engines (PEE0, PEE1)** combines a deterministic 16-bit sequencer and a dedicated **512×16-bit IHP hard SRAM macro** (`RM_IHPSG13_1P_512x16_c2_bm_bist`) with five universal hardware primitives:
1. **Universal 8-entry programmable LUT line-coder** (`LUT_CFG`: NRZ, USB/HDLC NRZI, IEEE 802.3 Manchester, G.E. Thomas Manchester, Differential Manchester, AES3/SPDIF Biphase-Mark).
2. **Polarity-agnostic run-length stuffer/destuffer** (`off`, `onesOnly` USB/HDLC, `bothPolarities` CAN 5-bit stuffing).
3. **Universal 1–32-bit MSB-first / LSB-first programmable CRC/LFSR** (CAN CRC-15, SD CRC-7, SMBus CRC-8, USB CRC-5/16, Ethernet CRC-32).
4. **Split-use hard SRAM packet buffer** (`0..383` instructions, `384..511` autonomous on-chip packet buffer via `ST_PKT`/`LD_PKT`).
5. **Zero-host hardware stream crossbar** (`SYS_CTRL[7:6]`) piping `PEE0_RX_FIFO ↔ PEE1_TX_FIFO` directly in silicon.

## How to test

1. **Lean 4 Formal Proofs**: `lean formal/Jpe30Spec.lean`
2. **RTL Simulation (15/15 Cocotb)**: `cd test && make && python3 -m cocotb_tools.check_results results.xml`
3. **Gate-Level Simulation**: `cd test && make GATES=yes`
4. **PVT + Monte Carlo SPICE**: `python3 spice/run_jpe30_spice.py`

## External hardware

Connect an SPI Mode 0 host controller (e.g. RP2350 on the Tiny Tapeout demoboard) to `ui[0]` (`HOST_SCK`), `ui[1]` (`HOST_CS_N`), `uio[0]` (`HOST_MOSI`), and `uio[1]` (`HOST_MISO`). Protocol lines connect directly to `uo[0:3,6:7]`, `ui[2:7]`, and `uio[4:7]` (add standard external pull-up resistors for open-drain I²C, 1-Wire, or CAN).
