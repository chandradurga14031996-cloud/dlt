// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.2 (win64) Build 2258646 Thu Jun 14 20:03:12 MDT 2018
// Date        : Fri Oct  9 12:27:22 2026
// Host        : DESKTOP-GJ9O7CJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/phd/coursework/deeplear/dlpythonantigravity/ssan_pynqz2_proj/ssan_pynqz2_proj.srcs/sources_1/bd/ssan_pynqz2_bd/ip/ssan_pynqz2_bd_ssan_accelerator_top_0_0_2/ssan_pynqz2_bd_ssan_accelerator_top_0_0_sim_netlist.v
// Design      : ssan_pynqz2_bd_ssan_accelerator_top_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "ssan_pynqz2_bd_ssan_accelerator_top_0_0,ssan_accelerator_top,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "ssan_accelerator_top,Vivado 2018.2" *) 
(* NotValidForBitStream *)
module ssan_pynqz2_bd_ssan_accelerator_top_0_0
   (clk,
    rst_n,
    s_axis_tdata,
    s_axis_tvalid,
    s_axis_tready,
    s_axis_tlast,
    m_axis_tdata,
    m_axis_tvalid,
    m_axis_tready,
    m_axis_tlast);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF m_axis:s_axis, FREQ_HZ 100000000, PHASE 0.000, CLK_DOMAIN ssan_pynqz2_bd_processing_system7_0_0_FCLK_CLK0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW" *) input rst_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TDATA" *) input [31:0]s_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TVALID" *) input s_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TREADY" *) output s_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TLAST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.000, CLK_DOMAIN ssan_pynqz2_bd_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef" *) input s_axis_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TDATA" *) output [31:0]m_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TVALID" *) output m_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TREADY" *) input m_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TLAST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME m_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.000, CLK_DOMAIN ssan_pynqz2_bd_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef" *) output m_axis_tlast;

  wire \<const0> ;
  wire clk;
  wire [7:0]\^m_axis_tdata ;
  wire m_axis_tlast;
  wire m_axis_tready;
  wire rst_n;
  wire [31:0]s_axis_tdata;
  wire s_axis_tlast;
  wire s_axis_tready;
  wire s_axis_tvalid;

  assign m_axis_tdata[31] = \<const0> ;
  assign m_axis_tdata[30] = \<const0> ;
  assign m_axis_tdata[29] = \<const0> ;
  assign m_axis_tdata[28] = \<const0> ;
  assign m_axis_tdata[27] = \<const0> ;
  assign m_axis_tdata[26] = \<const0> ;
  assign m_axis_tdata[25] = \<const0> ;
  assign m_axis_tdata[24] = \<const0> ;
  assign m_axis_tdata[23] = \<const0> ;
  assign m_axis_tdata[22] = \<const0> ;
  assign m_axis_tdata[21] = \<const0> ;
  assign m_axis_tdata[20] = \<const0> ;
  assign m_axis_tdata[19] = \<const0> ;
  assign m_axis_tdata[18] = \<const0> ;
  assign m_axis_tdata[17] = \<const0> ;
  assign m_axis_tdata[16] = \<const0> ;
  assign m_axis_tdata[15] = \<const0> ;
  assign m_axis_tdata[14] = \<const0> ;
  assign m_axis_tdata[13] = \<const0> ;
  assign m_axis_tdata[12] = \<const0> ;
  assign m_axis_tdata[11] = \<const0> ;
  assign m_axis_tdata[10] = \<const0> ;
  assign m_axis_tdata[9] = \<const0> ;
  assign m_axis_tdata[8] = \<const0> ;
  assign m_axis_tdata[7:4] = \^m_axis_tdata [7:4];
  assign m_axis_tdata[3] = \<const0> ;
  assign m_axis_tdata[2:0] = \^m_axis_tdata [2:0];
  assign m_axis_tvalid = m_axis_tlast;
  GND GND
       (.G(\<const0> ));
  ssan_pynqz2_bd_ssan_accelerator_top_0_0_ssan_accelerator_top inst
       (.clk(clk),
        .m_axis_tdata({\^m_axis_tdata [7:4],\^m_axis_tdata [2:0]}),
        .m_axis_tlast(m_axis_tlast),
        .m_axis_tready(m_axis_tready),
        .rst_n(rst_n),
        .s_axis_tdata(s_axis_tdata[7:0]),
        .s_axis_tlast(s_axis_tlast),
        .s_axis_tready(s_axis_tready),
        .s_axis_tvalid(s_axis_tvalid));
endmodule

