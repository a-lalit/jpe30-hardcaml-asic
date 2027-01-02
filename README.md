# JPE-3.2 (`tt_um_jpe30`) — A Software-Defined Protocol PHY on Silicon

[![GDS + Precheck + GL Sim](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/gds.yaml/badge.svg)](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/gds.yaml)
[![RTL Tests (23/23)](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/test.yaml/badge.svg)](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/test.yaml)
[![Formal + Lockstep + Regen](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/formal.yaml/badge.svg)](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/formal.yaml)
[![Behavioral SPICE](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/spice.yaml/badge.svg)](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/spice.yaml)
[![Docs](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/docs.yaml/badge.svg)](https://github.com/a-lalit/jpe30-hardcaml-asic/actions/workflows/docs.yaml)

**Process & Shuttle:** IHP 130nm CMOS5L (`ihp-sg13cmos5l`) · Tiny Tapeout `ttihp27a` · **8×4 tiles** (`1724.16 × 710.64 µm`) · **60 MHz** (`16.67 ns`) · **3.3 V demo-board I/O** (`1.2 V` on-die core)

---

## 1. The One Idea: Factor the Physical Layer, Not the Protocol

Most protocol ASICs hardwire a fixed UART, SPI, or USB peripheral—once taped out, they never speak anything else. **JPE-3.2** takes a different bet: almost every serial physical layer is just a deterministic timing loop composed from **five small hardware primitives**:

1. **Programmable 8-entry line-code truth table (`LUT_CFG`)** — maps `(prev_wire, data_bit, phase) → wire` for NRZ, USB/HDLC NRZI, IEEE 802.3 & G.E. Thomas Manchester, Differential Manchester, and AES3 Biphase-Mark.
2. **Polarity-agnostic run-length stuffer / destuffer** — automatically inserts or strips stuff bits (`onesOnly` for USB/HDLC, `bothPolarities` for CAN) while holding `PC` and `OSR`.
3. **Universal 1–32-bit MSB/LSB CRC engine** — arbitrary polynomial and seed with direct hardware inverted-CRC transmit (`OUT PINS_CRCN`) so checksums stream out with zero mid-packet bubble cycles.
4. **Zero-overhead streaming (`OUT`/`IN cnt=1..32`, 0-cycle FIFO/SRAM auto-pull & auto-push)** — backed by two dedicated **512×16-bit IHP hard SRAM macros** (`0..383` instructions, `384..511` packet buffer) and a fractional NCO/DPLL with 10-pin RX input selection.
5. **Zero-host dual-engine crossbar (`PEE0 ↔ PEE1`)** — pipes one engine's RX FIFO straight into the other's TX FIFO in silicon with host-priority arbitration.

Every protocol—from **10BASE-T Ethernet** and **USB 1.1 Low-Speed** to protocols the silicon was never designed for—is just a tiny firmware image loaded over SPI at runtime. See [`docs/ISA.md`](docs/ISA.md) for the full 16-bit ISA, cycle costs, and collision rules, and [`docs/designs/jpe30_spec.md`](docs/designs/jpe30_spec.md) for the register map and electrical interface.

---

## 2. One Clear Demo: Teaching Unmodified Silicon WS2812B in 16 Instructions

JPE-3.2 was designed around NRZI, Manchester, and synchronous serial buses—it has **no PWM generator and no LED peripheral**. Yet because the sequencer gives exact 60 MHz cycle control (`16.67 ns`/clk) with zero-cycle TX FIFO auto-pull, driving **WS2812B (NeoPixel) LEDs at 800.0 kHz** (`T0H = 400 ns`, `T0L = 850 ns`, `T1H = 800 ns`, `T1L = 450 ns`) takes **16 instructions of pure firmware** ([`examples/ws2812b_neopixel.jpe`](examples/ws2812b_neopixel.jpe)) and **zero RTL changes**:

```asm
  SET Y, 1                 ; 2 x 24-bit GRB pixels (48 bits = 6 bytes from TX FIFO)
pixel_loop:
  SET X, 23                ; 24 bits per pixel (MSB-first, autopull_en=1)
bit_loop:
  SET PINS, 1, dly=7       ;  8 clk HIGH
  SET PINS, 1, dly=7       ; 16 clk HIGH
  SET PINS, 1, dly=7       ; 24 clk HIGH  -> T0H = 400.0 ns exact (spec: 400±150 ns)
  OUT PINS, 1, dly=7       ;  8 clk DATA  (auto-pulls next byte on bit 0, 0-cycle gap)
  ALU X, MOV, X, dly=7     ; 16 clk DATA
  ALU X, MOV, X, dly=7     ; 24 clk DATA  -> if '1': T1H = 800.0 ns exact (spec: 800±150 ns)
  SET PINS, 0, dly=7       ;  8 clk LOW
  SET PINS, 0, dly=7       ; 16 clk LOW
  SET PINS, 0, dly=7       ; 24 clk LOW
  SET PINS, 0, dly=0       ; 25 clk LOW
  JMP bit_loop, X--        ; +2 clk LOW   -> T1L = 450.0 ns, T0L = 850.0 ns exact
  JMP pixel_loop, Y--      ; Next pixel (+33.3 ns on bit 23, well inside ±150 ns)
  SET IRQ, 1               ; Frame complete; pin stays LOW for >50 us RESET latch
halt:
  JMP halt
```

Reproduce the assembly and external-pin waveform verification in two commands:
```bash
python3 sw/jpe_asm.py assemble examples/ws2812b_neopixel.jpe
cd test && PYTHONPATH=$PWD:$PWD/../sw make COCOTB_TEST_FILTER=test_23
```
`T23` samples external pin `uo_out[1]` across 2 full GRB pixels (`0xFF0080`, `0x33CC55`), checks every single HIGH/LOW pulse width against the WS2812B datasheet (`24 clk = 400.0 ns`, `48 clk = 800.0 ns`), and decodes all 48 bits back identically—on both RTL and the post-route gate-level netlist.

---

## 3. Verified Protocol Matrix (External-Pin Wire Monitors)

All protocol tests decode strictly from external chip pins (`uo_out`, `uio_out`, `uio_oe`, `ui_in`, `uio_in`) without reading DUT internals:

| Protocol | Direction | Verified Rate @ 60 MHz | Test | External Hardware (3.3 V Pmod) |
| :--- | :---: | :--- | :---: | :--- |
| **WS2812B NeoPixel** *(unanticipated, firmware-only)* | TX | **800.0 kHz** exact (`T0H=400 ns`, `T1H=800 ns`, 16 instructions) | `T23` | None (3.3 V) or 3.3 V→5 V buffer |
| **10BASE-T Ethernet** | TX | **10.000 Mbps** exact (`3 clk/half-bit`, 100% edges 3 or 6 clk, SRAM auto-pull + HW CRC-32) | `T7`, `T19` | Magnetics / diff driver + ±50 ppm 60 MHz osc |
| **USB 1.1 Low-Speed** | TX + RX | **1.500 Mbps** exact (`40 clk/bit`, NCO `inc=1638`, ±1.5% RX offset + jitter + `ui[2]` noise) | `T6`, `T18`, `T20`, `T21` | 1.5 kΩ `D-` pull-up + 22–33 Ω series resistors |
| **UART 8N1** | TX + RX | **7.500 Mbps** TX (`8 clk/bit`), **1.500 Mbps** RX (±2% clock offset + jitter) | `T3`, `T20` | None (3.3 V CMOS) or RS-232/485 transceiver |
| **SPI Modes 0 & 3** | Master + Target RX | **5.000 Mbps** Master / **3.750 Mbps** Target RX (jittered SCK) | `T4`, `T20` | None (3.3 V CMOS) |
| **I²C** | Master TX + RX + ACK | **1.000+ Mbps** (18-cycle slave clock stretching + ACK) | `T5`, `T20` | External pull-up resistors to 3.3 V |
| **CAN 2.0A/B** | TX + RX (5-bit stuff + arb) | Wired-AND arbitration loss (`JMP COLL`), 5-bit both-polarity stuffing, MSB CRC-15 | `T11`, `T12`, `T22` | External 3.3 V CAN transceiver |
| **IEEE 1149.1 JTAG** | Master (full TAP) | **3.000 Mbps** (firmware-only TAP FSM) | `T9` | None (3.3 V CMOS) |
| **Dallas 1-Wire** | Master TX + RX | Standard / Overdrive (open-drain Reset/Presence + R/W) | `T10` | External pull-up resistor to 3.3 V |
| **AES3 / S/PDIF BMC & Diff Manchester** | TX + RX (LUT) | Programmable 8-entry LUT `0x87` / `0x69` encode & hardware decode | `T13`, `T15` | External coax / optical transceiver |

---

## 4. Verification Boundaries (Simulated vs. Bounded-Checked vs. Modelled vs. Untested)

| Category | Tooling & Scope | What It Establishes (and Does Not) |
| :--- | :--- | :--- |
| **Simulated (RTL & Gate-Level)** | `test/test.py` (**23/23** Cocotb, Icarus Verilog) on both RTL and post-route gate-level netlist (`gl_test`) · Hardcaml `Cyclesim` 50-program OCaml lockstep fuzzer (`hardcaml/test/test_hardcaml_sim.ml`, 6,000 cycles, 0 mismatches) · Verilator `-Wall` (`0` warnings) · CI Hardcaml→Verilog `git diff --exit-code` | Verifies bit-exact external-pin protocol timing, RX clock-offset/jitter tolerance, collision/arbitration rules (`T22`), and post-route netlist functionality across all 23 tests. |
| **Bounded-Checked (RTL Formal)** | `formal/jpe32_formal.sv` · Yosys SAT (**BMC depth 20**) directly on `src/tt_um_jpe30_hardcaml.v` | Proves 7 RTL safety invariants for all reachable traces up to 20 cycles from reset: `bad_exec_sticky == 0` (SRAM data never executed as code), `pc < 384`, halt/reset `pins_oe == 0`, `sram_data_addr >= 384`, and `jpe_fifo` count `∈ [0, 16]`. Not an unbounded (`k`-induction) proof. |
| **Modelled (Abstract / Illustrative)** | `formal/Jpe30Spec.lean` (Lean 4, 29 theorems, `0 sorry`) · `spice/run_jpe30_spice.py` (5/5 ngspice) | Lean 4 proves properties of a separate abstract model (not linked by formal equivalence to RTL). SPICE uses hand-written behavioral BSIM4 cards for illustrative PVT/RC sanity checks (not foundry IHP sign-off). |
| **Untested** | Physical silicon, board-level analog SI, unbounded RTL formal equivalence | Real die bring-up on `ttihp27a`, USB eye / Ethernet magnetics return loss / CAN transceiver propagation delays, and trace depths beyond BMC-20 / 6,000-cycle lockstep fuzzing have not been tested. |

### Collision & Arbitration Rules (Documented & Tested in `T22`)
- **Host SPI vs. Crossbar**: Host FIFO push/pop has strict combinational priority (`~host_tx_push & ~host_rx_pop`); the crossbar yields cleanly with zero dropped or duplicated bytes.
- **Wired-AND `JMP COLL`**: `pee0_coll`/`pee1_coll` sample the 2-FF synchronized `uio[4]`/`uio[6]` inputs; firmware releasing open-drain `PINDIRS 1→0` waits `≥ 3` cycles before `JMP COLL` so the synchronizer settles.
- **Host `sram_load_mode` & `CFG DPTR_SET`**: Asserting `SYS_CTRL[4]=1` immediately halts both engines and drops `pins_oe=0` in 0 cycles; `CFG DPTR_SET` invalidates `pkt_pref_valid` so SRAM auto-pull never serves stale data.

### Two Bugs Caught by Adversarial Review (and How We Closed Them)
1. **`LD_PKT` code-injection hazard**: An earlier revision checked `pkt_rd_wait` ahead of `dly_cnt`, allowing `LD_PKT dly=2` to execute fetched SRAM packet data (`0x07`) as a jump instruction. Fixed with a held 16-bit `IR`, `dout_is_code` qualifier, and `bad_exec_sticky == 0` proven in Yosys SAT + `T17`.
2. **Transmit byte-boundary gaps (USB LS & 10BASE-T)**: Per-bit software loops (`OUT` + `JMP` + refill) inserted 6-cycle gaps at byte boundaries. Fixed with multi-bit `OUT cnt=1..32`, 0-cycle FIFO/SRAM auto-pull, and direct hardware `OUT PINS_CRCN`, yielding exact `40 clk` USB LS (`T18`) and `3`/`6 clk` 10BASE-T (`T19`) edges.

---

## 5. Post-Route Silicon Metrics & Gate-Level Sign-Off (`ttihp27a`)

`src/config.json` follows Tiny Tapeout's official `TinyTapeout/ttihp-cmos5l-sram-example` PDN flow (`Project.ExtendPowerStripes` after `OpenROAD.GeneratePDN`, with `ERROR_ON_PDN_VIOLATIONS: 0` solely because `pdngen` runs prior to stripe extension). Post-route power connectivity is verified by `Project.VerifyPowerConnectivity` (`odb_verify_pdn.py`), substituting `OpenROAD.IRDropReport` (Dec-2026 OpenROAD aborts with a false-positive `PSM-0043` over the `Metal4 OBS` gap in `RM_IHPSG13_1P_512x16_c2_bm_bist.lef`).

Measured directly from the passing `ttihp27a` LibreLane / KLayout / Netgen / gate-level CI build (RTL commit `c0a3bbe`, post-route gate-level verified `23/23`):

| Metric | Verified Post-Route Result |
| :--- | :--- |
| **Target Clock / Tile Area** | **60 MHz** (`16.67 ns`) · **8×4 tiles** (`1724.16 × 710.64 µm`) · Core `1,208,172.67 µm²` |
| **Active Silicon Area (excl. fill)** | `301,645.6 µm²` (**25.0%** of core) · **14,716** non-fill instances (`2` SRAM macros, `1,417` sequential, `8,155` combinational, `2,378` buffers, `2,050` timing-repair buffers, `334` clock buffers, `1` clock inverter, `358` inverters, `21` antenna diodes) · `96,574` vias |
| **Post-Route $F_{\max}$ (`nom_slow_1p08V_125C`)** | **65.98 MHz** (`+1.513 ns` setup / `+0.590 ns` hold slack; **0** violations) |
| **Post-Route $F_{\max}$ (`nom_typ_1p20V_25C`)** | **97.87 MHz** (`+6.452 ns` setup / `+0.276 ns` hold slack; **0** violations) |
| **Post-Route $F_{\max}$ (`nom_fast_1p32V_m40C`)** | **110.63 MHz** (`+7.631 ns` setup / `+0.097 ns` hold slack; **0** violations) |
| **SRAM Power Connectivity (`odb_verify_pdn.py`)** | **PASS** — `u_sram0` & `u_sram1` connected on Metal4 (`VDD!`: 11 `VPWR`, `VDDARRAY!`: 9 `VPWR`, `VSS!`: 11 `VGND` stripes each; `49 VPWR` / `48 VGND` total) |
| **DRC / LVS / Antenna** | **0** routing DRC (`Checker.TrDRC`) · **0** Netgen LVS errors (`Checker.LVS`) · Antenna **PASS** · Full IHP-SG13CMOS5L KLayout DRC precheck (`Minimum DRC enabled: false`) **PASS** |
| **Post-Route Gate-Level Sim (`gl_test`)** | **23/23 PASS** (`T1`–`T23`, 0 failures) |

---

## 6. Reproducibility

```bash
# 1. Regenerate Verilog from Hardcaml & run 50-program OCaml lockstep fuzzer
cd hardcaml && dune build && dune runtest && dune exec bin/generate.exe -- ../src/tt_um_jpe30_hardcaml.v && cd ..
git diff --exit-code src/tt_um_jpe30_hardcaml.v

# 2. Verilator lint + Yosys SAT RTL formal proofs (7 assertions, BMC-20)
verilator --lint-only -Wall --top-module tt_um_jpe30 src/tt_um_jpe30_hardcaml.v src/sram_bb.v
yosys -q -p "read_verilog -sv -formal src/tt_um_jpe30_hardcaml.v formal/jpe32_formal.sv; prep -top jpe32_formal; flatten; memory_map; opt -fast; async2sync; dffunmap; sat -verify -prove-asserts -seq 20 -set-init-zero"

# 3. Full 23/23 external-pin Cocotb suite (RTL, or add GATES=yes for post-route gate-level)
cd test && PYTHONPATH=$PWD:$PWD/../sw make && python3 -m cocotb_tools.check_results results.xml
```

## AI Tool Usage Disclosure
AI coding assistants were used to assist with Hardcaml RTL implementation, documentation, verification testbench authoring, and build/timing troubleshooting. All RTL invariants, lockstep fuzzing, 23/23 external-pin Cocotb simulations (RTL and post-route gate-level), and LibreLane/KLayout/Netgen GDS sign-off checks were executed and verified directly by the open-source EDA toolchain in CI.
