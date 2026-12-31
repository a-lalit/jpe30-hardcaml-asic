#!/usr/bin/env python3
"""
JPE-3.0 Advanced Transistor-Level SPICE Verification Suite (IHP 130nm BSIM4 Corners).
Runs 4 self-checking ngspice analyses:
  1. 60 MHz Clock-Tree RC Buffer Chain across 3 PVT corners (SS 1.08V 125C, TT 1.20V 27C, FF 1.32V -40C)
  2. Differential USB/10BASE-T Output Driver Eye & Skew (2 pF pad load, 20 MHz Manchester half-bit)
  3. Open-Drain I2C/CAN/1-Wire Wired-AND Pull-Up & Dominant VOL Margin (4.7k pull-up, 20 pF bus)
  4. 25-Run Monte Carlo Vt (+/-45 mV) + VDD Droop (+/-10%) Statistical Corner Stress
"""

from __future__ import annotations
import math
import os
import random
import re
import subprocess
import sys

SPICE_DIR = os.path.dirname(os.path.abspath(__file__))
CORNERS_INC = "ihp130_bsim4_corners.inc"

INV_SUBCKT = """
.subckt inv_x4 in out vdd vss
Xp out in vdd vdd sg13_lv_pmos w=2.4u l=0.13u
Xn out in vss vss sg13_lv_nmos w=1.2u l=0.13u
.ends
.subckt inv_x16 in out vdd vss
Xp out in vdd vdd sg13_lv_pmos w=9.6u l=0.13u
Xn out in vss vss sg13_lv_nmos w=4.8u l=0.13u
.ends
"""


def run_ngspice(name: str, netlist: str) -> str:
    sp_path = os.path.join(SPICE_DIR, f"{name}.sp")
    with open(sp_path, "w") as f:
        f.write(netlist)
    proc = subprocess.run(
        ["ngspice", "-b", f"{name}.sp"],
        cwd=SPICE_DIR,
        capture_output=True,
        text=True,
        check=False,
    )
    out = proc.stdout + "\n" + proc.stderr
    if proc.returncode != 0 or "nan" in out.lower():
        raise RuntimeError(f"ngspice failed on {name} (rc={proc.returncode}):\n{out[-1200:]}")
    return out


def parse_meas(log: str, key: str) -> float:
    m = re.search(rf"^\s*{re.escape(key)}\s*=\s*([+-]?[0-9.eE+-]+)", log, re.MULTILINE | re.IGNORECASE)
    if not m:
        raise ValueError(f"Missing measurement '{key}' in ngspice output:\n{log[-1000:]}")
    val = float(m.group(1))
    if math.isnan(val) or math.isinf(val):
        raise ValueError(f"Invalid measurement '{key}' = {val}")
    return val


def sim1_pvt_clock_tree() -> None:
    print("=== SIM 1: 60 MHz Clock-Tree RC Buffer Chain (3 PVT Corners) ===")
    corners = [
        ("ss", 1.08, 125),
        ("tt", 1.20, 27),
        ("ff", 1.32, -40),
    ]
    for lib, vdd, temp in corners:
        vmid = vdd * 0.5
        v20, v80 = vdd * 0.2, vdd * 0.8
        net = f"""* JPE-3.0 Clock-Tree PVT ({lib} {vdd}V {temp}C)
.lib "{CORNERS_INC}" {lib}
.temp {temp}
{INV_SUBCKT}
Vdd vdd 0 {vdd}
Vss vss 0 0
Vclk clk_in 0 PULSE(0 {vdd} 2n 0.12n 0.12n 8.21n 16.67n)
X1 clk_in n1 vdd vss inv_x4
R1 n1 n1r 85
C1 n1r 0 45f
X2 n1r n2 vdd vss inv_x4
R2 n2 n2r 120
C2 n2r 0 65f
X3 n2r n3 vdd vss inv_x16
R3 n3 clk_leaf 60
C3 clk_leaf 0 180f
X4 clk_leaf clk_end vdd vss inv_x16
C4 clk_end 0 120f
.tran 10p 40n
.meas tran tpd_lh TRIG v(clk_in) VAL={vmid:.4f} RISE=2 TARG v(clk_end) VAL={vmid:.4f} RISE=2
.meas tran tpd_hl TRIG v(clk_in) VAL={vmid:.4f} FALL=2 TARG v(clk_end) VAL={vmid:.4f} FALL=2
.meas tran slew_r TRIG v(clk_end) VAL={v20:.4f} RISE=2 TARG v(clk_end) VAL={v80:.4f} RISE=2
.meas tran slew_f TRIG v(clk_end) VAL={v80:.4f} FALL=2 TARG v(clk_end) VAL={v20:.4f} FALL=2
.end
"""
        log = run_ngspice(f"sim1_clk_{lib}", net)
        tpd_lh = parse_meas(log, "tpd_lh") * 1e9
        tpd_hl = parse_meas(log, "tpd_hl") * 1e9
        slew_r = parse_meas(log, "slew_r") * 1e9
        slew_f = parse_meas(log, "slew_f") * 1e9
        print(f"  [{lib.upper()} {vdd:.2f}V {temp:+4d}C] tpd_lh={tpd_lh:.3f} ns  tpd_hl={tpd_hl:.3f} ns  slew_r={slew_r:.3f} ns  slew_f={slew_f:.3f} ns")
        assert 0.01 < tpd_lh < 4.50 and 0.01 < tpd_hl < 4.50 and abs(tpd_lh - tpd_hl) < 0.25, f"Clock delay/skew out of spec at {lib}"
        assert 0.005 < slew_r < 0.595 and 0.005 < slew_f < 0.595, f"Clock slew violated 0.595ns limit at {lib}"
    print("  PASS SIM 1: All 3 PVT corners clean (< 4.50 ns SS delay, < 0.60 ns slew).\n")


