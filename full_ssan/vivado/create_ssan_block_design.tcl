# ==============================================================================
# VIVADO IP INTEGRATOR — FULL TRAINED SSAN BUILD
# Target Board : AMD-Xilinx PYNQ-Z2 (Zynq-7020 SoC / xc7z020clg400-1)
# Design Name  : ssan_pynqz2_bd
# ==============================================================================

set design_name "ssan_pynqz2_bd"
set target_part "xc7z020clg400-1"

foreach key {SSAN_HLS_PROJECT SSAN_VIVADO_PROJECT} {
    if {![info exists ::env($key)] || $::env($key) eq ""} {error "Set $key first"}
}
set hls_project [file normalize $::env(SSAN_HLS_PROJECT)]
set project_dir [file normalize $::env(SSAN_VIVADO_PROJECT)]
set ip_repo_dir [file join $hls_project solution impl ip]
if {![file isfile [file join $ip_repo_dir component.xml]]} {error "Full SSAN IP missing. Run build_hls.tcl first."}
set weight_manifest [file join $hls_project parameters manifest.json]
if {![file isfile $weight_manifest]} {error "HLS build checkpoint manifest missing."}
set clk_file [open [file join $hls_project clock_mhz.txt] r]
set clock_mhz [string trim [read $clk_file]]
close $clk_file
if {[llength [get_projects -quiet]] != 0} {
    error "Close the existing project before sourcing this script."
}
if {[file exists $project_dir]} {
    error "Build directory already exists. Rename it or remove it after backing up."
}
set board_parts [get_board_parts -quiet *pynq-z2*]
if {[llength $board_parts] == 0} {
    error "Install PYNQ-Z2 board files for Vivado and restart Vivado."
}
create_project ssan_pynqz2_proj $project_dir -part $target_part
set_property board_part [lindex $board_parts 0] [current_project]
set_property ip_repo_paths [list $ip_repo_dir] [current_project]
update_ip_catalog
if {![llength [get_ipdefs -all xilinx.com:hls:ssan_accelerator:1.0]]} {
    error "Expected full SSAN HLS IP was not indexed"
}

# Create Block Design in Vivado IP Integrator
puts "INFO: Creating Vivado IP Integrator Block Design '$design_name'..."
create_bd_design $design_name

# ------------------------------------------------------------------------------
# 1. INSTANTIATE ZYNQ-7020 PROCESSING SYSTEM 7 (PS7)
# ------------------------------------------------------------------------------
puts "INFO: Instantiating Zynq-7020 Processing System..."
set processing_system7_0 [create_bd_cell -type ip -vlnv xilinx.com:ip:processing_system7:5.5 processing_system7_0]

apply_bd_automation -rule xilinx.com:bd_rule:processing_system7 -config {make_external "FIXED_IO, DDR" apply_board_preset "1" Master "Disable" Slave "Disable"} [get_bd_cells processing_system7_0]
set_property -dict [list \
    CONFIG.PCW_FPGA0_PERIPHERAL_FREQMHZ $clock_mhz \
    CONFIG.PCW_USE_M_AXI_GP0 {1} \
    CONFIG.PCW_USE_S_AXI_HP0 {1} \
    CONFIG.PCW_EN_CLK0_PORT {1} \
    CONFIG.PCW_EN_RST0_PORT {1} \
] $processing_system7_0

# ------------------------------------------------------------------------------
# 2. INSTANTIATE PROCESSOR SYSTEM RESET
# ------------------------------------------------------------------------------
puts "INFO: Instantiating Processor System Reset Block..."
set rst_ps7_0 [create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 rst_ps7_0]

set_property CONFIG.C_EXT_RESET_HIGH {0} $rst_ps7_0
set reset_locked [create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 reset_locked]
set_property -dict [list CONFIG.CONST_WIDTH {1} CONFIG.CONST_VAL {1}] $reset_locked
connect_bd_net [get_bd_pins reset_locked/dout] [get_bd_pins rst_ps7_0/dcm_locked]
connect_bd_net [get_bd_pins processing_system7_0/FCLK_CLK0] [get_bd_pins rst_ps7_0/slowest_sync_clk]
connect_bd_net [get_bd_pins processing_system7_0/FCLK_RESET0_N] [get_bd_pins rst_ps7_0/ext_reset_in]

# ------------------------------------------------------------------------------
# 3. INSTANTIATE AXI DIRECT MEMORY ACCESS (DMA)
# ------------------------------------------------------------------------------
puts "INFO: Instantiating AXI Direct Memory Access..."
set axi_dma_0 [create_bd_cell -type ip -vlnv xilinx.com:ip:axi_dma:7.1 axi_dma_0]

set_property -dict [list \
    CONFIG.c_include_sg {0} \
    CONFIG.c_sg_include_stscntrl_strm {0} \
    CONFIG.c_m_axi_mm2s_data_width {32} \
    CONFIG.c_m_axis_mm2s_tdata_width {32} \
    CONFIG.c_m_axi_s2mm_data_width {32} \
    CONFIG.c_s_axis_s2mm_tdata_width {32} \
] $axi_dma_0

