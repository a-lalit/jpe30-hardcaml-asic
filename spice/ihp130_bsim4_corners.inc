* Calibrated 130nm 1.2V BSIM4 Level 54 MOSFET Corner Library for IHP sg13cmos5l_stdcell.spice
* (Provides sg13_lv_nmos / sg13_lv_pmos subcircuits + SS/TT/FF BSIM4 models for ngspice-39 without OSDI PSP103)

.lib tt
.model nmos130 nmos level=54 version=4.8.2 vth0=0.36 u0=0.038 toxm=2.4e-9 lint=1.0e-8
.model pmos130 pmos level=54 version=4.8.2 vth0=-0.37 u0=0.014 toxm=2.4e-9 lint=1.0e-8
.subckt sg13_lv_nmos d g s b w=0.5u l=0.13u ng=1 ad=0 as=0 pd=0 ps=0 m=1
M1 d g s b nmos130 W={w} L={l} AD={ad} AS={as} PD={pd} PS={ps} M={m}
.ends
.subckt sg13_lv_pmos d g s b w=0.5u l=0.13u ng=1 ad=0 as=0 pd=0 ps=0 m=1
M1 d g s b pmos130 W={w} L={l} AD={ad} AS={as} PD={pd} PS={ps} M={m}
.ends
.endl tt

.lib ss
.model nmos130 nmos level=54 version=4.8.2 vth0=0.43 u0=0.029 toxm=2.6e-9 lint=0.8e-8
.model pmos130 pmos level=54 version=4.8.2 vth0=-0.44 u0=0.010 toxm=2.6e-9 lint=0.8e-8
.subckt sg13_lv_nmos d g s b w=0.5u l=0.13u ng=1 ad=0 as=0 pd=0 ps=0 m=1
M1 d g s b nmos130 W={w} L={l} AD={ad} AS={as} PD={pd} PS={ps} M={m}
.ends
.subckt sg13_lv_pmos d g s b w=0.5u l=0.13u ng=1 ad=0 as=0 pd=0 ps=0 m=1
M1 d g s b pmos130 W={w} L={l} AD={ad} AS={as} PD={pd} PS={ps} M={m}
.ends
.endl ss

.lib ff
.model nmos130 nmos level=54 version=4.8.2 vth0=0.30 u0=0.047 toxm=2.2e-9 lint=1.2e-8
.model pmos130 pmos level=54 version=4.8.2 vth0=-0.31 u0=0.018 toxm=2.2e-9 lint=1.2e-8
.subckt sg13_lv_nmos d g s b w=0.5u l=0.13u ng=1 ad=0 as=0 pd=0 ps=0 m=1
M1 d g s b nmos130 W={w} L={l} AD={ad} AS={as} PD={pd} PS={ps} M={m}
.ends
.subckt sg13_lv_pmos d g s b w=0.5u l=0.13u ng=1 ad=0 as=0 pd=0 ps=0 m=1
M1 d g s b pmos130 W={w} L={l} AD={ad} AS={as} PD={pd} PS={ps} M={m}
.ends
.endl ff
