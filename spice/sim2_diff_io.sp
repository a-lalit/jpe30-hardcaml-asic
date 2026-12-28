* JPE-3.0 Differential Output Driver (20 MHz Manchester half-bit, 2 pF load)
.lib "/tmp/gh_repo_jpe30/spice/ihp130_bsim4_corners.inc" tt
.temp 27

.subckt inv_x4 in out vdd vss
Xp out in vdd vdd sg13_lv_pmos w=2.4u l=0.13u
Xn out in vss vss sg13_lv_nmos w=1.2u l=0.13u
.ends
.subckt inv_x16 in out vdd vss
Xp out in vdd vdd sg13_lv_pmos w=9.6u l=0.13u
Xn out in vss vss sg13_lv_nmos w=4.8u l=0.13u
.ends

Vdd vdd 0 1.2
Vss vss 0 0
Vdin din 0 PULSE(0 1.2 5n 0.2n 0.2n 24.8n 50n)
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
.meas tran t_dp_r WHEN v(dp)=0.6000 RISE=2
.meas tran t_dm_f WHEN v(dm)=0.6000 FALL=2
.end
