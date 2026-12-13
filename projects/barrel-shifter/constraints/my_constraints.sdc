# Virtual clock for combinational circuit

create_clock -name VCLK -period 10

set_input_delay -clock VCLK 1 [all_inputs]

set_output_delay -clock VCLK 1 [all_outputs]