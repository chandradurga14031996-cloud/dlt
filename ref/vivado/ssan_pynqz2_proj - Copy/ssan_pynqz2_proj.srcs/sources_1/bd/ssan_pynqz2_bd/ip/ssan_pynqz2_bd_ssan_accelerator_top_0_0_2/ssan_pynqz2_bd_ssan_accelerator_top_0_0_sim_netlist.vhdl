-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.2 (win64) Build 2258646 Thu Jun 14 20:03:12 MDT 2018
-- Date        : Fri Oct  9 12:27:22 2026
-- Host        : DESKTOP-GJ9O7CJ running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               d:/phd/coursework/deeplear/dlpythonantigravity/ssan_pynqz2_proj/ssan_pynqz2_proj.srcs/sources_1/bd/ssan_pynqz2_bd/ip/ssan_pynqz2_bd_ssan_accelerator_top_0_0_2/ssan_pynqz2_bd_ssan_accelerator_top_0_0_sim_netlist.vhdl
-- Design      : ssan_pynqz2_bd_ssan_accelerator_top_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity ssan_pynqz2_bd_ssan_accelerator_top_0_0_ssan_accelerator_top is
  port (
    m_axis_tdata : out STD_LOGIC_VECTOR ( 6 downto 0 );
    s_axis_tready : out STD_LOGIC;
    m_axis_tlast : out STD_LOGIC;
    clk : in STD_LOGIC;
    s_axis_tdata : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axis_tlast : in STD_LOGIC;
    s_axis_tvalid : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    m_axis_tready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of ssan_pynqz2_bd_ssan_accelerator_top_0_0_ssan_accelerator_top : entity is "ssan_accelerator_top";
end ssan_pynqz2_bd_ssan_accelerator_top_0_0_ssan_accelerator_top;

architecture STRUCTURE of ssan_pynqz2_bd_ssan_accelerator_top_0_0_ssan_accelerator_top is
  signal \FSM_sequential_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_5_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_6_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_7_n_0\ : STD_LOGIC;
  signal current_t : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \current_t[3]_i_1_n_0\ : STD_LOGIC;
  signal \current_t[3]_i_3_n_0\ : STD_LOGIC;
  signal \current_t_reg_n_0_[0]\ : STD_LOGIC;
  signal \current_t_reg_n_0_[1]\ : STD_LOGIC;
  signal \current_t_reg_n_0_[2]\ : STD_LOGIC;
  signal \current_t_reg_n_0_[3]\ : STD_LOGIC;
  signal early_exit_triggered_i_1_n_0 : STD_LOGIC;
  signal early_exit_triggered_i_2_n_0 : STD_LOGIC;
  signal early_exit_triggered_i_3_n_0 : STD_LOGIC;
  signal early_exit_triggered_i_4_n_0 : STD_LOGIC;
  signal early_exit_triggered_reg_n_0 : STD_LOGIC;
  signal \final_class_id1_inferred__1/i__carry_n_0\ : STD_LOGIC;
  signal \final_class_id1_inferred__1/i__carry_n_1\ : STD_LOGIC;
  signal \final_class_id1_inferred__1/i__carry_n_2\ : STD_LOGIC;
  signal \final_class_id1_inferred__1/i__carry_n_3\ : STD_LOGIC;
  signal \final_class_id[0]_i_1_n_0\ : STD_LOGIC;
  signal \final_class_id[0]_i_2_n_0\ : STD_LOGIC;
  signal \final_class_id[1]_i_1_n_0\ : STD_LOGIC;
  signal \final_class_id[1]_i_2_n_0\ : STD_LOGIC;
  signal \final_class_id[1]_i_3_n_0\ : STD_LOGIC;
  signal \final_class_id[1]_i_4_n_0\ : STD_LOGIC;
  signal \final_class_id[1]_i_5_n_0\ : STD_LOGIC;
  signal \final_class_id[1]_i_6_n_0\ : STD_LOGIC;
  signal \final_class_id_reg_n_0_[0]\ : STD_LOGIC;
  signal \final_class_id_reg_n_0_[1]\ : STD_LOGIC;
  signal \i__carry_i_1_n_0\ : STD_LOGIC;
  signal \i__carry_i_2_n_0\ : STD_LOGIC;
  signal \i__carry_i_3_n_0\ : STD_LOGIC;
  signal \i__carry_i_4_n_0\ : STD_LOGIC;
  signal \i__carry_i_5_n_0\ : STD_LOGIC;
  signal \i__carry_i_6_n_0\ : STD_LOGIC;
  signal \i__carry_i_7_n_0\ : STD_LOGIC;
  signal \i__carry_i_8_n_0\ : STD_LOGIC;
  signal in_count : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \in_count[5]_i_2_n_0\ : STD_LOGIC;
  signal \in_count[5]_i_3_n_0\ : STD_LOGIC;
  signal \in_count[5]_i_4_n_0\ : STD_LOGIC;
  signal \in_count[7]_i_1_n_0\ : STD_LOGIC;
  signal \in_count[7]_i_3_n_0\ : STD_LOGIC;
  signal \in_count[7]_i_4_n_0\ : STD_LOGIC;
  signal \in_count_reg_n_0_[0]\ : STD_LOGIC;
  signal \in_count_reg_n_0_[1]\ : STD_LOGIC;
  signal \in_count_reg_n_0_[2]\ : STD_LOGIC;
  signal \in_count_reg_n_0_[3]\ : STD_LOGIC;
  signal \in_count_reg_n_0_[4]\ : STD_LOGIC;
  signal \in_count_reg_n_0_[5]\ : STD_LOGIC;
  signal \in_count_reg_n_0_[6]\ : STD_LOGIC;
  signal \in_count_reg_n_0_[7]\ : STD_LOGIC;
  signal \m_axis_tdata[7]_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tdata[7]_i_2_n_0\ : STD_LOGIC;
  signal \^m_axis_tlast\ : STD_LOGIC;
  signal m_axis_tvalid_i_1_n_0 : STD_LOGIC;
  signal \rr_features[2][7]_i_1_n_0\ : STD_LOGIC;
  signal \rr_features[2][7]_i_2_n_0\ : STD_LOGIC;
  signal \rr_features_reg[2]\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal s1_spk_accum_0 : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \s1_spk_accum_0[7]_i_1_n_0\ : STD_LOGIC;
  signal \s1_spk_accum_0[7]_i_3_n_0\ : STD_LOGIC;
  signal \s1_spk_accum_0[7]_i_4_n_0\ : STD_LOGIC;
  signal \s1_spk_accum_0_reg_n_0_[0]\ : STD_LOGIC;
  signal \s1_spk_accum_0_reg_n_0_[1]\ : STD_LOGIC;
  signal \s1_spk_accum_0_reg_n_0_[2]\ : STD_LOGIC;
  signal \s1_spk_accum_0_reg_n_0_[3]\ : STD_LOGIC;
  signal \s1_spk_accum_0_reg_n_0_[4]\ : STD_LOGIC;
  signal \s1_spk_accum_0_reg_n_0_[5]\ : STD_LOGIC;
  signal \s1_spk_accum_0_reg_n_0_[6]\ : STD_LOGIC;
  signal \s1_spk_accum_0_reg_n_0_[7]\ : STD_LOGIC;
  signal s1_spk_accum_1 : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \s1_spk_accum_1[7]_i_1_n_0\ : STD_LOGIC;
  signal \s1_spk_accum_1[7]_i_3_n_0\ : STD_LOGIC;
  signal \s1_spk_accum_1[7]_i_4_n_0\ : STD_LOGIC;
  signal \s1_spk_accum_1[7]_i_5_n_0\ : STD_LOGIC;
  signal \s1_spk_accum_1[7]_i_6_n_0\ : STD_LOGIC;
  signal \s1_spk_accum_1_reg_n_0_[0]\ : STD_LOGIC;
  signal \s1_spk_accum_1_reg_n_0_[1]\ : STD_LOGIC;
  signal \s1_spk_accum_1_reg_n_0_[2]\ : STD_LOGIC;
  signal \s1_spk_accum_1_reg_n_0_[3]\ : STD_LOGIC;
  signal \s1_spk_accum_1_reg_n_0_[4]\ : STD_LOGIC;
  signal \s1_spk_accum_1_reg_n_0_[5]\ : STD_LOGIC;
  signal \s1_spk_accum_1_reg_n_0_[6]\ : STD_LOGIC;
  signal \s1_spk_accum_1_reg_n_0_[7]\ : STD_LOGIC;
  signal \stage1_pred[0]_i_1_n_0\ : STD_LOGIC;
  signal \stage1_pred_reg_n_0_[0]\ : STD_LOGIC;
  signal \state__0\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  attribute RTL_KEEP : string;
  attribute RTL_KEEP of \state__0\ : signal is "yes";
  signal \NLW_final_class_id1_inferred__1/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[2]_i_6\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \FSM_sequential_state[2]_i_7\ : label is "soft_lutpair1";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "STATE_IDLE:000,STATE_READ_INPUT:001,STATE_PROCESS_T:010,STATE_EVALUATE:011,STATE_WRITE_OUT:100,";
  attribute KEEP : string;
  attribute KEEP of \FSM_sequential_state_reg[0]\ : label is "yes";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "STATE_IDLE:000,STATE_READ_INPUT:001,STATE_PROCESS_T:010,STATE_EVALUATE:011,STATE_WRITE_OUT:100,";
  attribute KEEP of \FSM_sequential_state_reg[1]\ : label is "yes";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[2]\ : label is "STATE_IDLE:000,STATE_READ_INPUT:001,STATE_PROCESS_T:010,STATE_EVALUATE:011,STATE_WRITE_OUT:100,";
  attribute KEEP of \FSM_sequential_state_reg[2]\ : label is "yes";
  attribute SOFT_HLUTNM of early_exit_triggered_i_3 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \final_class_id[1]_i_3\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \final_class_id[1]_i_6\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \in_count[5]_i_2\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \in_count[5]_i_3\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \in_count[5]_i_4\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \in_count[6]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \in_count[7]_i_4\ : label is "soft_lutpair3";
begin
  m_axis_tlast <= \^m_axis_tlast\;
\FSM_sequential_state[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1111111F11111110"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \state__0\(2),
      I2 => \FSM_sequential_state[2]_i_3_n_0\,
      I3 => \FSM_sequential_state[2]_i_4_n_0\,
      I4 => \FSM_sequential_state[2]_i_5_n_0\,
      I5 => \state__0\(0),
      O => \FSM_sequential_state[0]_i_1_n_0\
    );
\FSM_sequential_state[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222222E22222220"
    )
        port map (
      I0 => \FSM_sequential_state[1]_i_2_n_0\,
      I1 => \state__0\(2),
      I2 => \FSM_sequential_state[1]_i_3_n_0\,
      I3 => \FSM_sequential_state[2]_i_4_n_0\,
      I4 => \FSM_sequential_state[2]_i_5_n_0\,
      I5 => \state__0\(1),
      O => \FSM_sequential_state[1]_i_1_n_0\
    );
\FSM_sequential_state[1]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \state__0\(1),
      O => \FSM_sequential_state[1]_i_2_n_0\
    );
