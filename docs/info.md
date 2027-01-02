<!---
This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.
-->

## How it works

**JPE-3.2 (`tt_um_jpe30`)** is a **software-defined protocol PHY** written in **Hardcaml (OCaml)** for **IHP 130nm CMOS5L (`ihp-sg13cmos5l`)** on **Tiny Tapeout `ttihp27a`** (`8×4` tiles, `60 MHz` target). Instead of hardwiring fixed peripherals, each of its two independent **Protocol Execution Engines (`PEE0`, `PEE1`)** pairs a deterministic 16-bit sequencer and a dedicated **512×16-bit IHP hard SRAM macro** (`RM_IHPSG13_1P_512x16_c2_bm_bist`) with five orthogonal physical-layer primitives:

1. **8-entry programmable LUT line-coder (`LUT_CFG`)**: NRZ, USB/HDLC NRZI, IEEE 802.3 Manchester, G.E. Thomas Manchester, Differential Manchester, and AES3/SPDIF Biphase-Mark.
2. **Polarity-agnostic run-length stuffer/destuffer (`CODEC_EXT`)**: `off`, `onesOnly` (USB/HDLC), and `bothPolarities` (CAN 5-bit stuffing).
3. **Universal 1–32-bit MSB/LSB programmable CRC** with direct hardware inverted-CRC transmit (`OUT PINS_CRCN`) for CAN CRC-15, SD CRC-7, SMBus CRC-8, USB CRC-5/16, and Ethernet CRC-32.
4. **Split-use hard SRAM packet buffer** (`0..383` instructions, `384..511` 128-byte packet buffer) with zero-cycle SRAM auto-pull/push, a held 16-bit `IR`, and formal `bad_exec_sticky == 0` code/data separation.
5. **Zero-host hardware stream crossbar (`SYS_CTRL[7:6]`)** piping `PEE0_RX_FIFO ↔ PEE1_TX_FIFO` directly in silicon with host-priority arbitration.

Protocols the silicon was never explicitly designed for—such as **WS2812B 800 kHz asymmetric-PWM LEDs** (`examples/ws2812b_neopixel.jpe`, 16 instructions, exact 400 ns / 800 ns timing at 60 MHz)—run purely in firmware with zero RTL changes. Full instruction encodings, cycle costs, and collision rules are documented in `docs/ISA.md`.

## How to test

Verification is explicitly separated by method:

- **Simulated — RTL & Post-Route Gate-Level (`23/23` Cocotb external-pin tests, `T1`–`T23`)**:
  - RTL: `cd test && PYTHONPATH=$PWD:$PWD/../sw make`
  - Post-route gate-level netlist (`gl_test`): `cd test && PYTHONPATH=$PWD:$PWD/../sw make GATES=yes`
  - Hardcaml `Cyclesim` + 50-program OCaml lockstep fuzzer: `cd hardcaml && dune runtest`
  - Lint: `verilator --lint-only -Wall --top-module tt_um_jpe30 src/tt_um_jpe30_hardcaml.v src/sram_bb.v`
- **Bounded-Checked — RTL Formal (Yosys SAT, BMC depth 20, 7 safety invariants)**:
  - `yosys -q -p "read_verilog -sv -formal src/tt_um_jpe30_hardcaml.v formal/jpe32_formal.sv; prep -top jpe32_formal; flatten; memory_map; opt -fast; async2sync; dffunmap; sat -verify -prove-asserts -seq 20 -set-init-zero"`
- **Modelled (Abstract / Illustrative, not RTL equivalence or foundry sign-off)**:
  - Lean 4 (`formal/Jpe30Spec.lean`, 29 theorems, `0 sorry`) on a separate abstract model: `lean formal/Jpe30Spec.lean`
  - Behavioral BSIM4 SPICE sanity suite (5/5): `python3 spice/run_jpe30_spice.py`
- **Untested**: Physical silicon bring-up, analog Pmod signal integrity, and unbounded (`k`-induction) RTL formal equivalence.

## External hardware

The Tiny Tapeout `ttihp27a` demo board exposes **3.3 V digital I/O pins** (with an on-die 1.2 V core supply inside the IHP CMOS5L chip; do **not** add 1.2 V level shifters for 3.3 V Pmods). Connect the RP2350 host controller (SPI Mode 0) to:
- `ui[0]` — `HOST_CS_N` (active low; qualified with `ena`)
- `ui[1]` — `HOST_SCLK` (recommended `f_sclk_max = 4 MHz` for single-byte reads with 3-FF CDC alignment)
- `uio[0]` — `HOST_MOSI` (or `IO0` in QSPI mode `SYS_CTRL[5]=1`)
- `uio[1]` — `HOST_MISO` (or `IO1` in QSPI mode)
- `uio[3:2]` — `HOST_IO[3:2]` (QSPI mode only)

Protocol lines connect to `uo[0:7]`, `ui[2:7]`, and `uio[4:7]` at **3.3 V CMOS** on the demo board headers:
- **WS2812B (NeoPixel)**: Direct 3.3 V data out (`uo[1]`) or 3.3 V→5 V single-gate level shifter (`74AHCT1G125`).
- **I²C / 1-Wire**: External pull-up resistors to 3.3 V.
- **USB 1.1 Low-Speed (1.5 Mbps)**: 1.5 kΩ pull-up on `D-` and 22–33 Ω series resistors on `D+`/`D-`.
- **10BASE-T Ethernet (10 Mbps)**: External magnetics / diff driver + ±50 ppm 60 MHz oscillator.
- **CAN 2.0A/B**: External 3.3 V CAN transceiver (e.g., TJA1051T/3 or MCP2562).
