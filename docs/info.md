<!---
This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.
-->

## How it works

**JPE-3.1 Hardened (`tt_um_jpe30`)** is a dual-engine, software-reprogrammable Universal Protocol Fabric ASIC written in **Hardcaml (OCaml)** and mathematically verified in **Lean 4.14.0** (`formal/Jpe30Spec.lean`, 29 theorems, `0 sorry`), targeting **IHP 130nm CMOS5L (`ihp-sg13cmos5l`)** on **Tiny Tapeout `ttihp27a`** (`8×4` tiles, `60 MHz` target).

Each of the two independent **Protocol Execution Engines (PEE0, PEE1)** combines a deterministic 16-bit sequencer and a dedicated **512×16-bit IHP hard SRAM macro** (`RM_IHPSG13_1P_512x16_c2_bm_bist`) with five universal hardware primitives:
1. **Universal 8-entry programmable LUT line-coder** (`LUT_CFG`: NRZ, USB/HDLC NRZI, IEEE 802.3 Manchester, G.E. Thomas Manchester, Differential Manchester, AES3/SPDIF Biphase-Mark).
2. **Polarity-agnostic run-length stuffer/destuffer** (`off`, `onesOnly` USB/HDLC, `bothPolarities` CAN 5-bit stuffing).
3. **Universal 1–32-bit MSB-first / LSB-first programmable CRC/LFSR** (CAN CRC-15, SD CRC-7, SMBus CRC-8, USB CRC-5/16, Ethernet CRC-32).
4. **Split-use hard SRAM packet buffer** (`0..383` instructions, `384..511` autonomous on-chip packet buffer via `ST_PKT`/`LD_PKT` — 128 usable bytes via the 8-bit OSR/ISR data path).
5. **Zero-host hardware stream crossbar** (`SYS_CTRL[7:6]`) piping `PEE0_RX_FIFO ↔ PEE1_TX_FIFO` directly in silicon (isolated during one-sided `soft_rst`).

JPE-3.1 adds uniform **3-FF CDC synchronizers** across `HOST_CS_N`, `HOST_SCLK`, and `HOST_IO[3:0]`, a **QSPI turnaround dead-cycle guard** (`host_io_oe` held Hi-Z until `sclk_fall`), `ena`-pin qualification for safe idle when deselected, data-byte RX FIFO pop timing, and `LD_PKT` wait-before-delay sequencing.

## How to test

1. **Lean 4 Formal Proofs (29 theorems, 0 sorry)**: `lean formal/Jpe30Spec.lean`
2. **RTL Simulation (16/16 Cocotb)**: `cd test && make && python3 -m cocotb_tools.check_results results.xml`
3. **Gate-Level Simulation**: `cd test && make GATES=yes`
4. **5-Suite PVT, Monte Carlo & TT Mux RC SPICE**: `python3 spice/run_jpe30_spice.py`

## External hardware

Connect an SPI Mode 0 host controller (e.g. RP2350 on the Tiny Tapeout demoboard) with **1.2 V-compatible I/O** to:
- `ui[0]` — `HOST_CS_N` (active low; qualified with `ena`)
- `ui[1]` — `HOST_SCLK` (recommended `f_sclk_max = 4 MHz` for single-byte reads with 3-FF CDC alignment)
- `uio[0]` — `HOST_MOSI` (or `IO0` in QSPI mode `SYS_CTRL[5]=1`)
- `uio[1]` — `HOST_MISO` (or `IO1` in QSPI mode)
- `uio[3:2]` — `HOST_IO[3:2]` (QSPI mode only)

Protocol lines connect to `uo[0:7]`, `ui[2:7]`, and `uio[4:7]`. Because IHP CMOS5L core I/O operates at **1.2 V nominal**, use **external level shifters** when interfacing with 3.3 V or 5 V buses (and external pull-up resistors for open-drain I²C, 1-Wire, or CAN).