\FSM_sequential_state[1]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0C080C080C080808"
    )
        port map (
      I0 => early_exit_triggered_reg_n_0,
      I1 => \state__0\(1),
      I2 => \state__0\(2),
      I3 => \current_t_reg_n_0_[3]\,
      I4 => \current_t_reg_n_0_[1]\,
      I5 => \current_t_reg_n_0_[2]\,
      O => \FSM_sequential_state[1]_i_3_n_0\
    );
\FSM_sequential_state[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8888888F88888880"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_2_n_0\,
      I1 => \state__0\(1),
      I2 => \FSM_sequential_state[2]_i_3_n_0\,
      I3 => \FSM_sequential_state[2]_i_4_n_0\,
      I4 => \FSM_sequential_state[2]_i_5_n_0\,
      I5 => \state__0\(2),
      O => \FSM_sequential_state[2]_i_1_n_0\
    );
\FSM_sequential_state[2]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \state__0\(2),
      O => \FSM_sequential_state[2]_i_2_n_0\
    );
\FSM_sequential_state[2]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0F0D000F"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_6_n_0\,
      I1 => early_exit_triggered_reg_n_0,
      I2 => \state__0\(2),
      I3 => \state__0\(0),
      I4 => \state__0\(1),
      O => \FSM_sequential_state[2]_i_3_n_0\
    );
\FSM_sequential_state[2]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0808080800000008"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_2_n_0\,
      I1 => s_axis_tvalid,
      I2 => \state__0\(1),
      I3 => \FSM_sequential_state[2]_i_7_n_0\,
      I4 => \in_count[7]_i_4_n_0\,
      I5 => s_axis_tlast,
      O => \FSM_sequential_state[2]_i_4_n_0\
    );
