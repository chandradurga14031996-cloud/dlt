# Vivado 2018.2 full SSAN build driver. Run from a clean Vivado session.
set here [file dirname [file normalize [info script]]]
source [file join $here create_ssan_block_design.tcl]
set reports [file join $project_dir reports]
file mkdir $reports
# Apply the DSP limit to top-level and out-of-context synthesis runs.
foreach run [get_runs -filter {IS_SYNTHESIS == 1}] {
    set_property STEPS.SYNTH_DESIGN.ARGS.MAX_DSP 0 $run
}
set_property STEPS.POWER_OPT_DESIGN.IS_ENABLED true [get_runs impl_1]
launch_runs synth_1 -jobs 4
wait_on_run synth_1
if {[get_property PROGRESS [get_runs synth_1]] ne "100%"} {error "Synthesis incomplete"}
launch_runs impl_1 -to_step route_design -jobs 4
wait_on_run impl_1
if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} {error "Implementation incomplete"}
open_run impl_1
report_utilization -file [file join $reports utilization_routed.rpt]
report_timing_summary -file [file join $reports timing_summary_routed.rpt]
report_power -file [file join $reports power_routed.rpt]
report_drc -file [file join $reports drc_routed.rpt]
report_route_status -file [file join $reports route_status.rpt]
set dsps [get_cells -hier -quiet -filter {REF_NAME =~ DSP48*}]
if {[llength $dsps] != 0} {error "Zero-DSP target failed"}
foreach delay {max min} {
    set paths [get_timing_paths -delay_type $delay -max_paths 1]
    if {[llength $paths] == 0} {error "No constrained timing path found ($delay)"}
    if {[get_property SLACK [lindex $paths 0]] < 0} {error "Timing failed ($delay)"}
}
# Pair the bitstream with the HWH from this block design.
set hwh_candidates [glob -nocomplain -directory $project_dir */sources_1/bd/$design_name/hw_handoff/$design_name.hwh]
if {[llength $hwh_candidates] != 1} {error "Expected exactly one generated block-design HWH"}
set output [file join $project_dir ssan_full_top.bit]
write_bitstream $output
file copy [lindex $hwh_candidates 0] [file rootname $output].hwh
file copy $weight_manifest [file rootname $output].manifest.json
puts "PYNQ overlay and matching HWH: $output"
puts "Power report is a Vivado estimate. Measure board-input power separately."
