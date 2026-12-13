# barrel_shifter technology mapping with Encounter RTL Compiler.
# Set use_constraints to 1 in a fresh RC session to load the input SDC.
if {![info exists use_constraints]} { set use_constraints 0 }
if {![info exists ::env(ADLD_LIBERTY)] || ![file isfile $::env(ADLD_LIBERTY)]} {
    error "Set ADLD_LIBERTY to the path of a readable Nangate 45 nm typical Liberty file."
}

set project [file dirname [file dirname [file normalize [info script]]]]
set liberty [file normalize $::env(ADLD_LIBERTY)]
set_attribute lib_search_path [list [file dirname $liberty]] /
set_attribute library [file tail $liberty] /
read_hdl -v2001 [file join $project rtl design.v]
elaborate barrel_shifter

set mode without_constraints
if {$use_constraints == 1} {
    read_sdc [file join $project constraints my_constraints.sdc]
    set mode with_constraints
}
set out [file join $project build $mode]
file mkdir $out
report clocks

# Technology-mapped synthesis
synthesize -to_mapped -effort medium

# Generate reports
report area > $out/area.rpt
report gates > $out/gates.rpt
report timing > $out/timing.rpt
report power > $out/power.rpt
report clocks > $out/clocks.rpt
report timing -lint > $out/timing_lint.rpt

# Export gate-level netlist
write_hdl > $out/barrel_shifter_netlist.v

# Export SDC
write_sdc > $out/barrel_shifter_mapped.sdc