\FSM_sequential_state[2]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \state__0\(0),
      I1 => m_axis_tready,
      I2 => \state__0\(1),
      O => \FSM_sequential_state[2]_i_5_n_0\
    );
\FSM_sequential_state[2]_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"1F"
    )
        port map (
      I0 => \current_t_reg_n_0_[2]\,
      I1 => \current_t_reg_n_0_[1]\,
      I2 => \current_t_reg_n_0_[3]\,
      O => \FSM_sequential_state[2]_i_6_n_0\
    );
\FSM_sequential_state[2]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFEF"
    )
        port map (
      I0 => \in_count_reg_n_0_[2]\,
      I1 => \in_count_reg_n_0_[1]\,
      I2 => \in_count_reg_n_0_[7]\,
      I3 => \in_count_reg_n_0_[6]\,
      O => \FSM_sequential_state[2]_i_7_n_0\
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => \FSM_sequential_state[0]_i_1_n_0\,
      Q => \state__0\(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => \FSM_sequential_state[1]_i_1_n_0\,
      Q => \state__0\(1)
    );
\FSM_sequential_state_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => \FSM_sequential_state[2]_i_1_n_0\,
      Q => \state__0\(2)
    );
\current_t[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(1),
      I2 => \current_t_reg_n_0_[0]\,
      O => current_t(0)
    );
\current_t[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0440"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(1),
      I2 => \current_t_reg_n_0_[1]\,
      I3 => \current_t_reg_n_0_[0]\,
      O => current_t(1)
    );
\current_t[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04404040"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(1),
      I2 => \current_t_reg_n_0_[2]\,
      I3 => \current_t_reg_n_0_[0]\,
      I4 => \current_t_reg_n_0_[1]\,
      O => current_t(2)
    );
\current_t[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF01"
    )
        port map (
      I0 => \state__0\(1),
      I1 => \state__0\(0),
      I2 => \state__0\(2),
      I3 => \current_t[3]_i_3_n_0\,
      O => \current_t[3]_i_1_n_0\
    );
\current_t[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0440404040404040"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(1),
      I2 => \current_t_reg_n_0_[3]\,
      I3 => \current_t_reg_n_0_[1]\,
      I4 => \current_t_reg_n_0_[0]\,
      I5 => \current_t_reg_n_0_[2]\,
      O => current_t(3)
    );
\current_t[3]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0001000100010101"
    )
        port map (
      I0 => early_exit_triggered_reg_n_0,
      I1 => \state__0\(0),
      I2 => \state__0\(2),
      I3 => \current_t_reg_n_0_[3]\,
      I4 => \current_t_reg_n_0_[1]\,
      I5 => \current_t_reg_n_0_[2]\,
      O => \current_t[3]_i_3_n_0\
    );
\current_t_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \current_t[3]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => current_t(0),
      Q => \current_t_reg_n_0_[0]\
    );
\current_t_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \current_t[3]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => current_t(1),
      Q => \current_t_reg_n_0_[1]\
    );
\current_t_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \current_t[3]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => current_t(2),
      Q => \current_t_reg_n_0_[2]\
    );
\current_t_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \current_t[3]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => current_t(3),
      Q => \current_t_reg_n_0_[3]\
    );
early_exit_triggered_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0088FFBF00880080"
    )
        port map (
      I0 => \s1_spk_accum_1[7]_i_5_n_0\,
      I1 => \s1_spk_accum_0[7]_i_3_n_0\,
      I2 => early_exit_triggered_i_2_n_0,
      I3 => early_exit_triggered_i_3_n_0,
      I4 => \s1_spk_accum_1[7]_i_4_n_0\,
      I5 => early_exit_triggered_reg_n_0,
      O => early_exit_triggered_i_1_n_0
    );
early_exit_triggered_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000800000000"
    )
        port map (
      I0 => \current_t_reg_n_0_[0]\,
      I1 => \current_t_reg_n_0_[1]\,
      I2 => \current_t_reg_n_0_[2]\,
      I3 => \current_t_reg_n_0_[3]\,
      I4 => early_exit_triggered_reg_n_0,
      I5 => early_exit_triggered_i_4_n_0,
      O => early_exit_triggered_i_2_n_0
    );
early_exit_triggered_i_3: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \rr_features_reg[2]\(6),
      I1 => \rr_features_reg[2]\(5),
      I2 => \rr_features_reg[2]\(7),
      O => early_exit_triggered_i_3_n_0
    );
early_exit_triggered_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \state__0\(2),
      O => early_exit_triggered_i_4_n_0
    );
early_exit_triggered_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => early_exit_triggered_i_1_n_0,
      Q => early_exit_triggered_reg_n_0
    );
\final_class_id1_inferred__1/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \final_class_id1_inferred__1/i__carry_n_0\,
      CO(2) => \final_class_id1_inferred__1/i__carry_n_1\,
      CO(1) => \final_class_id1_inferred__1/i__carry_n_2\,
      CO(0) => \final_class_id1_inferred__1/i__carry_n_3\,
      CYINIT => '1',
      DI(3) => \i__carry_i_1_n_0\,
      DI(2) => \i__carry_i_2_n_0\,
      DI(1) => \i__carry_i_3_n_0\,
      DI(0) => \i__carry_i_4_n_0\,
      O(3 downto 0) => \NLW_final_class_id1_inferred__1/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_5_n_0\,
      S(2) => \i__carry_i_6_n_0\,
      S(1) => \i__carry_i_7_n_0\,
      S(0) => \i__carry_i_8_n_0\
    );
\final_class_id[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0C08FFFF0C080000"
    )
        port map (
      I0 => \final_class_id[0]_i_2_n_0\,
      I1 => \FSM_sequential_state[2]_i_2_n_0\,
      I2 => \final_class_id1_inferred__1/i__carry_n_0\,
      I3 => \final_class_id[1]_i_3_n_0\,
      I4 => \final_class_id[1]_i_4_n_0\,
      I5 => \final_class_id_reg_n_0_[0]\,
      O => \final_class_id[0]_i_1_n_0\
    );
\final_class_id[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0001000100010101"
    )
        port map (
      I0 => \rr_features_reg[2]\(3),
      I1 => \rr_features_reg[2]\(5),
      I2 => \rr_features_reg[2]\(6),
      I3 => \rr_features_reg[2]\(2),
      I4 => \rr_features_reg[2]\(0),
      I5 => \rr_features_reg[2]\(1),
      O => \final_class_id[0]_i_2_n_0\
    );
