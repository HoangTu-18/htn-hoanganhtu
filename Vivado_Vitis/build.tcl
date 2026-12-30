cd [file dirname [file normalize [info script]]]
set part xc7a35ticsg324-1L
create_project pkg ./pkg -part $part -force
set_property source_mgmt_mode None [current_project]
add_files {cmp_sort4_ip.v sort_axi.v}
set_property top sort_axi [current_fileset]

ipx::package_project -root_dir ./repo -vendor tu.edu -library user -taxonomy /UserIP -import_files -set_current true
set ip [ipx::current_core]
puts "BUSES [ipx::get_bus_interfaces -of_objects $ip]"
ipx::create_xgui_files $ip
ipx::update_checksums $ip
ipx::save_core $ip
close_project
create_project sort9 ./hw -part $part -force
set_property board_part digilentinc.com:arty-a7-35:part0:1.1 [current_project]
set_property ip_repo_paths [file normalize repo] [current_project]
update_ip_catalog
source system.tcl
set bd [get_files design_1.bd]
set_property synth_checkpoint_mode None $bd
generate_target all $bd
add_files [make_wrapper -files $bd -top]
set_property source_mgmt_mode None [current_project]
set_property top design_1_wrapper [current_fileset]

write_hw_platform -fixed -force -file pre.xsa
launch_runs impl_1 -to_step write_bitstream -jobs 3
wait_on_run impl_1
open_run impl_1
report_timing_summary -file timing.rpt
report_utilization -file usage.rpt
write_hw_platform -fixed -include_bit -force -file sort9.xsa
exit
