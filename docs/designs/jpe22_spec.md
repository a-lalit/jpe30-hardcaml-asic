# JPE-2.2 Dual-Engine Protocol Emulator ASIC — Elephant-Goldfish Design Specification

**Target Process:** IHP 130nm CMOS5L (`ihp-sg13cmos5l`, `ttihp27a`, `8×4` Tiny Tapeout tiles, `1724.16 × 710.64 µm`)
**Formal Proof Anchor:** `formal/Jpe22Spec.lean` (Lean 4.14, 13 theorems, 0 errors, 0 `sorry`)
**Clock Target:** 60 MHz (`16.67 ns` period), Multi-Corner Setup & Hold Slack Target: `2.0–4.0 ns`

## 1. Architectural Upgrades Over JPE-2.1 (Closing TRB Findings F1–F10)
1. **Side-Set Reachability (F5):** Side-set outputs (`ss_bits ∈ {1,2,3}`) drive `pins_out[1]`, `pins_out[2:1]`, and `pins_out[3:1]`, wired directly to `uo_out[4:2]` (PEE0) and `uo_out[7:5]` (PEE1) — zero unconnected output bits.
2. **Bidirectional Differential USB `D+`/`D-` & I2C Open-Drain (F6):** Dedicated `usb_diff_en` (`cfg_reg[9]`) and `usb_se0` (`cfg_reg[10]`) control `uio_out[5:4]` (`D+ = bit`, `D- = ~bit` in J/K, both `0` in SE0) and `uio_oe[5:4]`. `SET PINS` writes all 6 active output bits (`pins_out[5:0]` via `imm5` + mode bit).
3. **2-Phase IEEE 802.3 Manchester TX (F7):** When `cod_mode = 1` (Manchester) and `OUT PINS cod=1` executes:
   - `manch_phase == 0`: drives `raw_out_bit ^ 0`, holds `osr`, does NOT step CRC, toggles `manch_phase <= 1`.
   - `manch_phase == 1`: drives `raw_out_bit ^ 1`, shifts `osr`, steps CRC (`crc_step_r <= instr[1]`), toggles `manch_phase <= 0`.
4. **Width-Parameterized Hardware CRC-5 / CRC-16 / CRC-32 (F8):**
   - `jpe_crc` accepts `crc_mask` (`32'h0000_001F` for CRC-5, `32'h0000_FFFF` for CRC-16, `32'hFFFF_FFFF` for CRC-32), `poly`, and `seed` (`cfg_reg[12:11]` selects width: `00=32b`, `01=16b`, `10=5b`).
   - Host register map exposes `pee0_crc_poly` (`0x18..0x1B`), `pee0_crc_seed` (`0x1C..0x1F`), `pee1_crc_poly` (`0x38..0x3B`), and `pee1_crc_seed` (`0x3C..0x3F`).
5. **Metastability-Free Reset & CDC (F9):**
   - Dedicated 2-FF async-assert, sync-deassert reset synchronizer (`rst_sync_n`) drives all internal flip-flops.
   - All asynchronous protocol inputs (`ui_in[7:2]`, `uio_in[7:4]`) pass through 2-FF synchronizers (`proto_in_s2`, `bidir_in_s2`); DDR edge-detection uses synchronized capture without raw async feedthrough into `jpe_pee`.
6. **16-Byte FIFOs & Silicon Bring-Up Observability (F10):**
   - All 4 FIFOs upgraded to `DEPTH = 16` (`12.8 µs` drain window at 10 Mbps 10BASE-T, > `10 µs` RP2350 SPI latency).
   - Host readback registers: `0x04 = sys_status`, `0x0A = sram_rdata_lo`, `0x0B = sram_rdata_hi` (full SRAM verification readback!), `0x0E = pee0_pc[7:0]`, `0x0F = pee1_pc[7:0]`.
7. **Physical Foundry Sign-Off (F1–F4):**
   - Full OpenROAD PDN (`Metal1` `0.44 µm` followpins, `Metal4` `1.0 µm` V-stripes, `TopMetal1` `2.0 µm` H-stripes, `VPWR`/`VGND` connected to stdcells + both SRAM `VDD!`/`VDDARRAY!`/`VSS!`).
   - Decoupling capacitors (`sg13cmos5l_decap_8`, `sg13cmos5l_decap_4`) + antenna diode repair (`sg13cmos5l_antennanp/A`).
   - Post-route zero slew/cap/fanout violations, **2.0–4.0 ns setup & hold slack**, SPEF/PEX parasitic extraction, ngspice SPICE simulation, Netgen LVS match, and KLayout DRC = 0.

## 2. Host Register Map (SPI / QSPI Oversampled)
- `0x00` (RW): `SYS_CTRL` (`[0]=pee0_run, [1]=pee1_run, [2]=pee0_rst, [3]=pee1_rst, [4]=sram_load, [5]=qspi_en`)
- `0x04` (RO): `SYS_STATUS` (`[7]=pee1_irq, [6]=pee0_irq, [5]=coll, [4]=se0, [3]=p1_rx_avail, [2]=p0_rx_avail, [1]=p1_tx_full, [0]=p0_tx_full`)
- `0x08` (RW): `SRAM_ADDR_LO` (`[7:0]`), `0x09` (RW): `{sram_rd_trig, 5'd0, sram_sel, addr[8]}`
- `0x0A` (RO): `SRAM_RDATA_LO`, `0x0B` (RO): `SRAM_RDATA_HI`
- `0x0C` (WO): `SRAM_WDATA` (16-bit burst write lo/hi with post-write auto-increment)
- `0x0E` (RO): `PEE0_PC_LO`, `0x0F` (RO): `PEE1_PC_LO`
- `0x10..0x11` (RW): `PEE0_CFG`, `0x14..0x15` (RW): `PEE0_CLKDIV`, `0x18..0x1B` (RW): `PEE0_CRC_POLY`, `0x1C..0x1F` (RW): `PEE0_CRC_SEED`, `0x20` (WO): `PEE0_TX_FIFO`, `0x24` (RO): `PEE0_RX_FIFO`
- `0x30..0x31` (RW): `PEE1_CFG`, `0x34..0x35` (RW): `PEE1_CLKDIV`, `0x38..0x3B` (RW): `PEE1_CRC_POLY`, `0x3C..0x3F` (RW): `PEE1_CRC_SEED`, `0x40` (WO): `PEE1_TX_FIFO`, `0x34` (RO): `PEE1_RX_FIFO` *(Note: read `0x34` pops PEE1 RX FIFO; write `0x34` writes PEE1_CLKDIV[7:0])*