\final_class_id[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00B0FFFF00B00000"
    )
        port map (
      I0 => \final_class_id[1]_i_2_n_0\,
      I1 => \final_class_id[1]_i_3_n_0\,
      I2 => \FSM_sequential_state[2]_i_2_n_0\,
      I3 => \final_class_id1_inferred__1/i__carry_n_0\,
      I4 => \final_class_id[1]_i_4_n_0\,
      I5 => \final_class_id_reg_n_0_[1]\,
      O => \final_class_id[1]_i_1_n_0\
    );
\final_class_id[1]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => \rr_features_reg[2]\(7),
      I1 => \rr_features_reg[2]\(3),
      I2 => \rr_features_reg[2]\(2),
      O => \final_class_id[1]_i_2_n_0\
    );
\final_class_id[1]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAAB"
    )
        port map (
      I0 => \rr_features_reg[2]\(7),
      I1 => \rr_features_reg[2]\(4),
      I2 => \rr_features_reg[2]\(5),
      I3 => \rr_features_reg[2]\(6),
      O => \final_class_id[1]_i_3_n_0\
    );
\final_class_id[1]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"ABAAAAAAAAAAAAAA"
    )
        port map (
      I0 => \final_class_id[1]_i_5_n_0\,
      I1 => early_exit_triggered_reg_n_0,
      I2 => early_exit_triggered_i_3_n_0,
      I3 => \final_class_id[1]_i_6_n_0\,
      I4 => \s1_spk_accum_1[7]_i_5_n_0\,
      I5 => \s1_spk_accum_0[7]_i_3_n_0\,
      O => \final_class_id[1]_i_4_n_0\
    );
\final_class_id[1]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0043"
    )
        port map (
      I0 => early_exit_triggered_reg_n_0,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => \state__0\(2),
      O => \final_class_id[1]_i_5_n_0\
    );
\final_class_id[1]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1000"
    )
        port map (
      I0 => \current_t_reg_n_0_[3]\,
      I1 => \current_t_reg_n_0_[2]\,
      I2 => \current_t_reg_n_0_[1]\,
      I3 => \current_t_reg_n_0_[0]\,
      O => \final_class_id[1]_i_6_n_0\
    );
\final_class_id_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => \final_class_id[0]_i_1_n_0\,
      Q => \final_class_id_reg_n_0_[0]\
    );
\final_class_id_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => \final_class_id[1]_i_1_n_0\,
      Q => \final_class_id_reg_n_0_[1]\
    );
\i__carry_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => \s1_spk_accum_0_reg_n_0_[7]\,
      I1 => \s1_spk_accum_1_reg_n_0_[7]\,
      I2 => \s1_spk_accum_0_reg_n_0_[6]\,
      I3 => \s1_spk_accum_1_reg_n_0_[6]\,
      O => \i__carry_i_1_n_0\
    );
\i__carry_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => \s1_spk_accum_0_reg_n_0_[5]\,
      I1 => \s1_spk_accum_1_reg_n_0_[5]\,
      I2 => \s1_spk_accum_0_reg_n_0_[4]\,
      I3 => \s1_spk_accum_1_reg_n_0_[4]\,
      O => \i__carry_i_2_n_0\
    );
\i__carry_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"20BA"
    )
        port map (
      I0 => \s1_spk_accum_0_reg_n_0_[3]\,
      I1 => \s1_spk_accum_1_reg_n_0_[2]\,
      I2 => \s1_spk_accum_0_reg_n_0_[2]\,
      I3 => \s1_spk_accum_1_reg_n_0_[3]\,
      O => \i__carry_i_3_n_0\
    );
\i__carry_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"20BA"
    )
        port map (
      I0 => \s1_spk_accum_0_reg_n_0_[1]\,
      I1 => \s1_spk_accum_1_reg_n_0_[0]\,
      I2 => \s1_spk_accum_0_reg_n_0_[0]\,
      I3 => \s1_spk_accum_1_reg_n_0_[1]\,
      O => \i__carry_i_4_n_0\
    );
\i__carry_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \s1_spk_accum_1_reg_n_0_[7]\,
      I1 => \s1_spk_accum_0_reg_n_0_[7]\,
      I2 => \s1_spk_accum_1_reg_n_0_[6]\,
      I3 => \s1_spk_accum_0_reg_n_0_[6]\,
      O => \i__carry_i_5_n_0\
    );
\i__carry_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \s1_spk_accum_1_reg_n_0_[5]\,
      I1 => \s1_spk_accum_0_reg_n_0_[5]\,
      I2 => \s1_spk_accum_1_reg_n_0_[4]\,
      I3 => \s1_spk_accum_0_reg_n_0_[4]\,
      O => \i__carry_i_6_n_0\
    );
\i__carry_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \s1_spk_accum_1_reg_n_0_[3]\,
      I1 => \s1_spk_accum_0_reg_n_0_[3]\,
      I2 => \s1_spk_accum_1_reg_n_0_[2]\,
      I3 => \s1_spk_accum_0_reg_n_0_[2]\,
      O => \i__carry_i_7_n_0\
    );
\i__carry_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \s1_spk_accum_1_reg_n_0_[1]\,
      I1 => \s1_spk_accum_0_reg_n_0_[1]\,
      I2 => \s1_spk_accum_1_reg_n_0_[0]\,
      I3 => \s1_spk_accum_0_reg_n_0_[0]\,
      O => \i__carry_i_8_n_0\
    );
\in_count[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => s_axis_tlast,
      I1 => \state__0\(0),
      I2 => \in_count_reg_n_0_[0]\,
      O => in_count(0)
    );
\in_count[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00202000"
    )
        port map (
      I0 => \state__0\(0),
      I1 => s_axis_tlast,
      I2 => \in_count[5]_i_2_n_0\,
      I3 => \in_count_reg_n_0_[1]\,
      I4 => \in_count_reg_n_0_[0]\,
      O => in_count(1)
    );
\in_count[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020200020002000"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_2_n_0\,
      I1 => s_axis_tlast,
      I2 => \in_count[5]_i_2_n_0\,
      I3 => \in_count_reg_n_0_[2]\,
      I4 => \in_count_reg_n_0_[0]\,
      I5 => \in_count_reg_n_0_[1]\,
      O => in_count(2)
    );
\in_count[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020200020002000"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_2_n_0\,
      I1 => s_axis_tlast,
      I2 => \in_count[5]_i_2_n_0\,
      I3 => \in_count_reg_n_0_[3]\,
      I4 => \in_count[5]_i_3_n_0\,
      I5 => \in_count_reg_n_0_[0]\,
      O => in_count(3)
    );
