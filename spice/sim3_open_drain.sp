* JPE-3.0 Open-Drain Wired-AND Bus (4.7k pull-up, 20 pF bus cap)
.lib "/tmp/gh_repo_jpe30/spice/ihp130_bsim4_corners.inc" ss
.temp 125
Vdd vdd 0 1.2
Vss vss 0 0
Voe oe_n 0 PULSE(0 1.2 50n 1n 1n 200n 500n)
Rpu vdd bus 4.7k
Cbus bus 0 20p
Xn_od bus oe_n vss vss sg13_lv_nmos w=12u l=0.13u
.tran 0.5n 480n
.meas tran vol_dom MIN v(bus) FROM=100n TO=240n
.meas tran voh_rec MAX v(bus) FROM=420n TO=475n
.end
