* JPE-3.1 TT Mux RC Characterization (200 Ohm mux + 15 pF board load)
.lib "ihp130_bsim4_corners.inc" ss
.temp 125

.subckt inv_x4 in out vdd vss
Xp out in vdd vdd sg13_lv_pmos w=2.4u l=0.13u
Xn out in vss vss sg13_lv_nmos w=1.2u l=0.13u
.ends
.subckt inv_x16 in out vdd vss
Xp out in vdd vdd sg13_lv_pmos w=9.6u l=0.13u
Xn out in vss vss sg13_lv_nmos w=4.8u l=0.13u
.ends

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
