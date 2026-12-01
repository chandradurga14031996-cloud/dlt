// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.2 (win64) Build 2258646 Thu Jun 14 20:03:12 MDT 2018
// Date        : Fri Oct  9 12:27:22 2026
// Host        : DESKTOP-GJ9O7CJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               d:/phd/coursework/deeplear/dlpythonantigravity/ssan_pynqz2_proj/ssan_pynqz2_proj.srcs/sources_1/bd/ssan_pynqz2_bd/ip/ssan_pynqz2_bd_ssan_accelerator_top_0_0_2/ssan_pynqz2_bd_ssan_accelerator_top_0_0_stub.v
// Design      : ssan_pynqz2_bd_ssan_accelerator_top_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "ssan_accelerator_top,Vivado 2018.2" *)
module ssan_pynqz2_bd_ssan_accelerator_top_0_0(clk, rst_n, s_axis_tdata, s_axis_tvalid, 
  s_axis_tready, s_axis_tlast, m_axis_tdata, m_axis_tvalid, m_axis_tready, m_axis_tlast)
/* synthesis syn_black_box black_box_pad_pin="clk,rst_n,s_axis_tdata[31:0],s_axis_tvalid,s_axis_tready,s_axis_tlast,m_axis_tdata[31:0],m_axis_tvalid,m_axis_tready,m_axis_tlast" */;
  input clk;
  input rst_n;
  input [31:0]s_axis_tdata;
  input s_axis_tvalid;
  output s_axis_tready;
  input s_axis_tlast;
  output [31:0]m_axis_tdata;
  output m_axis_tvalid;
  input m_axis_tready;
  output m_axis_tlast;
endmodule
