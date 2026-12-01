# Run with Vivado HLS 2018.2. See README for required environment variables.
set here [file dirname [file normalize [info script]]]
foreach key {SSAN_PARAMETERS SSAN_HLS_PROJECT} {
    if {![info exists ::env($key)] || $::env($key) eq ""} {error "Set $key first"}
}
set weights [file normalize $::env(SSAN_PARAMETERS)]
set project [file normalize $::env(SSAN_HLS_PROJECT)]
foreach name {manifest.json parameters.hpp axis_vectors.txt} {
    if {![file isfile [file join $weights $name]]} {error "Missing $name in $weights"}
}
if {[file exists $project]} {error "Use a fresh SSAN_HLS_PROJECT directory"}
set clock_mhz 100
if {[info exists ::env(SSAN_CLOCK_MHZ)]} {set clock_mhz $::env(SSAN_CLOCK_MHZ)}
if {![string is double -strict $clock_mhz] || $clock_mhz < 10 || $clock_mhz > 150} {
    error "SSAN_CLOCK_MHZ must be between 10 and 150"
}
open_project $project
set_top ssan_accelerator
# Synthesize a local snapshot of the generated weights for this IP build.
file mkdir [file join $project parameters]
foreach name {manifest.json parameters.hpp axis_vectors.txt} {
    file copy [file join $weights $name] [file join $project parameters $name]
}
set includes [file join $project parameters]
add_files [file join [file dirname $here] hls ssan.cpp] -cflags "-std=c++11 -DSSAN_HLS -I\"$includes\""
add_files -tb [file join [file dirname $here] hls test_axis.cpp] -cflags "-std=c++11"
open_solution solution
set_part xc7z020clg400-1
create_clock -period [expr {1000.0 / $clock_mhz}] -name default
config_rtl -reset control -reset_level low
csim_design -argv [list [file join $includes axis_vectors.txt]]
csynth_design
export_design -format ip_catalog -rtl verilog
set clock_file [open [file join $project clock_mhz.txt] w]
puts $clock_file $clock_mhz
close $clock_file
exit
