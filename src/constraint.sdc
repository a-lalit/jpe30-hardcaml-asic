# JPE-3.1 (tt_um_jpe30) Timing Constraints (60 MHz / 16.67 ns target, ihp-sg13cmos5l)
create_clock -name clk -period 16.67 [get_ports clk]
set_clock_uncertainty 0.25 [get_clocks clk]
set_clock_transition 0.25 [get_clocks clk]

set_input_delay -clock clk -max 3.0 [remove_from_collection [all_inputs] [get_ports clk]]
set_input_delay -clock clk -min 0.2 [remove_from_collection [all_inputs] [get_ports clk]]
set_output_delay -clock clk -max 3.0 [all_outputs]
set_output_delay -clock clk -min 0.2 [all_outputs]

set_max_transition 0.60 [current_design]
set_max_fanout 16 [current_design]