\in_count[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2000200000202000"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_2_n_0\,
      I1 => s_axis_tlast,
      I2 => \in_count[5]_i_2_n_0\,
      I3 => \in_count_reg_n_0_[4]\,
      I4 => \in_count[5]_i_3_n_0\,
      I5 => \in_count[5]_i_4_n_0\,
      O => in_count(4)
    );
\in_count[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8080808008808080"
    )
        port map (
      I0 => \in_count[7]_i_3_n_0\,
      I1 => \in_count[5]_i_2_n_0\,
      I2 => \in_count_reg_n_0_[5]\,
      I3 => \in_count_reg_n_0_[4]\,
      I4 => \in_count[5]_i_3_n_0\,
      I5 => \in_count[5]_i_4_n_0\,
      O => in_count(5)
    );
\in_count[5]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFB"
    )
        port map (
      I0 => \in_count_reg_n_0_[6]\,
      I1 => \in_count_reg_n_0_[7]\,
      I2 => \in_count_reg_n_0_[1]\,
      I3 => \in_count_reg_n_0_[2]\,
      I4 => \in_count[7]_i_4_n_0\,
      O => \in_count[5]_i_2_n_0\
    );
\in_count[5]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \in_count_reg_n_0_[1]\,
      I1 => \in_count_reg_n_0_[2]\,
      O => \in_count[5]_i_3_n_0\
    );
\in_count[5]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \in_count_reg_n_0_[0]\,
      I1 => \in_count_reg_n_0_[3]\,
      O => \in_count[5]_i_4_n_0\
    );
\in_count[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"88882888"
    )
        port map (
      I0 => \in_count[7]_i_3_n_0\,
      I1 => \in_count_reg_n_0_[6]\,
      I2 => \in_count_reg_n_0_[2]\,
      I3 => \in_count_reg_n_0_[1]\,
      I4 => \in_count[7]_i_4_n_0\,
      O => in_count(6)
    );
\in_count[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0023"
    )
        port map (
      I0 => s_axis_tvalid,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => \state__0\(2),
      O => \in_count[7]_i_1_n_0\
    );
\in_count[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8888888828888880"
    )
        port map (
      I0 => \in_count[7]_i_3_n_0\,
      I1 => \in_count_reg_n_0_[7]\,
      I2 => \in_count_reg_n_0_[6]\,
      I3 => \in_count_reg_n_0_[1]\,
      I4 => \in_count_reg_n_0_[2]\,
      I5 => \in_count[7]_i_4_n_0\,
      O => in_count(7)
    );
\in_count[7]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(0),
      I2 => s_axis_tlast,
      O => \in_count[7]_i_3_n_0\
    );
\in_count[7]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \in_count_reg_n_0_[5]\,
      I1 => \in_count_reg_n_0_[4]\,
      I2 => \in_count_reg_n_0_[3]\,
      I3 => \in_count_reg_n_0_[0]\,
      O => \in_count[7]_i_4_n_0\
    );
\in_count_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \in_count[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => in_count(0),
      Q => \in_count_reg_n_0_[0]\
    );
\in_count_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \in_count[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => in_count(1),
      Q => \in_count_reg_n_0_[1]\
    );
\in_count_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \in_count[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => in_count(2),
      Q => \in_count_reg_n_0_[2]\
    );
\in_count_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \in_count[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => in_count(3),
      Q => \in_count_reg_n_0_[3]\
    );
\in_count_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \in_count[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => in_count(4),
      Q => \in_count_reg_n_0_[4]\
    );
\in_count_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \in_count[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => in_count(5),
      Q => \in_count_reg_n_0_[5]\
    );
\in_count_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \in_count[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => in_count(6),
      Q => \in_count_reg_n_0_[6]\
    );
\in_count_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \in_count[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => in_count(7),
      Q => \in_count_reg_n_0_[7]\
    );
\m_axis_tdata[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \state__0\(1),
      I1 => \state__0\(2),
      I2 => \state__0\(0),
      O => \m_axis_tdata[7]_i_1_n_0\
    );
\m_axis_tdata[7]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst_n,
      O => \m_axis_tdata[7]_i_2_n_0\
    );
\m_axis_tdata_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \m_axis_tdata[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => \final_class_id_reg_n_0_[0]\,
      Q => m_axis_tdata(0)
    );
\m_axis_tdata_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \m_axis_tdata[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => \final_class_id_reg_n_0_[1]\,
      Q => m_axis_tdata(1)
    );
\m_axis_tdata_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \m_axis_tdata[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => \stage1_pred_reg_n_0_[0]\,
      Q => m_axis_tdata(2)
    );
\m_axis_tdata_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \m_axis_tdata[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => \current_t_reg_n_0_[0]\,
      Q => m_axis_tdata(3)
    );
\m_axis_tdata_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \m_axis_tdata[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => \current_t_reg_n_0_[1]\,
      Q => m_axis_tdata(4)
    );
\m_axis_tdata_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \m_axis_tdata[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => \current_t_reg_n_0_[2]\,
      Q => m_axis_tdata(5)
    );
\m_axis_tdata_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \m_axis_tdata[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => \current_t_reg_n_0_[3]\,
      Q => m_axis_tdata(6)
    );
m_axis_tvalid_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE02"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(0),
      I2 => \state__0\(1),
      I3 => \^m_axis_tlast\,
      O => m_axis_tvalid_i_1_n_0
    );
m_axis_tvalid_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => m_axis_tvalid_i_1_n_0,
      Q => \^m_axis_tlast\
    );
\rr_features[2][7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0800000000000000"
    )
        port map (
      I0 => \in_count[5]_i_3_n_0\,
      I1 => \in_count_reg_n_0_[7]\,
      I2 => \in_count_reg_n_0_[6]\,
      I3 => \in_count_reg_n_0_[5]\,
      I4 => \in_count_reg_n_0_[4]\,
      I5 => \rr_features[2][7]_i_2_n_0\,
      O => \rr_features[2][7]_i_1_n_0\
    );
\rr_features[2][7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000080"
    )
        port map (
      I0 => rst_n,
      I1 => s_axis_tvalid,
      I2 => \FSM_sequential_state[2]_i_2_n_0\,
      I3 => \in_count_reg_n_0_[0]\,
      I4 => \in_count_reg_n_0_[3]\,
      I5 => \state__0\(1),
      O => \rr_features[2][7]_i_2_n_0\
    );
