create_clock -name CLK -period 10.0 [get_ports clk]

set_input_delay -clock CLK 1.0 [get_ports rst]

set_output_delay -clock CLK 1.0 [all_outputs]