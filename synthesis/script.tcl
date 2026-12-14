set_attribute lib_search_path $::env(GENUS_LIB_DIR)
set_attribute hdl_search_path [file normalize rtl]
set_attribute library fast_vdd1v0_basicCells.lib

read_hdl [glob rtl/*.v]
elaborate

set_attribute dont_use true [ find /lib* -libcell SDFF* ]
define_clock -period 10000 -name clk [ get_ports clk ]
external_delay -input 0 -clock clk [ all_inputs ]
external_delay -output 0 -clock clk [ all_outputs ]

syn_generic -effort medium
syn_map
syn_opt

report_timing
report_area
report_power

write_hdl > netlist.v
write_sdc > constraint.sdc