def sim2_diff_io_eye() -> None:
    print("=== SIM 2: Differential USB/10BASE-T Output Driver Eye & Skew (2 pF Pad) ===")
    vdd = 1.20
    net = f"""* JPE-3.0 Differential Output Driver (20 MHz Manchester half-bit, 2 pF load)
.lib "{CORNERS_INC}" tt
.temp 27
{INV_SUBCKT}
Vdd vdd 0 {vdd}
Vss vss 0 0
Vdin din 0 PULSE(0 {vdd} 5n 0.2n 0.2n 24.8n 50n)
* True path (dp) and complementary path (dm)
Xp1 din p1 vdd vss inv_x4
Xp2 p1 dp vdd vss inv_x16
Cp dp 0 2p
Xm1 din m1 vdd vss inv_x4
Xm2 m1 m2 vdd vss inv_x4
Xm3 m2 dm vdd vss inv_x16
Cm dm 0 2p
.tran 20p 120n
.meas tran voh_dp MAX v(dp) FROM=15n TO=29n
.meas tran vol_dp MIN v(dp) FROM=40n TO=54n
.meas tran voh_dm MAX v(dm) FROM=40n TO=54n
.meas tran vol_dm MIN v(dm) FROM=15n TO=29n
.meas tran t_dp_r WHEN v(dp)={vdd*0.5:.4f} RISE=2
.meas tran t_dm_f WHEN v(dm)={vdd*0.5:.4f} FALL=2
.end
"""
    log = run_ngspice("sim2_diff_io", net)
    voh_dp = parse_meas(log, "voh_dp")
    vol_dp = parse_meas(log, "vol_dp")
    voh_dm = parse_meas(log, "voh_dm")
    vol_dm = parse_meas(log, "vol_dm")
    skew = abs(parse_meas(log, "t_dp_r") - parse_meas(log, "t_dm_f")) * 1e9
    print(f"  [TT 1.20V 2pF] dp: VOH={voh_dp:.3f}V VOL={vol_dp:.3f}V | dm: VOH={voh_dm:.3f}V VOL={vol_dm:.3f}V | skew={skew:.3f} ns")
    assert voh_dp > 1.14 and vol_dp < 0.06 and voh_dm > 1.14 and vol_dm < 0.06
    assert skew < 2.0, f"Differential skew too high: {skew:.3f} ns"
    print("  PASS SIM 2: Rail-to-rail differential eye & <2 ns skew verified.\n")


def sim3_open_drain_can_i2c() -> None:
    print("=== SIM 3: Open-Drain CAN / I2C / 1-Wire Wired-AND Pull-Up & VOL Margin ===")
    vdd = 1.20
    net = f"""* JPE-3.0 Open-Drain Wired-AND Bus (4.7k pull-up, 20 pF bus cap)
.lib "{CORNERS_INC}" ss
.temp 125
Vdd vdd 0 {vdd}
Vss vss 0 0
Voe oe_n 0 PULSE(0 {vdd} 50n 1n 1n 200n 500n)
Rpu vdd bus 4.7k
Cbus bus 0 20p
Xn_od bus oe_n vss vss sg13_lv_nmos w=12u l=0.13u
.tran 0.5n 480n
.meas tran vol_dom MIN v(bus) FROM=100n TO=240n
.meas tran voh_rec MAX v(bus) FROM=420n TO=475n
.end
"""
    log = run_ngspice("sim3_open_drain", net)
    vol = parse_meas(log, "vol_dom")
    voh = parse_meas(log, "voh_rec")
    print(f"  [SS 1.20V 125C 4.7k/20pF] Dominant VOL={vol*1e3:.2f} mV | Recessive VOH={voh:.3f} V")
    assert vol < 0.15 and voh > 1.05
    print("  PASS SIM 3: Open-drain dominant VOL < 150 mV & recessive recovery verified.\n")


