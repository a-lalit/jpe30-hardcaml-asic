* JPE-3.0 Monte Carlo Sample 24
.temp 125
.model nmos_mc nmos level=54 version=4.8.2 vth0=0.3242 u0=0.036 toxm=2.45e-9 lint=1.0e-8
.model pmos_mc pmos level=54 version=4.8.2 vth0=-0.4111 u0=0.013 toxm=2.45e-9 lint=1.0e-8
.subckt inv_mc in out vdd vss
Mp out in vdd vdd pmos_mc W=2.4u L=0.13u
Mn out in vss vss nmos_mc W=1.2u L=0.13u
.ends
Vdd vdd 0 1.2572
Vss vss 0 0
Vin in0 0 PULSE(0 1.2572 1n 0.1n 0.1n 8.2n 16.67n)
X1 in0 n1 vdd vss inv_mc
C1 n1 0 35f
X2 n1 n2 vdd vss inv_mc
C2 n2 0 35f
X3 n2 n3 vdd vss inv_mc
C3 n3 0 35f
X4 n3 out vdd vss inv_mc
C4 out 0 50f
.tran 10p 36n
.meas tran tpd TRIG v(in0) VAL=0.6286 RISE=2 TARG v(out) VAL=0.6286 RISE=2
.meas tran slew TRIG v(out) VAL=0.2514 RISE=2 TARG v(out) VAL=1.0058 RISE=2
.end
