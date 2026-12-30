<!---
This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.
-->

## How it works

**JPE-3.2 (`tt_um_jpe30`)** is a dual-engine, software-reprogrammable Universal Protocol Fabric ASIC written in **Hardcaml (OCaml)**, targeting **IHP 130nm CMOS5L (`ihp-sg13cmos5l`)** on **Tiny Tapeout `ttihp27a`** (`8×4` tiles, `60 MHz` target). Full instruction encodings, cycle costs, and stall rules are documented in `docs/ISA.md`.

Each of the two independent **Protocol Execution Engines (PEE0, PEE1)** combines a deterministic 16-bit sequencer and a dedicated **512×16-bit IHP hard SRAM macro** (`RM_IHPSG13_1P_512x16_c2_bm_bist`) with five universal hardware primitives:
1. **Universal 8-entry programmable LUT line-coder (`LUT_CFG`)**: NRZ, USB/HDLC NRZI, IEEE 802.3 Manchester, G.E. Thomas Manchester, Differential Manchester, and AES3/SPDIF Biphase-Mark.
2. **Polarity-agnostic run-length stuffer/destuffer (`CODEC_EXT`)**: `off`, `onesOnly` (USB/HDLC), and `bothPolarities` (CAN 5-bit stuffing).
3. **Universal 1–32-bit MSB-first / LSB-first programmable CRC/LFSR** with direct hardware inverted-CRC transmit (`OUT PINS_CRCN`) for CAN CRC-15, SD CRC-7, SMBus CRC-8, USB CRC-5/16, and Ethernet CRC-32.
4. **Split-use hard SRAM packet buffer** (`0..383` instructions, `384..511` 128-byte packet buffer via `ST_PKT`/`LD_PKT`, zero-cycle SRAM auto-pull, and auto-push) with a held 16-bit `IR` and formal `dout_is_code` / `bad_exec_sticky == 0` separation so SRAM data is never executed as code.
5. **Zero-host hardware stream crossbar (`SYS_CTRL[7:6]`)** piping `PEE0_RX_FIFO ↔ PEE1_TX_FIFO` directly in silicon.

JPE-3.2 adds multi-bit `OUT cnt=N` and `IN cnt=N` (`1..32` bits), zero-cycle FIFO/SRAM auto-pull and auto-push, a 4-bit `rx_pin_sel` input multiplexer (`io_ext[3:0]`) for decoding `uio[4]`/`uio[6]` (USB `D+` / I²C `SDA`), uniform 3-FF host SPI CDC synchronizers, and a QSPI turnaround dead-cycle guard.

## How to test

1. **RTL Formal Proofs (7 assertions on generated Verilog, BMC-20)**:
   `yosys -q -p "read_verilog -sv -formal src/tt_um_jpe30_hardcaml.v formal/jpe32_formal.sv; prep -top jpe32_formal; flatten; memory_map; opt -fast; async2sync; dffunmap; sat -verify -prove-asserts -seq 20 -set-init-zero"`
2. **Hardcaml Cyclesim + 50-Program OCaml Lockstep Fuzzer**: `cd hardcaml && dune runtest`
3. **Lean 4 Algorithmic Proofs (29 theorems, 0 sorry)**: `lean formal/Jpe30Spec.lean`
4. **RTL Simulation (20/20 Cocotb, external-pin wire monitors)**: `cd test && make && python3 -m cocotb_tools.check_results results.xml`
5. **Gate-Level Simulation**: `cd test && make GATES=yes`
6. **Illustrative Behavioral SPICE Sanity Suite (5/5)**: `python3 spice/run_jpe30_spice.py`

## External hardware

The Tiny Tapeout `ttihp27a` demo board exposes **3.3 V digital I/O pins** (with an on-die 1.2 V core supply inside the IHP CMOS5L chip). Connect the RP2350 host controller (SPI Mode 0) to:
- `ui[0]` — `HOST_CS_N` (active low; qualified with `ena`)
- `ui[1]` — `HOST_SCLK` (recommended `f_sclk_max = 4 MHz` for single-byte reads with 3-FF CDC alignment)
- `uio[0]` — `HOST_MOSI` (or `IO0` in QSPI mode `SYS_CTRL[5]=1`)
- `uio[1]` — `HOST_MISO` (or `IO1` in QSPI mode)
- `uio[3:2]` — `HOST_IO[3:2]` (QSPI mode only)

Protocol lines connect to `uo[0:7]`, `ui[2:7]`, and `uio[4:7]` at **3.3 V CMOS** on the demo board headers. Attach a **Pmod** for protocol-specific analog/bus hardware:
- **I²C / 1-Wire**: external pull-up resistors to 3.3 V.
- **USB 1.1 Low-Speed (1.5 Mbps)**: 1.5 kΩ pull-up on `D-` and series termination resistors (22–33 Ω) on `D+`/`D-`.
- **10BASE-T Ethernet (10 Mbps)**: external magnetics / differential line driver + a dedicated ±50 ppm 60 MHz oscillator (the RP2350 demo board clock is ~+92 ppm, leaving tight margin against the IEEE 802.3 ±100 ppm tolerance).
- **CAN 2.0A/B**: external CAN transceiver (e.g. TJA1051T/3 or MCP2562) on TXD/RXD.