\rr_features_reg[2][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \rr_features[2][7]_i_1_n_0\,
      D => s_axis_tdata(0),
      Q => \rr_features_reg[2]\(0),
      R => '0'
    );
\rr_features_reg[2][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \rr_features[2][7]_i_1_n_0\,
      D => s_axis_tdata(1),
      Q => \rr_features_reg[2]\(1),
      R => '0'
    );
\rr_features_reg[2][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \rr_features[2][7]_i_1_n_0\,
      D => s_axis_tdata(2),
      Q => \rr_features_reg[2]\(2),
      R => '0'
    );
\rr_features_reg[2][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \rr_features[2][7]_i_1_n_0\,
      D => s_axis_tdata(3),
      Q => \rr_features_reg[2]\(3),
      R => '0'
    );
\rr_features_reg[2][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \rr_features[2][7]_i_1_n_0\,
      D => s_axis_tdata(4),
      Q => \rr_features_reg[2]\(4),
      R => '0'
    );
\rr_features_reg[2][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \rr_features[2][7]_i_1_n_0\,
      D => s_axis_tdata(5),
      Q => \rr_features_reg[2]\(5),
      R => '0'
    );
\rr_features_reg[2][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \rr_features[2][7]_i_1_n_0\,
      D => s_axis_tdata(6),
      Q => \rr_features_reg[2]\(6),
      R => '0'
    );
\rr_features_reg[2][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \rr_features[2][7]_i_1_n_0\,
      D => s_axis_tdata(7),
      Q => \rr_features_reg[2]\(7),
      R => '0'
    );
\s1_spk_accum_0[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(1),
      I2 => \s1_spk_accum_0_reg_n_0_[0]\,
      O => s1_spk_accum_0(0)
    );
\s1_spk_accum_0[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0440"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(1),
      I2 => \s1_spk_accum_0_reg_n_0_[1]\,
      I3 => \s1_spk_accum_0_reg_n_0_[0]\,
      O => s1_spk_accum_0(1)
    );
\s1_spk_accum_0[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04404040"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(1),
      I2 => \s1_spk_accum_0_reg_n_0_[2]\,
      I3 => \s1_spk_accum_0_reg_n_0_[0]\,
      I4 => \s1_spk_accum_0_reg_n_0_[1]\,
      O => s1_spk_accum_0(2)
    );
\s1_spk_accum_0[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0440404040404040"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(1),
      I2 => \s1_spk_accum_0_reg_n_0_[3]\,
      I3 => \s1_spk_accum_0_reg_n_0_[1]\,
      I4 => \s1_spk_accum_0_reg_n_0_[0]\,
      I5 => \s1_spk_accum_0_reg_n_0_[2]\,
      O => s1_spk_accum_0(3)
    );
\s1_spk_accum_0[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2888888888888888"
    )
        port map (
      I0 => \s1_spk_accum_1[7]_i_5_n_0\,
      I1 => \s1_spk_accum_0_reg_n_0_[4]\,
      I2 => \s1_spk_accum_0_reg_n_0_[3]\,
      I3 => \s1_spk_accum_0_reg_n_0_[2]\,
      I4 => \s1_spk_accum_0_reg_n_0_[1]\,
      I5 => \s1_spk_accum_0_reg_n_0_[0]\,
      O => s1_spk_accum_0(4)
    );
\s1_spk_accum_0[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04404040"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(1),
      I2 => \s1_spk_accum_0_reg_n_0_[5]\,
      I3 => \s1_spk_accum_0[7]_i_4_n_0\,
      I4 => \s1_spk_accum_0_reg_n_0_[4]\,
      O => s1_spk_accum_0(5)
    );
\s1_spk_accum_0[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0440404040404040"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(1),
      I2 => \s1_spk_accum_0_reg_n_0_[6]\,
      I3 => \s1_spk_accum_0_reg_n_0_[5]\,
      I4 => \s1_spk_accum_0_reg_n_0_[4]\,
      I5 => \s1_spk_accum_0[7]_i_4_n_0\,
      O => s1_spk_accum_0(6)
    );
\s1_spk_accum_0[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF00000008"
    )
        port map (
      I0 => \s1_spk_accum_0[7]_i_3_n_0\,
      I1 => \current_t[3]_i_3_n_0\,
      I2 => \rr_features_reg[2]\(7),
      I3 => \rr_features_reg[2]\(5),
      I4 => \rr_features_reg[2]\(6),
      I5 => \s1_spk_accum_1[7]_i_4_n_0\,
      O => \s1_spk_accum_0[7]_i_1_n_0\
    );
\s1_spk_accum_0[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2888888888888888"
    )
        port map (
      I0 => \s1_spk_accum_1[7]_i_5_n_0\,
      I1 => \s1_spk_accum_0_reg_n_0_[7]\,
      I2 => \s1_spk_accum_0_reg_n_0_[4]\,
      I3 => \s1_spk_accum_0_reg_n_0_[5]\,
      I4 => \s1_spk_accum_0_reg_n_0_[6]\,
      I5 => \s1_spk_accum_0[7]_i_4_n_0\,
      O => s1_spk_accum_0(7)
    );
\s1_spk_accum_0[7]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00C01300"
    )
        port map (
      I0 => \rr_features_reg[2]\(0),
      I1 => \rr_features_reg[2]\(2),
      I2 => \rr_features_reg[2]\(1),
      I3 => \rr_features_reg[2]\(4),
      I4 => \rr_features_reg[2]\(3),
      O => \s1_spk_accum_0[7]_i_3_n_0\
    );
\s1_spk_accum_0[7]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \s1_spk_accum_0_reg_n_0_[3]\,
      I1 => \s1_spk_accum_0_reg_n_0_[2]\,
      I2 => \s1_spk_accum_0_reg_n_0_[1]\,
      I3 => \s1_spk_accum_0_reg_n_0_[0]\,
      O => \s1_spk_accum_0[7]_i_4_n_0\
    );
\s1_spk_accum_0_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \s1_spk_accum_0[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => s1_spk_accum_0(0),
      Q => \s1_spk_accum_0_reg_n_0_[0]\
    );
\s1_spk_accum_0_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \s1_spk_accum_0[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => s1_spk_accum_0(1),
      Q => \s1_spk_accum_0_reg_n_0_[1]\
    );
\s1_spk_accum_0_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \s1_spk_accum_0[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => s1_spk_accum_0(2),
      Q => \s1_spk_accum_0_reg_n_0_[2]\
    );
