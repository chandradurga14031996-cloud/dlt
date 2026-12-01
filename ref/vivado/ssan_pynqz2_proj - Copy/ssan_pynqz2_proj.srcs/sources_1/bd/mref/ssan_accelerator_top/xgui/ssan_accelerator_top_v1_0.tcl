# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "CONV1_CH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "CONV2_CH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "EARLY_EXIT_T" -parent ${Page_0}
  ipgui::add_param $IPINST -name "FUSED_DIM" -parent ${Page_0}
  ipgui::add_param $IPINST -name "HEX_WEIGHT_FILE" -parent ${Page_0}
  ipgui::add_param $IPINST -name "INPUT_DIM" -parent ${Page_0}
  ipgui::add_param $IPINST -name "NUM_TIMESTEPS" -parent ${Page_0}
  ipgui::add_param $IPINST -name "RR_FEAT_DIM" -parent ${Page_0}
  ipgui::add_param $IPINST -name "WAVEFORM_LEN" -parent ${Page_0}


}

proc update_PARAM_VALUE.CONV1_CH { PARAM_VALUE.CONV1_CH } {
	# Procedure called to update CONV1_CH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.CONV1_CH { PARAM_VALUE.CONV1_CH } {
	# Procedure called to validate CONV1_CH
	return true
}

proc update_PARAM_VALUE.CONV2_CH { PARAM_VALUE.CONV2_CH } {
	# Procedure called to update CONV2_CH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.CONV2_CH { PARAM_VALUE.CONV2_CH } {
	# Procedure called to validate CONV2_CH
	return true
}

proc update_PARAM_VALUE.EARLY_EXIT_T { PARAM_VALUE.EARLY_EXIT_T } {
	# Procedure called to update EARLY_EXIT_T when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.EARLY_EXIT_T { PARAM_VALUE.EARLY_EXIT_T } {
	# Procedure called to validate EARLY_EXIT_T
	return true
}

proc update_PARAM_VALUE.FUSED_DIM { PARAM_VALUE.FUSED_DIM } {
	# Procedure called to update FUSED_DIM when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.FUSED_DIM { PARAM_VALUE.FUSED_DIM } {
	# Procedure called to validate FUSED_DIM
	return true
}

proc update_PARAM_VALUE.HEX_WEIGHT_FILE { PARAM_VALUE.HEX_WEIGHT_FILE } {
	# Procedure called to update HEX_WEIGHT_FILE when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.HEX_WEIGHT_FILE { PARAM_VALUE.HEX_WEIGHT_FILE } {
	# Procedure called to validate HEX_WEIGHT_FILE
	return true
}

proc update_PARAM_VALUE.INPUT_DIM { PARAM_VALUE.INPUT_DIM } {
	# Procedure called to update INPUT_DIM when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.INPUT_DIM { PARAM_VALUE.INPUT_DIM } {
	# Procedure called to validate INPUT_DIM
	return true
}

proc update_PARAM_VALUE.NUM_TIMESTEPS { PARAM_VALUE.NUM_TIMESTEPS } {
	# Procedure called to update NUM_TIMESTEPS when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.NUM_TIMESTEPS { PARAM_VALUE.NUM_TIMESTEPS } {
	# Procedure called to validate NUM_TIMESTEPS
	return true
}

proc update_PARAM_VALUE.RR_FEAT_DIM { PARAM_VALUE.RR_FEAT_DIM } {
	# Procedure called to update RR_FEAT_DIM when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.RR_FEAT_DIM { PARAM_VALUE.RR_FEAT_DIM } {
	# Procedure called to validate RR_FEAT_DIM
	return true
}

proc update_PARAM_VALUE.WAVEFORM_LEN { PARAM_VALUE.WAVEFORM_LEN } {
	# Procedure called to update WAVEFORM_LEN when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.WAVEFORM_LEN { PARAM_VALUE.WAVEFORM_LEN } {
	# Procedure called to validate WAVEFORM_LEN
	return true
}


proc update_MODELPARAM_VALUE.WAVEFORM_LEN { MODELPARAM_VALUE.WAVEFORM_LEN PARAM_VALUE.WAVEFORM_LEN } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.WAVEFORM_LEN}] ${MODELPARAM_VALUE.WAVEFORM_LEN}
}

proc update_MODELPARAM_VALUE.RR_FEAT_DIM { MODELPARAM_VALUE.RR_FEAT_DIM PARAM_VALUE.RR_FEAT_DIM } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.RR_FEAT_DIM}] ${MODELPARAM_VALUE.RR_FEAT_DIM}
}

proc update_MODELPARAM_VALUE.INPUT_DIM { MODELPARAM_VALUE.INPUT_DIM PARAM_VALUE.INPUT_DIM } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.INPUT_DIM}] ${MODELPARAM_VALUE.INPUT_DIM}
}

proc update_MODELPARAM_VALUE.CONV1_CH { MODELPARAM_VALUE.CONV1_CH PARAM_VALUE.CONV1_CH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.CONV1_CH}] ${MODELPARAM_VALUE.CONV1_CH}
}

proc update_MODELPARAM_VALUE.CONV2_CH { MODELPARAM_VALUE.CONV2_CH PARAM_VALUE.CONV2_CH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.CONV2_CH}] ${MODELPARAM_VALUE.CONV2_CH}
}

proc update_MODELPARAM_VALUE.FUSED_DIM { MODELPARAM_VALUE.FUSED_DIM PARAM_VALUE.FUSED_DIM } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.FUSED_DIM}] ${MODELPARAM_VALUE.FUSED_DIM}
}

proc update_MODELPARAM_VALUE.NUM_TIMESTEPS { MODELPARAM_VALUE.NUM_TIMESTEPS PARAM_VALUE.NUM_TIMESTEPS } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.NUM_TIMESTEPS}] ${MODELPARAM_VALUE.NUM_TIMESTEPS}
}

proc update_MODELPARAM_VALUE.EARLY_EXIT_T { MODELPARAM_VALUE.EARLY_EXIT_T PARAM_VALUE.EARLY_EXIT_T } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.EARLY_EXIT_T}] ${MODELPARAM_VALUE.EARLY_EXIT_T}
}

proc update_MODELPARAM_VALUE.HEX_WEIGHT_FILE { MODELPARAM_VALUE.HEX_WEIGHT_FILE PARAM_VALUE.HEX_WEIGHT_FILE } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.HEX_WEIGHT_FILE}] ${MODELPARAM_VALUE.HEX_WEIGHT_FILE}
}