# ------------------------------------------------------------------------------
# 4. CONNECT GP0 CONTROL INTERCONNECT (PS7 GP0 -> AXI DMA S_AXI_LITE)
# ------------------------------------------------------------------------------
puts "INFO: Instantiating GP0 Control Interconnect..."
set ps7_0_axi_periph [create_bd_cell -type ip -vlnv xilinx.com:ip:axi_interconnect:2.1 ps7_0_axi_periph]
set_property -dict [list CONFIG.NUM_MI {1}] $ps7_0_axi_periph

connect_bd_net [get_bd_pins processing_system7_0/FCLK_CLK0] \
               [get_bd_pins processing_system7_0/M_AXI_GP0_ACLK] \
               [get_bd_pins ps7_0_axi_periph/ACLK] \
               [get_bd_pins ps7_0_axi_periph/S00_ACLK] \
               [get_bd_pins ps7_0_axi_periph/M00_ACLK] \
               [get_bd_pins axi_dma_0/s_axi_lite_aclk]

connect_bd_net [get_bd_pins rst_ps7_0/peripheral_aresetn] \
               [get_bd_pins ps7_0_axi_periph/ARESETN] \
               [get_bd_pins ps7_0_axi_periph/S00_ARESETN] \
               [get_bd_pins ps7_0_axi_periph/M00_ARESETN] \
               [get_bd_pins axi_dma_0/axi_resetn]

connect_bd_intf_net [get_bd_intf_pins processing_system7_0/M_AXI_GP0] [get_bd_intf_pins ps7_0_axi_periph/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins ps7_0_axi_periph/M00_AXI] [get_bd_intf_pins axi_dma_0/S_AXI_LITE]

# ------------------------------------------------------------------------------
# 5. CONNECT SMARTCONNECT FOR HIGH-SPEED DMA (MM2S & S2MM -> PS7 S_AXI_HP0)
# ------------------------------------------------------------------------------
puts "INFO: Instantiating SmartConnect for High-Performance DMA Data Transfers..."
set axi_smc [create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:1.0 axi_smc]
set_property -dict [list CONFIG.NUM_SI {2}] $axi_smc

connect_bd_net [get_bd_pins processing_system7_0/FCLK_CLK0] \
               [get_bd_pins axi_smc/aclk] \
               [get_bd_pins axi_dma_0/m_axi_mm2s_aclk] \
               [get_bd_pins axi_dma_0/m_axi_s2mm_aclk] \
               [get_bd_pins processing_system7_0/S_AXI_HP0_ACLK]

connect_bd_net [get_bd_pins rst_ps7_0/peripheral_aresetn] [get_bd_pins axi_smc/aresetn]

connect_bd_intf_net [get_bd_intf_pins axi_dma_0/M_AXI_MM2S] [get_bd_intf_pins axi_smc/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins axi_dma_0/M_AXI_S2MM] [get_bd_intf_pins axi_smc/S01_AXI]
connect_bd_intf_net [get_bd_intf_pins axi_smc/M00_AXI] [get_bd_intf_pins processing_system7_0/S_AXI_HP0]

# ------------------------------------------------------------------------------
# 6. ADD FULL SSAN HLS ACCELERATOR & AXI-STREAM DATA CHANNELS
# ------------------------------------------------------------------------------
puts "INFO: Adding trained SSAN HLS accelerator..."
create_bd_cell -type ip -vlnv xilinx.com:hls:ssan_accelerator:1.0 ssan_core

set axis_sink [get_bd_intf_pins -of_objects [get_bd_cells ssan_core] -filter {MODE == Slave && VLNV =~ "*:axis:*"}]
set axis_source [get_bd_intf_pins -of_objects [get_bd_cells ssan_core] -filter {MODE == Master && VLNV =~ "*:axis:*"}]
if {[llength $axis_sink] != 1 || [llength $axis_source] != 1} {
    error "Expected one input and one output AXI stream on the SSAN HLS IP"
}
connect_bd_intf_net [get_bd_intf_pins axi_dma_0/M_AXIS_MM2S] $axis_sink
connect_bd_intf_net $axis_source [get_bd_intf_pins axi_dma_0/S_AXIS_S2MM]

# Connect Clock and Reset to SSAN Module
connect_bd_net [get_bd_pins processing_system7_0/FCLK_CLK0] [get_bd_pins ssan_core/ap_clk]
connect_bd_net [get_bd_pins rst_ps7_0/peripheral_aresetn] [get_bd_pins ssan_core/ap_rst_n]

# ------------------------------------------------------------------------------
# 7. ASSIGN ADDRESS SPACE & VALIDATE BLOCK DESIGN
# ------------------------------------------------------------------------------
puts "INFO: Assigning Memory Address Spaces & Validating Block Design..."
assign_bd_address

regenerate_bd_layout
validate_bd_design
save_bd_design

set bd_file [get_files ${design_name}.bd]
generate_target all $bd_file
set wrapper [make_wrapper -files $bd_file -top]
add_files -norecurse $wrapper
set_property top ${design_name}_wrapper [current_fileset]
update_compile_order -fileset sources_1
puts "Full SSAN block design generated; functional equivalence must be verified before publication."