\s1_spk_accum_0_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \s1_spk_accum_0[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => s1_spk_accum_0(3),
      Q => \s1_spk_accum_0_reg_n_0_[3]\
    );
\s1_spk_accum_0_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \s1_spk_accum_0[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => s1_spk_accum_0(4),
      Q => \s1_spk_accum_0_reg_n_0_[4]\
    );
\s1_spk_accum_0_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \s1_spk_accum_0[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => s1_spk_accum_0(5),
      Q => \s1_spk_accum_0_reg_n_0_[5]\
    );
\s1_spk_accum_0_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \s1_spk_accum_0[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => s1_spk_accum_0(6),
      Q => \s1_spk_accum_0_reg_n_0_[6]\
    );
\s1_spk_accum_0_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \s1_spk_accum_0[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => s1_spk_accum_0(7),
      Q => \s1_spk_accum_0_reg_n_0_[7]\
    );
\s1_spk_accum_1[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(1),
      I2 => \s1_spk_accum_1_reg_n_0_[0]\,
      O => s1_spk_accum_1(0)
    );
\s1_spk_accum_1[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0440"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(1),
      I2 => \s1_spk_accum_1_reg_n_0_[1]\,
      I3 => \s1_spk_accum_1_reg_n_0_[0]\,
      O => s1_spk_accum_1(1)
    );
\s1_spk_accum_1[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04404040"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(1),
      I2 => \s1_spk_accum_1_reg_n_0_[2]\,
      I3 => \s1_spk_accum_1_reg_n_0_[0]\,
      I4 => \s1_spk_accum_1_reg_n_0_[1]\,
      O => s1_spk_accum_1(2)
    );
\s1_spk_accum_1[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0440404040404040"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(1),
      I2 => \s1_spk_accum_1_reg_n_0_[3]\,
      I3 => \s1_spk_accum_1_reg_n_0_[1]\,
      I4 => \s1_spk_accum_1_reg_n_0_[0]\,
      I5 => \s1_spk_accum_1_reg_n_0_[2]\,
      O => s1_spk_accum_1(3)
    );
\s1_spk_accum_1[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2888888888888888"
    )
        port map (
      I0 => \s1_spk_accum_1[7]_i_5_n_0\,
      I1 => \s1_spk_accum_1_reg_n_0_[4]\,
      I2 => \s1_spk_accum_1_reg_n_0_[2]\,
      I3 => \s1_spk_accum_1_reg_n_0_[0]\,
      I4 => \s1_spk_accum_1_reg_n_0_[1]\,
      I5 => \s1_spk_accum_1_reg_n_0_[3]\,
      O => s1_spk_accum_1(4)
    );
\s1_spk_accum_1[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04404040"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(1),
      I2 => \s1_spk_accum_1_reg_n_0_[5]\,
      I3 => \s1_spk_accum_1[7]_i_6_n_0\,
      I4 => \s1_spk_accum_1_reg_n_0_[4]\,
      O => s1_spk_accum_1(5)
    );
\s1_spk_accum_1[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0440404040404040"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(1),
      I2 => \s1_spk_accum_1_reg_n_0_[6]\,
      I3 => \s1_spk_accum_1_reg_n_0_[5]\,
      I4 => \s1_spk_accum_1_reg_n_0_[4]\,
      I5 => \s1_spk_accum_1[7]_i_6_n_0\,
      O => s1_spk_accum_1(6)
    );
\s1_spk_accum_1[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFEEEEEEEEE"
    )
        port map (
      I0 => \s1_spk_accum_1[7]_i_3_n_0\,
      I1 => \s1_spk_accum_1[7]_i_4_n_0\,
      I2 => \rr_features_reg[2]\(7),
      I3 => \rr_features_reg[2]\(5),
      I4 => \rr_features_reg[2]\(6),
      I5 => \current_t[3]_i_3_n_0\,
      O => \s1_spk_accum_1[7]_i_1_n_0\
    );
\s1_spk_accum_1[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2888888888888888"
    )
        port map (
      I0 => \s1_spk_accum_1[7]_i_5_n_0\,
      I1 => \s1_spk_accum_1_reg_n_0_[7]\,
      I2 => \s1_spk_accum_1_reg_n_0_[4]\,
      I3 => \s1_spk_accum_1_reg_n_0_[5]\,
      I4 => \s1_spk_accum_1_reg_n_0_[6]\,
      I5 => \s1_spk_accum_1[7]_i_6_n_0\,
      O => s1_spk_accum_1(7)
    );
\s1_spk_accum_1[7]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8A8AAAAAAAA2A2A2"
    )
        port map (
      I0 => \current_t[3]_i_3_n_0\,
      I1 => \rr_features_reg[2]\(4),
      I2 => \rr_features_reg[2]\(3),
      I3 => \rr_features_reg[2]\(0),
      I4 => \rr_features_reg[2]\(1),
      I5 => \rr_features_reg[2]\(2),
      O => \s1_spk_accum_1[7]_i_3_n_0\
    );
\s1_spk_accum_1[7]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(0),
      I2 => \state__0\(1),
      O => \s1_spk_accum_1[7]_i_4_n_0\
    );
\s1_spk_accum_1[7]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \state__0\(1),
      I1 => \state__0\(2),
      O => \s1_spk_accum_1[7]_i_5_n_0\
    );
\s1_spk_accum_1[7]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \s1_spk_accum_1_reg_n_0_[2]\,
      I1 => \s1_spk_accum_1_reg_n_0_[0]\,
      I2 => \s1_spk_accum_1_reg_n_0_[1]\,
      I3 => \s1_spk_accum_1_reg_n_0_[3]\,
      O => \s1_spk_accum_1[7]_i_6_n_0\
    );
\s1_spk_accum_1_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \s1_spk_accum_1[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => s1_spk_accum_1(0),
      Q => \s1_spk_accum_1_reg_n_0_[0]\
    );
\s1_spk_accum_1_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \s1_spk_accum_1[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => s1_spk_accum_1(1),
      Q => \s1_spk_accum_1_reg_n_0_[1]\
    );
\s1_spk_accum_1_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \s1_spk_accum_1[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => s1_spk_accum_1(2),
      Q => \s1_spk_accum_1_reg_n_0_[2]\
    );
\s1_spk_accum_1_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \s1_spk_accum_1[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => s1_spk_accum_1(3),
      Q => \s1_spk_accum_1_reg_n_0_[3]\
    );
\s1_spk_accum_1_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \s1_spk_accum_1[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => s1_spk_accum_1(4),
      Q => \s1_spk_accum_1_reg_n_0_[4]\
    );
