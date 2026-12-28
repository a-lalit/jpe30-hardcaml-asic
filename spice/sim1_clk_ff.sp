* JPE-3.0 Clock-Tree PVT (ff 1.32V -40C)
.lib "/tmp/gh_repo_jpe30/spice/ihp130_bsim4_corners.inc" ff
.temp -40

.subckt inv_x4 in out vdd vss
Xp out in vdd vdd sg13_lv_pmos w=2.4u l=0.13u
Xn out in vss vss sg13_lv_nmos w=1.2u l=0.13u
.ends
.subckt inv_x16 in out vdd vss
Xp out in vdd vdd sg13_lv_pmos w=9.6u l=0.13u
Xn out in vss vss sg13_lv_nmos w=4.8u l=0.13u
.ends

Vdd vdd 0 1.32
Vss vss 0 0
Vclk clk_in 0 PULSE(0 1.32 2n 0.12n 0.12n 8.21n 16.67n)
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
.meas tran tpd_lh TRIG v(clk_in) VAL=0.6600 RISE=2 TARG v(clk_end) VAL=0.6600 RISE=2
.meas tran tpd_hl TRIG v(clk_in) VAL=0.6600 FALL=2 TARG v(clk_end) VAL=0.6600 FALL=2
.meas tran slew_r TRIG v(clk_end) VAL=0.2640 RISE=2 TARG v(clk_end) VAL=1.0560 RISE=2
.meas tran slew_f TRIG v(clk_end) VAL=1.0560 FALL=2 TARG v(clk_end) VAL=0.2640 FALL=2
.end
