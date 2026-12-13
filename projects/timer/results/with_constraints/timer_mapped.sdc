# ####################################################################

#  Created by Encounter(R) RTL Compiler v12.10-s012_1 on Sat Dec 12 01:24:17 +0600 2026

# ####################################################################

set sdc_version 1.7

set_units -capacitance 1.0fF
set_units -time 1000.0ps

# Set the current design
current_design timer

create_clock -name "CLK" -add -period 10.0 -waveform {0.0 5.0} [get_ports clk]
set_clock_gating_check -setup 0.0 
set_input_delay -clock [get_clocks CLK] -add_delay 1.0 [get_ports rst]
set_input_delay -clock [get_clocks CLK] -add_delay 1.0 [get_ports en]
set_output_delay -clock [get_clocks CLK] -add_delay 1.0 [get_ports {count[3]}]
set_output_delay -clock [get_clocks CLK] -add_delay 1.0 [get_ports {count[2]}]
set_output_delay -clock [get_clocks CLK] -add_delay 1.0 [get_ports {count[1]}]
set_output_delay -clock [get_clocks CLK] -add_delay 1.0 [get_ports {count[0]}]
set_output_delay -clock [get_clocks CLK] -add_delay 1.0 [get_ports done]
set_wire_load_mode "enclosed"
set_dont_use [get_lib_cells NangateOpenCellLibrary/ANTENNA_X1]
set_dont_use [get_lib_cells NangateOpenCellLibrary/FILLCELL_X1]
set_dont_use [get_lib_cells NangateOpenCellLibrary/TAPCELL_X1]
set_dont_use [get_lib_cells NangateOpenCellLibrary/FILLCELL_X2]
set_dont_use [get_lib_cells NangateOpenCellLibrary/FILLCELL_X4]
set_dont_use [get_lib_cells NangateOpenCellLibrary/FILLCELL_X8]
set_dont_use [get_lib_cells NangateOpenCellLibrary/FILLCELL_X16]
set_dont_use [get_lib_cells NangateOpenCellLibrary/FILLCELL_X32]
set_dont_use [get_lib_cells NangateOpenCellLibrary/LOGIC0_X1]
set_dont_use [get_lib_cells NangateOpenCellLibrary/LOGIC1_X1]