\s1_spk_accum_1_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \s1_spk_accum_1[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => s1_spk_accum_1(5),
      Q => \s1_spk_accum_1_reg_n_0_[5]\
    );
\s1_spk_accum_1_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \s1_spk_accum_1[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => s1_spk_accum_1(6),
      Q => \s1_spk_accum_1_reg_n_0_[6]\
    );
\s1_spk_accum_1_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \s1_spk_accum_1[7]_i_1_n_0\,
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => s1_spk_accum_1(7),
      Q => \s1_spk_accum_1_reg_n_0_[7]\
    );
s_axis_tready_INST_0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(0),
      I2 => \state__0\(1),
      O => s_axis_tready
    );
\stage1_pred[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04FF0400"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(0),
      I2 => \final_class_id1_inferred__1/i__carry_n_0\,
      I3 => \final_class_id[1]_i_4_n_0\,
      I4 => \stage1_pred_reg_n_0_[0]\,
      O => \stage1_pred[0]_i_1_n_0\
    );
\stage1_pred_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \m_axis_tdata[7]_i_2_n_0\,
      D => \stage1_pred[0]_i_1_n_0\,
      Q => \stage1_pred_reg_n_0_[0]\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity ssan_pynqz2_bd_ssan_accelerator_top_0_0 is
  port (
    clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    s_axis_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_tvalid : in STD_LOGIC;
    s_axis_tready : out STD_LOGIC;
    s_axis_tlast : in STD_LOGIC;
    m_axis_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_tvalid : out STD_LOGIC;
    m_axis_tready : in STD_LOGIC;
    m_axis_tlast : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of ssan_pynqz2_bd_ssan_accelerator_top_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of ssan_pynqz2_bd_ssan_accelerator_top_0_0 : entity is "ssan_pynqz2_bd_ssan_accelerator_top_0_0,ssan_accelerator_top,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of ssan_pynqz2_bd_ssan_accelerator_top_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of ssan_pynqz2_bd_ssan_accelerator_top_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of ssan_pynqz2_bd_ssan_accelerator_top_0_0 : entity is "ssan_accelerator_top,Vivado 2018.2";
end ssan_pynqz2_bd_ssan_accelerator_top_0_0;

architecture STRUCTURE of ssan_pynqz2_bd_ssan_accelerator_top_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^m_axis_tdata\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \^m_axis_tlast\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF m_axis:s_axis, FREQ_HZ 100000000, PHASE 0.000, CLK_DOMAIN ssan_pynqz2_bd_processing_system7_0_0_FCLK_CLK0";
  attribute X_INTERFACE_INFO of m_axis_tlast : signal is "xilinx.com:interface:axis:1.0 m_axis TLAST";
  attribute X_INTERFACE_PARAMETER of m_axis_tlast : signal is "XIL_INTERFACENAME m_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.000, CLK_DOMAIN ssan_pynqz2_bd_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef";
  attribute X_INTERFACE_INFO of m_axis_tready : signal is "xilinx.com:interface:axis:1.0 m_axis TREADY";
  attribute X_INTERFACE_INFO of m_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 m_axis TVALID";
  attribute X_INTERFACE_INFO of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute X_INTERFACE_PARAMETER of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW";
  attribute X_INTERFACE_INFO of s_axis_tlast : signal is "xilinx.com:interface:axis:1.0 s_axis TLAST";
  attribute X_INTERFACE_PARAMETER of s_axis_tlast : signal is "XIL_INTERFACENAME s_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.000, CLK_DOMAIN ssan_pynqz2_bd_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef";
  attribute X_INTERFACE_INFO of s_axis_tready : signal is "xilinx.com:interface:axis:1.0 s_axis TREADY";
  attribute X_INTERFACE_INFO of s_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 s_axis TVALID";
  attribute X_INTERFACE_INFO of m_axis_tdata : signal is "xilinx.com:interface:axis:1.0 m_axis TDATA";
  attribute X_INTERFACE_INFO of s_axis_tdata : signal is "xilinx.com:interface:axis:1.0 s_axis TDATA";
begin
  m_axis_tdata(31) <= \<const0>\;
  m_axis_tdata(30) <= \<const0>\;
  m_axis_tdata(29) <= \<const0>\;
  m_axis_tdata(28) <= \<const0>\;
  m_axis_tdata(27) <= \<const0>\;
  m_axis_tdata(26) <= \<const0>\;
  m_axis_tdata(25) <= \<const0>\;
  m_axis_tdata(24) <= \<const0>\;
  m_axis_tdata(23) <= \<const0>\;
  m_axis_tdata(22) <= \<const0>\;
  m_axis_tdata(21) <= \<const0>\;
  m_axis_tdata(20) <= \<const0>\;
  m_axis_tdata(19) <= \<const0>\;
  m_axis_tdata(18) <= \<const0>\;
  m_axis_tdata(17) <= \<const0>\;
  m_axis_tdata(16) <= \<const0>\;
  m_axis_tdata(15) <= \<const0>\;
  m_axis_tdata(14) <= \<const0>\;
  m_axis_tdata(13) <= \<const0>\;
  m_axis_tdata(12) <= \<const0>\;
  m_axis_tdata(11) <= \<const0>\;
  m_axis_tdata(10) <= \<const0>\;
  m_axis_tdata(9) <= \<const0>\;
  m_axis_tdata(8) <= \<const0>\;
  m_axis_tdata(7 downto 4) <= \^m_axis_tdata\(7 downto 4);
  m_axis_tdata(3) <= \<const0>\;
  m_axis_tdata(2 downto 0) <= \^m_axis_tdata\(2 downto 0);
  m_axis_tlast <= \^m_axis_tlast\;
  m_axis_tvalid <= \^m_axis_tlast\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.ssan_pynqz2_bd_ssan_accelerator_top_0_0_ssan_accelerator_top
     port map (
      clk => clk,
      m_axis_tdata(6 downto 3) => \^m_axis_tdata\(7 downto 4),
      m_axis_tdata(2 downto 0) => \^m_axis_tdata\(2 downto 0),
      m_axis_tlast => \^m_axis_tlast\,
      m_axis_tready => m_axis_tready,
      rst_n => rst_n,
      s_axis_tdata(7 downto 0) => s_axis_tdata(7 downto 0),
      s_axis_tlast => s_axis_tlast,
      s_axis_tready => s_axis_tready,
      s_axis_tvalid => s_axis_tvalid
    );
end STRUCTURE;