def sim4_monte_carlo_pvt() -> None:
    print("=== SIM 4: 25-Run Monte Carlo Vt (+/-45 mV) + VDD Droop (+/-10%) Stress ===")
    rng = random.Random(202703)
    worst_tpd = 0.0
    worst_slew = 0.0
    for idx in range(25):
        vdd = rng.uniform(1.08, 1.32)
        dvth_n = rng.uniform(-0.045, 0.045)
        dvth_p = rng.uniform(-0.045, 0.045)
        temp = rng.choice([-40, 27, 85, 125])
        vthn = 0.36 + dvth_n
        vthp = -0.37 + dvth_p
        net = f"""* JPE-3.0 Monte Carlo Sample {idx}
.temp {temp}
.model nmos_mc nmos level=54 version=4.8.2 vth0={vthn:.4f} u0=0.036 toxm=2.45e-9 lint=1.0e-8
.model pmos_mc pmos level=54 version=4.8.2 vth0={vthp:.4f} u0=0.013 toxm=2.45e-9 lint=1.0e-8
.subckt inv_mc in out vdd vss
Mp out in vdd vdd pmos_mc W=2.4u L=0.13u
Mn out in vss vss nmos_mc W=1.2u L=0.13u
.ends
Vdd vdd 0 {vdd:.4f}
Vss vss 0 0
Vin in0 0 PULSE(0 {vdd:.4f} 1n 0.1n 0.1n 8.2n 16.67n)
X1 in0 n1 vdd vss inv_mc
C1 n1 0 35f
X2 n1 n2 vdd vss inv_mc
C2 n2 0 35f
X3 n2 n3 vdd vss inv_mc
C3 n3 0 35f
X4 n3 out vdd vss inv_mc
C4 out 0 50f
.tran 10p 36n
.meas tran tpd TRIG v(in0) VAL={vdd*0.5:.4f} RISE=2 TARG v(out) VAL={vdd*0.5:.4f} RISE=2
.meas tran slew TRIG v(out) VAL={vdd*0.2:.4f} RISE=2 TARG v(out) VAL={vdd*0.8:.4f} RISE=2
.end
"""
        log = run_ngspice("sim4_mc_tmp", net)
        tpd = parse_meas(log, "tpd") * 1e9
        slew = parse_meas(log, "slew") * 1e9
        worst_tpd = max(worst_tpd, tpd)
        worst_slew = max(worst_slew, slew)
        assert 0.01 < tpd < 4.50 and 0.005 < slew < 0.595
    print(f"  [25/25 MC Samples] Worst-case 4-stage delay={worst_tpd:.3f} ns, worst slew={worst_slew:.3f} ns (60 MHz period=16.67 ns)")
    print("  PASS SIM 4: 25/25 Monte Carlo Vt/VDD/Temp stress samples passed with 0 NaNs.\n")




def sim5_tt_mux_rc() -> None:
    print("=== SIM 5: Tiny Tapeout Mux RC (R_mux=200 Ohm, C_load=15 pF, SS 1.08V 125C) ===")
    net = f"""* JPE-3.1 TT Mux RC Characterization (200 Ohm mux + 15 pF board load)
.lib "{CORNERS_INC}" ss
.temp 125
{INV_SUBCKT}
Vdd vdd 0 1.08
Vss vss 0 0
Vdin din 0 PULSE(0 1.08 5n 0.2n 0.2n 40n 100n)
Xdrv din pad_int vdd vss inv_x16
Rmux pad_int pad_pin 200
Cload pad_pin 0 15p
* Open-drain path through TT mux
Voe oe_n 0 PULSE(0 1.08 10n 1n 1n 50n 120n)
Rpu vdd od_pin 4.7k
Cod od_pin 0 15p
Rmux_od od_int od_pin 200
Xn_od od_int oe_n vss vss sg13_lv_nmos w=12u l=0.13u
.tran 50p 110n
.meas tran t_rise_mux TRIG v(pad_pin) VAL=0.216 RISE=1 TARG v(pad_pin) VAL=0.864 RISE=1
.meas tran t_fall_mux TRIG v(pad_pin) VAL=0.864 FALL=1 TARG v(pad_pin) VAL=0.216 FALL=1
.meas tran vol_od_mux MIN v(od_pin) FROM=25n TO=55n
.end
"""
    log = run_ngspice("sim5_tt_mux_rc", net)
    tr = parse_meas(log, "t_rise_mux") * 1e9
    tf = parse_meas(log, "t_fall_mux") * 1e9
    vol = parse_meas(log, "vol_od_mux")
    print(f"  [TT MUX 200R/15pF SS] tr={tr:.2f} ns  tf={tf:.2f} ns  open-drain VOL={vol:.4f} V")
    assert tr < 40.0 and tf < 40.0, f"TT mux RC edge too slow: tr={tr:.2f}ns tf={tf:.2f}ns"
    assert vol < 0.20, f"Open-drain VOL through TT mux too high: {vol:.4f}V"
    print("  PASS SIM 5: TT mux RC (200R/15pF) characterized; open-drain VOL < 0.20 V (external level shifters required for 3.3V/5V).\n")


def main() -> int:
    sim1_pvt_clock_tree()
    sim2_diff_io_eye()
    sim3_open_drain_can_i2c()
    sim4_monte_carlo_pvt()
    sim5_tt_mux_rc()
    print("ALL 5 JPE-3.1 ADVANCED SPICE VERIFICATION SUITES PASSED!")
    return 0


if __name__ == "__main__":
    sys.exit(main())