(* ORIG_REF_NAME = "ssan_accelerator_top" *) 
module ssan_pynqz2_bd_ssan_accelerator_top_0_0_ssan_accelerator_top
   (m_axis_tdata,
    s_axis_tready,
    m_axis_tlast,
    clk,
    s_axis_tdata,
    s_axis_tlast,
    s_axis_tvalid,
    rst_n,
    m_axis_tready);
  output [6:0]m_axis_tdata;
  output s_axis_tready;
  output m_axis_tlast;
  input clk;
  input [7:0]s_axis_tdata;
  input s_axis_tlast;
  input s_axis_tvalid;
  input rst_n;
  input m_axis_tready;

  wire \FSM_sequential_state[0]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_2_n_0 ;
  wire \FSM_sequential_state[1]_i_3_n_0 ;
  wire \FSM_sequential_state[2]_i_1_n_0 ;
  wire \FSM_sequential_state[2]_i_2_n_0 ;
  wire \FSM_sequential_state[2]_i_3_n_0 ;
  wire \FSM_sequential_state[2]_i_4_n_0 ;
  wire \FSM_sequential_state[2]_i_5_n_0 ;
  wire \FSM_sequential_state[2]_i_6_n_0 ;
  wire \FSM_sequential_state[2]_i_7_n_0 ;
  wire clk;
  wire [3:0]current_t;
  wire \current_t[3]_i_1_n_0 ;
  wire \current_t[3]_i_3_n_0 ;
  wire \current_t_reg_n_0_[0] ;
  wire \current_t_reg_n_0_[1] ;
  wire \current_t_reg_n_0_[2] ;
  wire \current_t_reg_n_0_[3] ;
  wire early_exit_triggered_i_1_n_0;
  wire early_exit_triggered_i_2_n_0;
  wire early_exit_triggered_i_3_n_0;
  wire early_exit_triggered_i_4_n_0;
  wire early_exit_triggered_reg_n_0;
  wire \final_class_id1_inferred__1/i__carry_n_0 ;
  wire \final_class_id1_inferred__1/i__carry_n_1 ;
  wire \final_class_id1_inferred__1/i__carry_n_2 ;
  wire \final_class_id1_inferred__1/i__carry_n_3 ;
  wire \final_class_id[0]_i_1_n_0 ;
  wire \final_class_id[0]_i_2_n_0 ;
  wire \final_class_id[1]_i_1_n_0 ;
  wire \final_class_id[1]_i_2_n_0 ;
  wire \final_class_id[1]_i_3_n_0 ;
  wire \final_class_id[1]_i_4_n_0 ;
  wire \final_class_id[1]_i_5_n_0 ;
  wire \final_class_id[1]_i_6_n_0 ;
  wire \final_class_id_reg_n_0_[0] ;
  wire \final_class_id_reg_n_0_[1] ;
  wire i__carry_i_1_n_0;
  wire i__carry_i_2_n_0;
  wire i__carry_i_3_n_0;
  wire i__carry_i_4_n_0;
  wire i__carry_i_5_n_0;
  wire i__carry_i_6_n_0;
  wire i__carry_i_7_n_0;
  wire i__carry_i_8_n_0;
  wire [7:0]in_count;
  wire \in_count[5]_i_2_n_0 ;
  wire \in_count[5]_i_3_n_0 ;
  wire \in_count[5]_i_4_n_0 ;
  wire \in_count[7]_i_1_n_0 ;
  wire \in_count[7]_i_3_n_0 ;
  wire \in_count[7]_i_4_n_0 ;
  wire \in_count_reg_n_0_[0] ;
  wire \in_count_reg_n_0_[1] ;
  wire \in_count_reg_n_0_[2] ;
  wire \in_count_reg_n_0_[3] ;
  wire \in_count_reg_n_0_[4] ;
  wire \in_count_reg_n_0_[5] ;
  wire \in_count_reg_n_0_[6] ;
  wire \in_count_reg_n_0_[7] ;
  wire [6:0]m_axis_tdata;
  wire \m_axis_tdata[7]_i_1_n_0 ;
  wire \m_axis_tdata[7]_i_2_n_0 ;
  wire m_axis_tlast;
  wire m_axis_tready;
  wire m_axis_tvalid_i_1_n_0;
  wire \rr_features[2][7]_i_1_n_0 ;
  wire \rr_features[2][7]_i_2_n_0 ;
  wire [7:0]\rr_features_reg[2] ;
  wire rst_n;
  wire [7:0]s1_spk_accum_0;
  wire \s1_spk_accum_0[7]_i_1_n_0 ;
  wire \s1_spk_accum_0[7]_i_3_n_0 ;
  wire \s1_spk_accum_0[7]_i_4_n_0 ;
  wire \s1_spk_accum_0_reg_n_0_[0] ;
  wire \s1_spk_accum_0_reg_n_0_[1] ;
  wire \s1_spk_accum_0_reg_n_0_[2] ;
  wire \s1_spk_accum_0_reg_n_0_[3] ;
  wire \s1_spk_accum_0_reg_n_0_[4] ;
  wire \s1_spk_accum_0_reg_n_0_[5] ;
  wire \s1_spk_accum_0_reg_n_0_[6] ;
  wire \s1_spk_accum_0_reg_n_0_[7] ;
  wire [7:0]s1_spk_accum_1;
  wire \s1_spk_accum_1[7]_i_1_n_0 ;
  wire \s1_spk_accum_1[7]_i_3_n_0 ;
  wire \s1_spk_accum_1[7]_i_4_n_0 ;
  wire \s1_spk_accum_1[7]_i_5_n_0 ;
  wire \s1_spk_accum_1[7]_i_6_n_0 ;
  wire \s1_spk_accum_1_reg_n_0_[0] ;
  wire \s1_spk_accum_1_reg_n_0_[1] ;
  wire \s1_spk_accum_1_reg_n_0_[2] ;
  wire \s1_spk_accum_1_reg_n_0_[3] ;
  wire \s1_spk_accum_1_reg_n_0_[4] ;
  wire \s1_spk_accum_1_reg_n_0_[5] ;
  wire \s1_spk_accum_1_reg_n_0_[6] ;
  wire \s1_spk_accum_1_reg_n_0_[7] ;
  wire [7:0]s_axis_tdata;
  wire s_axis_tlast;
  wire s_axis_tready;
  wire s_axis_tvalid;
  wire \stage1_pred[0]_i_1_n_0 ;
  wire \stage1_pred_reg_n_0_[0] ;
  (* RTL_KEEP = "yes" *) wire [2:0]state__0;
  wire [3:0]\NLW_final_class_id1_inferred__1/i__carry_O_UNCONNECTED ;

  LUT6 #(
    .INIT(64'h1111111F11111110)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(state__0[0]),
        .I1(state__0[2]),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\FSM_sequential_state[2]_i_4_n_0 ),
        .I4(\FSM_sequential_state[2]_i_5_n_0 ),
        .I5(state__0[0]),
        .O(\FSM_sequential_state[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2222222E22222220)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(\FSM_sequential_state[1]_i_2_n_0 ),
        .I1(state__0[2]),
        .I2(\FSM_sequential_state[1]_i_3_n_0 ),
        .I3(\FSM_sequential_state[2]_i_4_n_0 ),
        .I4(\FSM_sequential_state[2]_i_5_n_0 ),
        .I5(state__0[1]),
        .O(\FSM_sequential_state[1]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \FSM_sequential_state[1]_i_2 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .O(\FSM_sequential_state[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0C080C080C080808)) 
    \FSM_sequential_state[1]_i_3 
       (.I0(early_exit_triggered_reg_n_0),
        .I1(state__0[1]),
        .I2(state__0[2]),
        .I3(\current_t_reg_n_0_[3] ),
        .I4(\current_t_reg_n_0_[1] ),
        .I5(\current_t_reg_n_0_[2] ),
        .O(\FSM_sequential_state[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8888888F88888880)) 
    \FSM_sequential_state[2]_i_1 
       (.I0(\FSM_sequential_state[2]_i_2_n_0 ),
        .I1(state__0[1]),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\FSM_sequential_state[2]_i_4_n_0 ),
        .I4(\FSM_sequential_state[2]_i_5_n_0 ),
        .I5(state__0[2]),
        .O(\FSM_sequential_state[2]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \FSM_sequential_state[2]_i_2 
       (.I0(state__0[0]),
        .I1(state__0[2]),
        .O(\FSM_sequential_state[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0F0D000F)) 
    \FSM_sequential_state[2]_i_3 
       (.I0(\FSM_sequential_state[2]_i_6_n_0 ),
        .I1(early_exit_triggered_reg_n_0),
        .I2(state__0[2]),
        .I3(state__0[0]),
        .I4(state__0[1]),
        .O(\FSM_sequential_state[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0808080800000008)) 
    \FSM_sequential_state[2]_i_4 
       (.I0(\FSM_sequential_state[2]_i_2_n_0 ),
        .I1(s_axis_tvalid),
        .I2(state__0[1]),
        .I3(\FSM_sequential_state[2]_i_7_n_0 ),
        .I4(\in_count[7]_i_4_n_0 ),
        .I5(s_axis_tlast),
        .O(\FSM_sequential_state[2]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h04)) 
    \FSM_sequential_state[2]_i_5 
       (.I0(state__0[0]),
        .I1(m_axis_tready),
        .I2(state__0[1]),
        .O(\FSM_sequential_state[2]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h1F)) 
    \FSM_sequential_state[2]_i_6 
       (.I0(\current_t_reg_n_0_[2] ),
        .I1(\current_t_reg_n_0_[1] ),
        .I2(\current_t_reg_n_0_[3] ),
        .O(\FSM_sequential_state[2]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hFFEF)) 
    \FSM_sequential_state[2]_i_7 
       (.I0(\in_count_reg_n_0_[2] ),
        .I1(\in_count_reg_n_0_[1] ),
        .I2(\in_count_reg_n_0_[7] ),
        .I3(\in_count_reg_n_0_[6] ),
        .O(\FSM_sequential_state[2]_i_7_n_0 ));
  (* FSM_ENCODED_STATES = "STATE_IDLE:000,STATE_READ_INPUT:001,STATE_PROCESS_T:010,STATE_EVALUATE:011,STATE_WRITE_OUT:100," *) 
  (* KEEP = "yes" *) 
  FDCE \FSM_sequential_state_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(\FSM_sequential_state[0]_i_1_n_0 ),
        .Q(state__0[0]));
  (* FSM_ENCODED_STATES = "STATE_IDLE:000,STATE_READ_INPUT:001,STATE_PROCESS_T:010,STATE_EVALUATE:011,STATE_WRITE_OUT:100," *) 
  (* KEEP = "yes" *) 
  FDCE \FSM_sequential_state_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(\FSM_sequential_state[1]_i_1_n_0 ),
        .Q(state__0[1]));
  (* FSM_ENCODED_STATES = "STATE_IDLE:000,STATE_READ_INPUT:001,STATE_PROCESS_T:010,STATE_EVALUATE:011,STATE_WRITE_OUT:100," *) 
  (* KEEP = "yes" *) 
  FDCE \FSM_sequential_state_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(\FSM_sequential_state[2]_i_1_n_0 ),
        .Q(state__0[2]));
  LUT3 #(
    .INIT(8'h04)) 
    \current_t[0]_i_1 
       (.I0(state__0[2]),
        .I1(state__0[1]),
        .I2(\current_t_reg_n_0_[0] ),
        .O(current_t[0]));
  LUT4 #(
    .INIT(16'h0440)) 
    \current_t[1]_i_1 
       (.I0(state__0[2]),
        .I1(state__0[1]),
        .I2(\current_t_reg_n_0_[1] ),
        .I3(\current_t_reg_n_0_[0] ),
        .O(current_t[1]));
  LUT5 #(
    .INIT(32'h04404040)) 
    \current_t[2]_i_1 
       (.I0(state__0[2]),
        .I1(state__0[1]),
        .I2(\current_t_reg_n_0_[2] ),
        .I3(\current_t_reg_n_0_[0] ),
        .I4(\current_t_reg_n_0_[1] ),
        .O(current_t[2]));
  LUT4 #(
    .INIT(16'hFF01)) 
    \current_t[3]_i_1 
       (.I0(state__0[1]),
        .I1(state__0[0]),
        .I2(state__0[2]),
        .I3(\current_t[3]_i_3_n_0 ),
        .O(\current_t[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0440404040404040)) 
    \current_t[3]_i_2 
       (.I0(state__0[2]),
        .I1(state__0[1]),
        .I2(\current_t_reg_n_0_[3] ),
        .I3(\current_t_reg_n_0_[1] ),
        .I4(\current_t_reg_n_0_[0] ),
        .I5(\current_t_reg_n_0_[2] ),
        .O(current_t[3]));
  LUT6 #(
    .INIT(64'h0001000100010101)) 
    \current_t[3]_i_3 
       (.I0(early_exit_triggered_reg_n_0),
        .I1(state__0[0]),
        .I2(state__0[2]),
        .I3(\current_t_reg_n_0_[3] ),
        .I4(\current_t_reg_n_0_[1] ),
        .I5(\current_t_reg_n_0_[2] ),
        .O(\current_t[3]_i_3_n_0 ));
  FDCE \current_t_reg[0] 
       (.C(clk),
        .CE(\current_t[3]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(current_t[0]),
        .Q(\current_t_reg_n_0_[0] ));
  FDCE \current_t_reg[1] 
       (.C(clk),
        .CE(\current_t[3]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(current_t[1]),
        .Q(\current_t_reg_n_0_[1] ));
  FDCE \current_t_reg[2] 
       (.C(clk),
        .CE(\current_t[3]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(current_t[2]),
        .Q(\current_t_reg_n_0_[2] ));
  FDCE \current_t_reg[3] 
       (.C(clk),
        .CE(\current_t[3]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(current_t[3]),
        .Q(\current_t_reg_n_0_[3] ));
  LUT6 #(
    .INIT(64'h0088FFBF00880080)) 
    early_exit_triggered_i_1
       (.I0(\s1_spk_accum_1[7]_i_5_n_0 ),
        .I1(\s1_spk_accum_0[7]_i_3_n_0 ),
        .I2(early_exit_triggered_i_2_n_0),
        .I3(early_exit_triggered_i_3_n_0),
        .I4(\s1_spk_accum_1[7]_i_4_n_0 ),
        .I5(early_exit_triggered_reg_n_0),
        .O(early_exit_triggered_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000000800000000)) 
    early_exit_triggered_i_2
       (.I0(\current_t_reg_n_0_[0] ),
        .I1(\current_t_reg_n_0_[1] ),
        .I2(\current_t_reg_n_0_[2] ),
        .I3(\current_t_reg_n_0_[3] ),
        .I4(early_exit_triggered_reg_n_0),
        .I5(early_exit_triggered_i_4_n_0),
        .O(early_exit_triggered_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    early_exit_triggered_i_3
       (.I0(\rr_features_reg[2] [6]),
        .I1(\rr_features_reg[2] [5]),
        .I2(\rr_features_reg[2] [7]),
        .O(early_exit_triggered_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    early_exit_triggered_i_4
       (.I0(state__0[0]),
        .I1(state__0[2]),
        .O(early_exit_triggered_i_4_n_0));
  FDCE early_exit_triggered_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(early_exit_triggered_i_1_n_0),
        .Q(early_exit_triggered_reg_n_0));
  CARRY4 \final_class_id1_inferred__1/i__carry 
       (.CI(1'b0),
        .CO({\final_class_id1_inferred__1/i__carry_n_0 ,\final_class_id1_inferred__1/i__carry_n_1 ,\final_class_id1_inferred__1/i__carry_n_2 ,\final_class_id1_inferred__1/i__carry_n_3 }),
        .CYINIT(1'b1),
        .DI({i__carry_i_1_n_0,i__carry_i_2_n_0,i__carry_i_3_n_0,i__carry_i_4_n_0}),
        .O(\NLW_final_class_id1_inferred__1/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_5_n_0,i__carry_i_6_n_0,i__carry_i_7_n_0,i__carry_i_8_n_0}));
  LUT6 #(
    .INIT(64'h0C08FFFF0C080000)) 
    \final_class_id[0]_i_1 
       (.I0(\final_class_id[0]_i_2_n_0 ),
        .I1(\FSM_sequential_state[2]_i_2_n_0 ),
        .I2(\final_class_id1_inferred__1/i__carry_n_0 ),
        .I3(\final_class_id[1]_i_3_n_0 ),
        .I4(\final_class_id[1]_i_4_n_0 ),
        .I5(\final_class_id_reg_n_0_[0] ),
        .O(\final_class_id[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0001000100010101)) 
    \final_class_id[0]_i_2 
       (.I0(\rr_features_reg[2] [3]),
        .I1(\rr_features_reg[2] [5]),
        .I2(\rr_features_reg[2] [6]),
        .I3(\rr_features_reg[2] [2]),
        .I4(\rr_features_reg[2] [0]),
        .I5(\rr_features_reg[2] [1]),
        .O(\final_class_id[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00B0FFFF00B00000)) 
    \final_class_id[1]_i_1 
       (.I0(\final_class_id[1]_i_2_n_0 ),
        .I1(\final_class_id[1]_i_3_n_0 ),
        .I2(\FSM_sequential_state[2]_i_2_n_0 ),
        .I3(\final_class_id1_inferred__1/i__carry_n_0 ),
        .I4(\final_class_id[1]_i_4_n_0 ),
        .I5(\final_class_id_reg_n_0_[1] ),
        .O(\final_class_id[1]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h40)) 
    \final_class_id[1]_i_2 
       (.I0(\rr_features_reg[2] [7]),
        .I1(\rr_features_reg[2] [3]),
        .I2(\rr_features_reg[2] [2]),
        .O(\final_class_id[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hAAAB)) 
    \final_class_id[1]_i_3 
       (.I0(\rr_features_reg[2] [7]),
        .I1(\rr_features_reg[2] [4]),
        .I2(\rr_features_reg[2] [5]),
        .I3(\rr_features_reg[2] [6]),
        .O(\final_class_id[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hABAAAAAAAAAAAAAA)) 
    \final_class_id[1]_i_4 
       (.I0(\final_class_id[1]_i_5_n_0 ),
        .I1(early_exit_triggered_reg_n_0),
        .I2(early_exit_triggered_i_3_n_0),
        .I3(\final_class_id[1]_i_6_n_0 ),
        .I4(\s1_spk_accum_1[7]_i_5_n_0 ),
        .I5(\s1_spk_accum_0[7]_i_3_n_0 ),
        .O(\final_class_id[1]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h0043)) 
    \final_class_id[1]_i_5 
       (.I0(early_exit_triggered_reg_n_0),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(state__0[2]),
        .O(\final_class_id[1]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h1000)) 
    \final_class_id[1]_i_6 
       (.I0(\current_t_reg_n_0_[3] ),
        .I1(\current_t_reg_n_0_[2] ),
        .I2(\current_t_reg_n_0_[1] ),
        .I3(\current_t_reg_n_0_[0] ),
        .O(\final_class_id[1]_i_6_n_0 ));
  FDCE \final_class_id_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(\final_class_id[0]_i_1_n_0 ),
        .Q(\final_class_id_reg_n_0_[0] ));
  FDCE \final_class_id_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(\final_class_id[1]_i_1_n_0 ),
        .Q(\final_class_id_reg_n_0_[1] ));
  LUT4 #(
    .INIT(16'h22B2)) 
    i__carry_i_1
       (.I0(\s1_spk_accum_0_reg_n_0_[7] ),
        .I1(\s1_spk_accum_1_reg_n_0_[7] ),
        .I2(\s1_spk_accum_0_reg_n_0_[6] ),
        .I3(\s1_spk_accum_1_reg_n_0_[6] ),
        .O(i__carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    i__carry_i_2
       (.I0(\s1_spk_accum_0_reg_n_0_[5] ),
        .I1(\s1_spk_accum_1_reg_n_0_[5] ),
        .I2(\s1_spk_accum_0_reg_n_0_[4] ),
        .I3(\s1_spk_accum_1_reg_n_0_[4] ),
        .O(i__carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h20BA)) 
    i__carry_i_3
       (.I0(\s1_spk_accum_0_reg_n_0_[3] ),
        .I1(\s1_spk_accum_1_reg_n_0_[2] ),
        .I2(\s1_spk_accum_0_reg_n_0_[2] ),
        .I3(\s1_spk_accum_1_reg_n_0_[3] ),
        .O(i__carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h20BA)) 
    i__carry_i_4
       (.I0(\s1_spk_accum_0_reg_n_0_[1] ),
        .I1(\s1_spk_accum_1_reg_n_0_[0] ),
        .I2(\s1_spk_accum_0_reg_n_0_[0] ),
        .I3(\s1_spk_accum_1_reg_n_0_[1] ),
        .O(i__carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry_i_5
       (.I0(\s1_spk_accum_1_reg_n_0_[7] ),
        .I1(\s1_spk_accum_0_reg_n_0_[7] ),
        .I2(\s1_spk_accum_1_reg_n_0_[6] ),
        .I3(\s1_spk_accum_0_reg_n_0_[6] ),
        .O(i__carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry_i_6
       (.I0(\s1_spk_accum_1_reg_n_0_[5] ),
        .I1(\s1_spk_accum_0_reg_n_0_[5] ),
        .I2(\s1_spk_accum_1_reg_n_0_[4] ),
        .I3(\s1_spk_accum_0_reg_n_0_[4] ),
        .O(i__carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry_i_7
       (.I0(\s1_spk_accum_1_reg_n_0_[3] ),
        .I1(\s1_spk_accum_0_reg_n_0_[3] ),
        .I2(\s1_spk_accum_1_reg_n_0_[2] ),
        .I3(\s1_spk_accum_0_reg_n_0_[2] ),
        .O(i__carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry_i_8
       (.I0(\s1_spk_accum_1_reg_n_0_[1] ),
        .I1(\s1_spk_accum_0_reg_n_0_[1] ),
        .I2(\s1_spk_accum_1_reg_n_0_[0] ),
        .I3(\s1_spk_accum_0_reg_n_0_[0] ),
        .O(i__carry_i_8_n_0));
  LUT3 #(
    .INIT(8'h04)) 
    \in_count[0]_i_1 
       (.I0(s_axis_tlast),
        .I1(state__0[0]),
        .I2(\in_count_reg_n_0_[0] ),
        .O(in_count[0]));
  LUT5 #(
    .INIT(32'h00202000)) 
    \in_count[1]_i_1 
       (.I0(state__0[0]),
        .I1(s_axis_tlast),
        .I2(\in_count[5]_i_2_n_0 ),
        .I3(\in_count_reg_n_0_[1] ),
        .I4(\in_count_reg_n_0_[0] ),
        .O(in_count[1]));
  LUT6 #(
    .INIT(64'h0020200020002000)) 
    \in_count[2]_i_1 
       (.I0(\FSM_sequential_state[2]_i_2_n_0 ),
        .I1(s_axis_tlast),
        .I2(\in_count[5]_i_2_n_0 ),
        .I3(\in_count_reg_n_0_[2] ),
        .I4(\in_count_reg_n_0_[0] ),
        .I5(\in_count_reg_n_0_[1] ),
        .O(in_count[2]));
  LUT6 #(
    .INIT(64'h0020200020002000)) 
    \in_count[3]_i_1 
       (.I0(\FSM_sequential_state[2]_i_2_n_0 ),
        .I1(s_axis_tlast),
        .I2(\in_count[5]_i_2_n_0 ),
        .I3(\in_count_reg_n_0_[3] ),
        .I4(\in_count[5]_i_3_n_0 ),
        .I5(\in_count_reg_n_0_[0] ),
        .O(in_count[3]));
  LUT6 #(
    .INIT(64'h2000200000202000)) 
    \in_count[4]_i_1 
       (.I0(\FSM_sequential_state[2]_i_2_n_0 ),
        .I1(s_axis_tlast),
        .I2(\in_count[5]_i_2_n_0 ),
        .I3(\in_count_reg_n_0_[4] ),
        .I4(\in_count[5]_i_3_n_0 ),
        .I5(\in_count[5]_i_4_n_0 ),
        .O(in_count[4]));
  LUT6 #(
    .INIT(64'h8080808008808080)) 
    \in_count[5]_i_1 
       (.I0(\in_count[7]_i_3_n_0 ),
        .I1(\in_count[5]_i_2_n_0 ),
        .I2(\in_count_reg_n_0_[5] ),
        .I3(\in_count_reg_n_0_[4] ),
        .I4(\in_count[5]_i_3_n_0 ),
        .I5(\in_count[5]_i_4_n_0 ),
        .O(in_count[5]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFB)) 
    \in_count[5]_i_2 
       (.I0(\in_count_reg_n_0_[6] ),
        .I1(\in_count_reg_n_0_[7] ),
        .I2(\in_count_reg_n_0_[1] ),
        .I3(\in_count_reg_n_0_[2] ),
        .I4(\in_count[7]_i_4_n_0 ),
        .O(\in_count[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \in_count[5]_i_3 
       (.I0(\in_count_reg_n_0_[1] ),
        .I1(\in_count_reg_n_0_[2] ),
        .O(\in_count[5]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \in_count[5]_i_4 
       (.I0(\in_count_reg_n_0_[0] ),
        .I1(\in_count_reg_n_0_[3] ),
        .O(\in_count[5]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h88882888)) 
    \in_count[6]_i_1 
       (.I0(\in_count[7]_i_3_n_0 ),
        .I1(\in_count_reg_n_0_[6] ),
        .I2(\in_count_reg_n_0_[2] ),
        .I3(\in_count_reg_n_0_[1] ),
        .I4(\in_count[7]_i_4_n_0 ),
        .O(in_count[6]));
  LUT4 #(
    .INIT(16'h0023)) 
    \in_count[7]_i_1 
       (.I0(s_axis_tvalid),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(state__0[2]),
        .O(\in_count[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8888888828888880)) 
    \in_count[7]_i_2 
       (.I0(\in_count[7]_i_3_n_0 ),
        .I1(\in_count_reg_n_0_[7] ),
        .I2(\in_count_reg_n_0_[6] ),
        .I3(\in_count_reg_n_0_[1] ),
        .I4(\in_count_reg_n_0_[2] ),
        .I5(\in_count[7]_i_4_n_0 ),
        .O(in_count[7]));
  LUT3 #(
    .INIT(8'h04)) 
    \in_count[7]_i_3 
       (.I0(state__0[2]),
        .I1(state__0[0]),
        .I2(s_axis_tlast),
        .O(\in_count[7]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \in_count[7]_i_4 
       (.I0(\in_count_reg_n_0_[5] ),
        .I1(\in_count_reg_n_0_[4] ),
        .I2(\in_count_reg_n_0_[3] ),
        .I3(\in_count_reg_n_0_[0] ),
        .O(\in_count[7]_i_4_n_0 ));
  FDCE \in_count_reg[0] 
       (.C(clk),
        .CE(\in_count[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(in_count[0]),
        .Q(\in_count_reg_n_0_[0] ));
  FDCE \in_count_reg[1] 
       (.C(clk),
        .CE(\in_count[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(in_count[1]),
        .Q(\in_count_reg_n_0_[1] ));
  FDCE \in_count_reg[2] 
       (.C(clk),
        .CE(\in_count[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(in_count[2]),
        .Q(\in_count_reg_n_0_[2] ));
  FDCE \in_count_reg[3] 
       (.C(clk),
        .CE(\in_count[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(in_count[3]),
        .Q(\in_count_reg_n_0_[3] ));
  FDCE \in_count_reg[4] 
       (.C(clk),
        .CE(\in_count[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(in_count[4]),
        .Q(\in_count_reg_n_0_[4] ));
  FDCE \in_count_reg[5] 
       (.C(clk),
        .CE(\in_count[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(in_count[5]),
        .Q(\in_count_reg_n_0_[5] ));
  FDCE \in_count_reg[6] 
       (.C(clk),
        .CE(\in_count[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(in_count[6]),
        .Q(\in_count_reg_n_0_[6] ));
  FDCE \in_count_reg[7] 
       (.C(clk),
        .CE(\in_count[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(in_count[7]),
        .Q(\in_count_reg_n_0_[7] ));
  LUT3 #(
    .INIT(8'h04)) 
    \m_axis_tdata[7]_i_1 
       (.I0(state__0[1]),
        .I1(state__0[2]),
        .I2(state__0[0]),
        .O(\m_axis_tdata[7]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \m_axis_tdata[7]_i_2 
       (.I0(rst_n),
        .O(\m_axis_tdata[7]_i_2_n_0 ));
  FDCE \m_axis_tdata_reg[0] 
       (.C(clk),
        .CE(\m_axis_tdata[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(\final_class_id_reg_n_0_[0] ),
        .Q(m_axis_tdata[0]));
  FDCE \m_axis_tdata_reg[1] 
       (.C(clk),
        .CE(\m_axis_tdata[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(\final_class_id_reg_n_0_[1] ),
        .Q(m_axis_tdata[1]));
  FDCE \m_axis_tdata_reg[2] 
       (.C(clk),
        .CE(\m_axis_tdata[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(\stage1_pred_reg_n_0_[0] ),
        .Q(m_axis_tdata[2]));
  FDCE \m_axis_tdata_reg[4] 
       (.C(clk),
        .CE(\m_axis_tdata[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(\current_t_reg_n_0_[0] ),
        .Q(m_axis_tdata[3]));
  FDCE \m_axis_tdata_reg[5] 
       (.C(clk),
        .CE(\m_axis_tdata[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(\current_t_reg_n_0_[1] ),
        .Q(m_axis_tdata[4]));
  FDCE \m_axis_tdata_reg[6] 
       (.C(clk),
        .CE(\m_axis_tdata[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(\current_t_reg_n_0_[2] ),
        .Q(m_axis_tdata[5]));
  FDCE \m_axis_tdata_reg[7] 
       (.C(clk),
        .CE(\m_axis_tdata[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(\current_t_reg_n_0_[3] ),
        .Q(m_axis_tdata[6]));
  LUT4 #(
    .INIT(16'hFE02)) 
    m_axis_tvalid_i_1
       (.I0(state__0[2]),
        .I1(state__0[0]),
        .I2(state__0[1]),
        .I3(m_axis_tlast),
        .O(m_axis_tvalid_i_1_n_0));
  FDCE m_axis_tvalid_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(m_axis_tvalid_i_1_n_0),
        .Q(m_axis_tlast));
  LUT6 #(
    .INIT(64'h0800000000000000)) 
    \rr_features[2][7]_i_1 
       (.I0(\in_count[5]_i_3_n_0 ),
        .I1(\in_count_reg_n_0_[7] ),
        .I2(\in_count_reg_n_0_[6] ),
        .I3(\in_count_reg_n_0_[5] ),
        .I4(\in_count_reg_n_0_[4] ),
        .I5(\rr_features[2][7]_i_2_n_0 ),
        .O(\rr_features[2][7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000080)) 
    \rr_features[2][7]_i_2 
       (.I0(rst_n),
        .I1(s_axis_tvalid),
        .I2(\FSM_sequential_state[2]_i_2_n_0 ),
        .I3(\in_count_reg_n_0_[0] ),
        .I4(\in_count_reg_n_0_[3] ),
        .I5(state__0[1]),
        .O(\rr_features[2][7]_i_2_n_0 ));
  FDRE \rr_features_reg[2][0] 
       (.C(clk),
        .CE(\rr_features[2][7]_i_1_n_0 ),
        .D(s_axis_tdata[0]),
        .Q(\rr_features_reg[2] [0]),
        .R(1'b0));
  FDRE \rr_features_reg[2][1] 
       (.C(clk),
        .CE(\rr_features[2][7]_i_1_n_0 ),
        .D(s_axis_tdata[1]),
        .Q(\rr_features_reg[2] [1]),
        .R(1'b0));
  FDRE \rr_features_reg[2][2] 
       (.C(clk),
        .CE(\rr_features[2][7]_i_1_n_0 ),
        .D(s_axis_tdata[2]),
        .Q(\rr_features_reg[2] [2]),
        .R(1'b0));
  FDRE \rr_features_reg[2][3] 
       (.C(clk),
        .CE(\rr_features[2][7]_i_1_n_0 ),
        .D(s_axis_tdata[3]),
        .Q(\rr_features_reg[2] [3]),
        .R(1'b0));
  FDRE \rr_features_reg[2][4] 
       (.C(clk),
        .CE(\rr_features[2][7]_i_1_n_0 ),
        .D(s_axis_tdata[4]),
        .Q(\rr_features_reg[2] [4]),
        .R(1'b0));
  FDRE \rr_features_reg[2][5] 
       (.C(clk),
        .CE(\rr_features[2][7]_i_1_n_0 ),
        .D(s_axis_tdata[5]),
        .Q(\rr_features_reg[2] [5]),
        .R(1'b0));
  FDRE \rr_features_reg[2][6] 
       (.C(clk),
        .CE(\rr_features[2][7]_i_1_n_0 ),
        .D(s_axis_tdata[6]),
        .Q(\rr_features_reg[2] [6]),
        .R(1'b0));
  FDRE \rr_features_reg[2][7] 
       (.C(clk),
        .CE(\rr_features[2][7]_i_1_n_0 ),
        .D(s_axis_tdata[7]),
        .Q(\rr_features_reg[2] [7]),
        .R(1'b0));
  LUT3 #(
    .INIT(8'h04)) 
    \s1_spk_accum_0[0]_i_1 
       (.I0(state__0[2]),
        .I1(state__0[1]),
        .I2(\s1_spk_accum_0_reg_n_0_[0] ),
        .O(s1_spk_accum_0[0]));
  LUT4 #(
    .INIT(16'h0440)) 
    \s1_spk_accum_0[1]_i_1 
       (.I0(state__0[2]),
        .I1(state__0[1]),
        .I2(\s1_spk_accum_0_reg_n_0_[1] ),
        .I3(\s1_spk_accum_0_reg_n_0_[0] ),
        .O(s1_spk_accum_0[1]));
  LUT5 #(
    .INIT(32'h04404040)) 
    \s1_spk_accum_0[2]_i_1 
       (.I0(state__0[2]),
        .I1(state__0[1]),
        .I2(\s1_spk_accum_0_reg_n_0_[2] ),
        .I3(\s1_spk_accum_0_reg_n_0_[0] ),
        .I4(\s1_spk_accum_0_reg_n_0_[1] ),
        .O(s1_spk_accum_0[2]));
  LUT6 #(
    .INIT(64'h0440404040404040)) 
    \s1_spk_accum_0[3]_i_1 
       (.I0(state__0[2]),
        .I1(state__0[1]),
        .I2(\s1_spk_accum_0_reg_n_0_[3] ),
        .I3(\s1_spk_accum_0_reg_n_0_[1] ),
        .I4(\s1_spk_accum_0_reg_n_0_[0] ),
        .I5(\s1_spk_accum_0_reg_n_0_[2] ),
        .O(s1_spk_accum_0[3]));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \s1_spk_accum_0[4]_i_1 
       (.I0(\s1_spk_accum_1[7]_i_5_n_0 ),
        .I1(\s1_spk_accum_0_reg_n_0_[4] ),
        .I2(\s1_spk_accum_0_reg_n_0_[3] ),
        .I3(\s1_spk_accum_0_reg_n_0_[2] ),
        .I4(\s1_spk_accum_0_reg_n_0_[1] ),
        .I5(\s1_spk_accum_0_reg_n_0_[0] ),
        .O(s1_spk_accum_0[4]));
  LUT5 #(
    .INIT(32'h04404040)) 
    \s1_spk_accum_0[5]_i_1 
       (.I0(state__0[2]),
        .I1(state__0[1]),
        .I2(\s1_spk_accum_0_reg_n_0_[5] ),
        .I3(\s1_spk_accum_0[7]_i_4_n_0 ),
        .I4(\s1_spk_accum_0_reg_n_0_[4] ),
        .O(s1_spk_accum_0[5]));
  LUT6 #(
    .INIT(64'h0440404040404040)) 
    \s1_spk_accum_0[6]_i_1 
       (.I0(state__0[2]),
        .I1(state__0[1]),
        .I2(\s1_spk_accum_0_reg_n_0_[6] ),
        .I3(\s1_spk_accum_0_reg_n_0_[5] ),
        .I4(\s1_spk_accum_0_reg_n_0_[4] ),
        .I5(\s1_spk_accum_0[7]_i_4_n_0 ),
        .O(s1_spk_accum_0[6]));
  LUT6 #(
    .INIT(64'hFFFFFFFF00000008)) 
    \s1_spk_accum_0[7]_i_1 
       (.I0(\s1_spk_accum_0[7]_i_3_n_0 ),
        .I1(\current_t[3]_i_3_n_0 ),
        .I2(\rr_features_reg[2] [7]),
        .I3(\rr_features_reg[2] [5]),
        .I4(\rr_features_reg[2] [6]),
        .I5(\s1_spk_accum_1[7]_i_4_n_0 ),
        .O(\s1_spk_accum_0[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \s1_spk_accum_0[7]_i_2 
       (.I0(\s1_spk_accum_1[7]_i_5_n_0 ),
        .I1(\s1_spk_accum_0_reg_n_0_[7] ),
        .I2(\s1_spk_accum_0_reg_n_0_[4] ),
        .I3(\s1_spk_accum_0_reg_n_0_[5] ),
        .I4(\s1_spk_accum_0_reg_n_0_[6] ),
        .I5(\s1_spk_accum_0[7]_i_4_n_0 ),
        .O(s1_spk_accum_0[7]));
  LUT5 #(
    .INIT(32'h00C01300)) 
    \s1_spk_accum_0[7]_i_3 
       (.I0(\rr_features_reg[2] [0]),
        .I1(\rr_features_reg[2] [2]),
        .I2(\rr_features_reg[2] [1]),
        .I3(\rr_features_reg[2] [4]),
        .I4(\rr_features_reg[2] [3]),
        .O(\s1_spk_accum_0[7]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \s1_spk_accum_0[7]_i_4 
       (.I0(\s1_spk_accum_0_reg_n_0_[3] ),
        .I1(\s1_spk_accum_0_reg_n_0_[2] ),
        .I2(\s1_spk_accum_0_reg_n_0_[1] ),
        .I3(\s1_spk_accum_0_reg_n_0_[0] ),
        .O(\s1_spk_accum_0[7]_i_4_n_0 ));
  FDCE \s1_spk_accum_0_reg[0] 
       (.C(clk),
        .CE(\s1_spk_accum_0[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(s1_spk_accum_0[0]),
        .Q(\s1_spk_accum_0_reg_n_0_[0] ));
  FDCE \s1_spk_accum_0_reg[1] 
       (.C(clk),
        .CE(\s1_spk_accum_0[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(s1_spk_accum_0[1]),
        .Q(\s1_spk_accum_0_reg_n_0_[1] ));
  FDCE \s1_spk_accum_0_reg[2] 
       (.C(clk),
        .CE(\s1_spk_accum_0[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(s1_spk_accum_0[2]),
        .Q(\s1_spk_accum_0_reg_n_0_[2] ));
  FDCE \s1_spk_accum_0_reg[3] 
       (.C(clk),
        .CE(\s1_spk_accum_0[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(s1_spk_accum_0[3]),
        .Q(\s1_spk_accum_0_reg_n_0_[3] ));
  FDCE \s1_spk_accum_0_reg[4] 
       (.C(clk),
        .CE(\s1_spk_accum_0[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(s1_spk_accum_0[4]),
        .Q(\s1_spk_accum_0_reg_n_0_[4] ));
  FDCE \s1_spk_accum_0_reg[5] 
       (.C(clk),
        .CE(\s1_spk_accum_0[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(s1_spk_accum_0[5]),
        .Q(\s1_spk_accum_0_reg_n_0_[5] ));
  FDCE \s1_spk_accum_0_reg[6] 
       (.C(clk),
        .CE(\s1_spk_accum_0[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(s1_spk_accum_0[6]),
        .Q(\s1_spk_accum_0_reg_n_0_[6] ));
  FDCE \s1_spk_accum_0_reg[7] 
       (.C(clk),
        .CE(\s1_spk_accum_0[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(s1_spk_accum_0[7]),
        .Q(\s1_spk_accum_0_reg_n_0_[7] ));
  LUT3 #(
    .INIT(8'h04)) 
    \s1_spk_accum_1[0]_i_1 
       (.I0(state__0[2]),
        .I1(state__0[1]),
        .I2(\s1_spk_accum_1_reg_n_0_[0] ),
        .O(s1_spk_accum_1[0]));
  LUT4 #(
    .INIT(16'h0440)) 
    \s1_spk_accum_1[1]_i_1 
       (.I0(state__0[2]),
        .I1(state__0[1]),
        .I2(\s1_spk_accum_1_reg_n_0_[1] ),
        .I3(\s1_spk_accum_1_reg_n_0_[0] ),
        .O(s1_spk_accum_1[1]));
  LUT5 #(
    .INIT(32'h04404040)) 
    \s1_spk_accum_1[2]_i_1 
       (.I0(state__0[2]),
        .I1(state__0[1]),
        .I2(\s1_spk_accum_1_reg_n_0_[2] ),
        .I3(\s1_spk_accum_1_reg_n_0_[0] ),
        .I4(\s1_spk_accum_1_reg_n_0_[1] ),
        .O(s1_spk_accum_1[2]));
  LUT6 #(
    .INIT(64'h0440404040404040)) 
    \s1_spk_accum_1[3]_i_1 
       (.I0(state__0[2]),
        .I1(state__0[1]),
        .I2(\s1_spk_accum_1_reg_n_0_[3] ),
        .I3(\s1_spk_accum_1_reg_n_0_[1] ),
        .I4(\s1_spk_accum_1_reg_n_0_[0] ),
        .I5(\s1_spk_accum_1_reg_n_0_[2] ),
        .O(s1_spk_accum_1[3]));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \s1_spk_accum_1[4]_i_1 
       (.I0(\s1_spk_accum_1[7]_i_5_n_0 ),
        .I1(\s1_spk_accum_1_reg_n_0_[4] ),
        .I2(\s1_spk_accum_1_reg_n_0_[2] ),
        .I3(\s1_spk_accum_1_reg_n_0_[0] ),
        .I4(\s1_spk_accum_1_reg_n_0_[1] ),
        .I5(\s1_spk_accum_1_reg_n_0_[3] ),
        .O(s1_spk_accum_1[4]));
  LUT5 #(
    .INIT(32'h04404040)) 
    \s1_spk_accum_1[5]_i_1 
       (.I0(state__0[2]),
        .I1(state__0[1]),
        .I2(\s1_spk_accum_1_reg_n_0_[5] ),
        .I3(\s1_spk_accum_1[7]_i_6_n_0 ),
        .I4(\s1_spk_accum_1_reg_n_0_[4] ),
        .O(s1_spk_accum_1[5]));
  LUT6 #(
    .INIT(64'h0440404040404040)) 
    \s1_spk_accum_1[6]_i_1 
       (.I0(state__0[2]),
        .I1(state__0[1]),
        .I2(\s1_spk_accum_1_reg_n_0_[6] ),
        .I3(\s1_spk_accum_1_reg_n_0_[5] ),
        .I4(\s1_spk_accum_1_reg_n_0_[4] ),
        .I5(\s1_spk_accum_1[7]_i_6_n_0 ),
        .O(s1_spk_accum_1[6]));
  LUT6 #(
    .INIT(64'hFFFFFFFEEEEEEEEE)) 
    \s1_spk_accum_1[7]_i_1 
       (.I0(\s1_spk_accum_1[7]_i_3_n_0 ),
        .I1(\s1_spk_accum_1[7]_i_4_n_0 ),
        .I2(\rr_features_reg[2] [7]),
        .I3(\rr_features_reg[2] [5]),
        .I4(\rr_features_reg[2] [6]),
        .I5(\current_t[3]_i_3_n_0 ),
        .O(\s1_spk_accum_1[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \s1_spk_accum_1[7]_i_2 
       (.I0(\s1_spk_accum_1[7]_i_5_n_0 ),
        .I1(\s1_spk_accum_1_reg_n_0_[7] ),
        .I2(\s1_spk_accum_1_reg_n_0_[4] ),
        .I3(\s1_spk_accum_1_reg_n_0_[5] ),
        .I4(\s1_spk_accum_1_reg_n_0_[6] ),
        .I5(\s1_spk_accum_1[7]_i_6_n_0 ),
        .O(s1_spk_accum_1[7]));
  LUT6 #(
    .INIT(64'h8A8AAAAAAAA2A2A2)) 
    \s1_spk_accum_1[7]_i_3 
       (.I0(\current_t[3]_i_3_n_0 ),
        .I1(\rr_features_reg[2] [4]),
        .I2(\rr_features_reg[2] [3]),
        .I3(\rr_features_reg[2] [0]),
        .I4(\rr_features_reg[2] [1]),
        .I5(\rr_features_reg[2] [2]),
        .O(\s1_spk_accum_1[7]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h01)) 
    \s1_spk_accum_1[7]_i_4 
       (.I0(state__0[2]),
        .I1(state__0[0]),
        .I2(state__0[1]),
        .O(\s1_spk_accum_1[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \s1_spk_accum_1[7]_i_5 
       (.I0(state__0[1]),
        .I1(state__0[2]),
        .O(\s1_spk_accum_1[7]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \s1_spk_accum_1[7]_i_6 
       (.I0(\s1_spk_accum_1_reg_n_0_[2] ),
        .I1(\s1_spk_accum_1_reg_n_0_[0] ),
        .I2(\s1_spk_accum_1_reg_n_0_[1] ),
        .I3(\s1_spk_accum_1_reg_n_0_[3] ),
        .O(\s1_spk_accum_1[7]_i_6_n_0 ));
  FDCE \s1_spk_accum_1_reg[0] 
       (.C(clk),
        .CE(\s1_spk_accum_1[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(s1_spk_accum_1[0]),
        .Q(\s1_spk_accum_1_reg_n_0_[0] ));
  FDCE \s1_spk_accum_1_reg[1] 
       (.C(clk),
        .CE(\s1_spk_accum_1[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(s1_spk_accum_1[1]),
        .Q(\s1_spk_accum_1_reg_n_0_[1] ));
  FDCE \s1_spk_accum_1_reg[2] 
       (.C(clk),
        .CE(\s1_spk_accum_1[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(s1_spk_accum_1[2]),
        .Q(\s1_spk_accum_1_reg_n_0_[2] ));
  FDCE \s1_spk_accum_1_reg[3] 
       (.C(clk),
        .CE(\s1_spk_accum_1[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(s1_spk_accum_1[3]),
        .Q(\s1_spk_accum_1_reg_n_0_[3] ));
  FDCE \s1_spk_accum_1_reg[4] 
       (.C(clk),
        .CE(\s1_spk_accum_1[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(s1_spk_accum_1[4]),
        .Q(\s1_spk_accum_1_reg_n_0_[4] ));
  FDCE \s1_spk_accum_1_reg[5] 
       (.C(clk),
        .CE(\s1_spk_accum_1[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(s1_spk_accum_1[5]),
        .Q(\s1_spk_accum_1_reg_n_0_[5] ));
  FDCE \s1_spk_accum_1_reg[6] 
       (.C(clk),
        .CE(\s1_spk_accum_1[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(s1_spk_accum_1[6]),
        .Q(\s1_spk_accum_1_reg_n_0_[6] ));
  FDCE \s1_spk_accum_1_reg[7] 
       (.C(clk),
        .CE(\s1_spk_accum_1[7]_i_1_n_0 ),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(s1_spk_accum_1[7]),
        .Q(\s1_spk_accum_1_reg_n_0_[7] ));
  LUT3 #(
    .INIT(8'h04)) 
    s_axis_tready_INST_0
       (.I0(state__0[2]),
        .I1(state__0[0]),
        .I2(state__0[1]),
        .O(s_axis_tready));
  LUT5 #(
    .INIT(32'h04FF0400)) 
    \stage1_pred[0]_i_1 
       (.I0(state__0[2]),
        .I1(state__0[0]),
        .I2(\final_class_id1_inferred__1/i__carry_n_0 ),
        .I3(\final_class_id[1]_i_4_n_0 ),
        .I4(\stage1_pred_reg_n_0_[0] ),
        .O(\stage1_pred[0]_i_1_n_0 ));
  FDCE \stage1_pred_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\m_axis_tdata[7]_i_2_n_0 ),
        .D(\stage1_pred[0]_i_1_n_0 ),
        .Q(\stage1_pred_reg_n_0_[0] ));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

endmodule
`endif
