# Timer Module Timing Constraints

# Create actual clock
create_clock -name CLK -period 10 [get_ports clk]

# Input delay
set_input_delay -clock CLK 1 [get_ports {rst en}]

# Output delay
set_output_delay -clock CLK 1 [all_outputs]