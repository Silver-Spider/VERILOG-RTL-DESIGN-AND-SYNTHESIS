# ####################################################################

#  Created by Encounter(R) RTL Compiler v12.10-s012_1 on Fri Dec 11 20:26:55 +0600 2026

# ####################################################################

set sdc_version 1.7

set_units -capacitance 1.0fF
set_units -time 1000.0ps

# Set the current design
current_design alu

create_clock -name "VCLK" -period 10.0 -waveform {0.0 5.0} 
set_clock_gating_check -setup 0.0 
set_input_delay -clock [get_clocks VCLK] -add_delay 1.0 [get_ports {A[3]}]
set_input_delay -clock [get_clocks VCLK] -add_delay 1.0 [get_ports {A[2]}]
set_input_delay -clock [get_clocks VCLK] -add_delay 1.0 [get_ports {A[1]}]
set_input_delay -clock [get_clocks VCLK] -add_delay 1.0 [get_ports {A[0]}]
set_input_delay -clock [get_clocks VCLK] -add_delay 1.0 [get_ports {B[3]}]
set_input_delay -clock [get_clocks VCLK] -add_delay 1.0 [get_ports {B[2]}]
set_input_delay -clock [get_clocks VCLK] -add_delay 1.0 [get_ports {B[1]}]
set_input_delay -clock [get_clocks VCLK] -add_delay 1.0 [get_ports {B[0]}]
set_input_delay -clock [get_clocks VCLK] -add_delay 1.0 [get_ports {SEL[2]}]
set_input_delay -clock [get_clocks VCLK] -add_delay 1.0 [get_ports {SEL[1]}]
set_input_delay -clock [get_clocks VCLK] -add_delay 1.0 [get_ports {SEL[0]}]
set_output_delay -clock [get_clocks VCLK] -add_delay 1.0 [get_ports {Y[3]}]
set_output_delay -clock [get_clocks VCLK] -add_delay 1.0 [get_ports {Y[2]}]
set_output_delay -clock [get_clocks VCLK] -add_delay 1.0 [get_ports {Y[1]}]
set_output_delay -clock [get_clocks VCLK] -add_delay 1.0 [get_ports {Y[0]}]
set_output_delay -clock [get_clocks VCLK] -add_delay 1.0 [get_ports Carry]
set_output_delay -clock [get_clocks VCLK] -add_delay 1.0 [get_ports Zero]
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
