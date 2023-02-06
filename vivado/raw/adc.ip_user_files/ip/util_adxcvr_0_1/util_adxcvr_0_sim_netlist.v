// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Sat Dec 24 22:17:59 2022
// Host        : Leif-I7 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top util_adxcvr_0 -prefix
//               util_adxcvr_0_ util_adxcvr_0_sim_netlist.v
// Design      : util_adxcvr_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7k325tffg900-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* A_TXDIFFCTRL = "16'b0000000000010110" *) (* CH_HSPMUX = "16'b0000000000000000" *) (* CPLL_CFG0 = "16'b0000000111111010" *) 
(* CPLL_CFG1 = "16'b0000000000100011" *) (* CPLL_CFG2 = "16'b0000000000000010" *) (* CPLL_CFG3 = "16'b0000000000000000" *) 
(* CPLL_FBDIV = "2" *) (* CPLL_FBDIV_4_5 = "5" *) (* NUM_OF_LANES = "4" *) 
(* POR_CFG = "16'b0000000000000110" *) (* PPF0_CFG = "16'b0000011000000000" *) (* PREIQ_FREQ_BST = "0" *) 
(* QPLL_CFG = "27'b000011010000000000111000001" *) (* QPLL_CFG0 = "16'b0011001100011100" *) (* QPLL_CFG1 = "16'b1101000000111000" *) 
(* QPLL_CFG1_G3 = "16'b1101000000111000" *) (* QPLL_CFG2 = "16'b0000111111000000" *) (* QPLL_CFG2_G3 = "16'b0000111111000000" *) 
(* QPLL_CFG3 = "16'b0000000100100000" *) (* QPLL_CFG4 = "16'b0000000000000011" *) (* QPLL_CP = "16'b0000000001111111" *) 
(* QPLL_CP_G3 = "16'b0000000000011111" *) (* QPLL_FBDIV = "10'b0000110000" *) (* QPLL_FBDIV_RATIO = "1" *) 
(* QPLL_LPF = "16'b0000000100110111" *) (* QPLL_REFCLK_DIV = "1" *) (* RTX_BUF_CML_CTRL = "3'b000" *) 
(* RXCDR_CFG0 = "16'b0000000000000010" *) (* RXCDR_CFG2 = "16'b0000001001101001" *) (* RXCDR_CFG2_GEN2 = "10'b1001100101" *) 
(* RXCDR_CFG2_GEN4 = "16'b0000000010110100" *) (* RXCDR_CFG3 = "16'b0000000000010010" *) (* RXCDR_CFG3_GEN2 = "6'b011010" *) 
(* RXCDR_CFG3_GEN3 = "16'b0000000000010010" *) (* RXCDR_CFG3_GEN4 = "16'b0000000000100100" *) (* RXPI_CFG0 = "16'b0000000000000000" *) 
(* RXPI_CFG1 = "16'b0000000000000000" *) (* RX_CDR_CFG = "73'b0000010110000000000000000001000111111111100010000010000000000000000100000" *) (* RX_CLK25_DIV = "20" *) 
(* RX_DFE_LPM_CFG = "16'b0000000100000100" *) (* RX_LANE_INVERT = "0" *) (* RX_NUM_OF_LANES = "4" *) 
(* RX_OUT_DIV = "1" *) (* RX_PMA_CFG = "1994880" *) (* RX_WIDEMODE_CDR = "2'b00" *) 
(* RX_XMODE_SEL = "1'b1" *) (* TXDRV_FREQBAND = "0" *) (* TXFE_CFG1 = "16'b0110110000000000" *) 
(* TXFE_CFG2 = "16'b0110110000000000" *) (* TXFE_CFG3 = "16'b0110110000000000" *) (* TXPI_CFG = "16'b0000000001010100" *) 
(* TXPI_CFG0 = "16'b0000001100000000" *) (* TXPI_CFG1 = "16'b0001000000000000" *) (* TX_CLK25_DIV = "20" *) 
(* TX_LANE_INVERT = "0" *) (* TX_NUM_OF_LANES = "4" *) (* TX_OUT_DIV = "1" *) 
(* TX_PI_BIASSET = "16'b0000000000000001" *) (* XCVR_TYPE = "2" *) 
module util_adxcvr_0_util_adxcvr
   (up_rstn,
    up_clk,
    qpll_ref_clk_0,
    up_qpll_rst_0,
    cpll_ref_clk_0,
    up_cpll_rst_0,
    rx_0_p,
    rx_0_n,
    rx_out_clk_0,
    rx_clk_0,
    rx_charisk_0,
    rx_disperr_0,
    rx_notintable_0,
    rx_data_0,
    rx_calign_0,
    tx_0_p,
    tx_0_n,
    tx_out_clk_0,
    tx_clk_0,
    tx_charisk_0,
    tx_data_0,
    up_cm_enb_0,
    up_cm_addr_0,
    up_cm_wr_0,
    up_cm_wdata_0,
    up_cm_rdata_0,
    up_cm_ready_0,
    up_es_enb_0,
    up_es_addr_0,
    up_es_wr_0,
    up_es_wdata_0,
    up_es_rdata_0,
    up_es_ready_0,
    up_es_reset_0,
    up_rx_pll_locked_0,
    up_rx_rst_0,
    up_rx_user_ready_0,
    up_rx_rst_done_0,
    up_rx_lpm_dfe_n_0,
    up_rx_rate_0,
    up_rx_sys_clk_sel_0,
    up_rx_out_clk_sel_0,
    up_rx_enb_0,
    up_rx_addr_0,
    up_rx_wr_0,
    up_rx_wdata_0,
    up_rx_rdata_0,
    up_rx_ready_0,
    up_tx_pll_locked_0,
    up_tx_rst_0,
    up_tx_user_ready_0,
    up_tx_rst_done_0,
    up_tx_lpm_dfe_n_0,
    up_tx_rate_0,
    up_tx_sys_clk_sel_0,
    up_tx_out_clk_sel_0,
    up_tx_diffctrl_0,
    up_tx_postcursor_0,
    up_tx_precursor_0,
    up_tx_enb_0,
    up_tx_addr_0,
    up_tx_wr_0,
    up_tx_wdata_0,
    up_tx_rdata_0,
    up_tx_ready_0,
    cpll_ref_clk_1,
    up_cpll_rst_1,
    rx_1_p,
    rx_1_n,
    rx_out_clk_1,
    rx_clk_1,
    rx_charisk_1,
    rx_disperr_1,
    rx_notintable_1,
    rx_data_1,
    rx_calign_1,
    tx_1_p,
    tx_1_n,
    tx_out_clk_1,
    tx_clk_1,
    tx_charisk_1,
    tx_data_1,
    up_es_enb_1,
    up_es_addr_1,
    up_es_wr_1,
    up_es_wdata_1,
    up_es_rdata_1,
    up_es_ready_1,
    up_es_reset_1,
    up_rx_pll_locked_1,
    up_rx_rst_1,
    up_rx_user_ready_1,
    up_rx_rst_done_1,
    up_rx_lpm_dfe_n_1,
    up_rx_rate_1,
    up_rx_sys_clk_sel_1,
    up_rx_out_clk_sel_1,
    up_rx_enb_1,
    up_rx_addr_1,
    up_rx_wr_1,
    up_rx_wdata_1,
    up_rx_rdata_1,
    up_rx_ready_1,
    up_tx_pll_locked_1,
    up_tx_rst_1,
    up_tx_user_ready_1,
    up_tx_rst_done_1,
    up_tx_lpm_dfe_n_1,
    up_tx_rate_1,
    up_tx_sys_clk_sel_1,
    up_tx_out_clk_sel_1,
    up_tx_diffctrl_1,
    up_tx_postcursor_1,
    up_tx_precursor_1,
    up_tx_enb_1,
    up_tx_addr_1,
    up_tx_wr_1,
    up_tx_wdata_1,
    up_tx_rdata_1,
    up_tx_ready_1,
    cpll_ref_clk_2,
    up_cpll_rst_2,
    rx_2_p,
    rx_2_n,
    rx_out_clk_2,
    rx_clk_2,
    rx_charisk_2,
    rx_disperr_2,
    rx_notintable_2,
    rx_data_2,
    rx_calign_2,
    tx_2_p,
    tx_2_n,
    tx_out_clk_2,
    tx_clk_2,
    tx_charisk_2,
    tx_data_2,
    up_es_enb_2,
    up_es_addr_2,
    up_es_wr_2,
    up_es_wdata_2,
    up_es_rdata_2,
    up_es_ready_2,
    up_es_reset_2,
    up_rx_pll_locked_2,
    up_rx_rst_2,
    up_rx_user_ready_2,
    up_rx_rst_done_2,
    up_rx_lpm_dfe_n_2,
    up_rx_rate_2,
    up_rx_sys_clk_sel_2,
    up_rx_out_clk_sel_2,
    up_rx_enb_2,
    up_rx_addr_2,
    up_rx_wr_2,
    up_rx_wdata_2,
    up_rx_rdata_2,
    up_rx_ready_2,
    up_tx_pll_locked_2,
    up_tx_rst_2,
    up_tx_user_ready_2,
    up_tx_rst_done_2,
    up_tx_lpm_dfe_n_2,
    up_tx_rate_2,
    up_tx_sys_clk_sel_2,
    up_tx_out_clk_sel_2,
    up_tx_diffctrl_2,
    up_tx_postcursor_2,
    up_tx_precursor_2,
    up_tx_enb_2,
    up_tx_addr_2,
    up_tx_wr_2,
    up_tx_wdata_2,
    up_tx_rdata_2,
    up_tx_ready_2,
    cpll_ref_clk_3,
    up_cpll_rst_3,
    rx_3_p,
    rx_3_n,
    rx_out_clk_3,
    rx_clk_3,
    rx_charisk_3,
    rx_disperr_3,
    rx_notintable_3,
    rx_data_3,
    rx_calign_3,
    tx_3_p,
    tx_3_n,
    tx_out_clk_3,
    tx_clk_3,
    tx_charisk_3,
    tx_data_3,
    up_es_enb_3,
    up_es_addr_3,
    up_es_wr_3,
    up_es_wdata_3,
    up_es_rdata_3,
    up_es_ready_3,
    up_es_reset_3,
    up_rx_pll_locked_3,
    up_rx_rst_3,
    up_rx_user_ready_3,
    up_rx_rst_done_3,
    up_rx_lpm_dfe_n_3,
    up_rx_rate_3,
    up_rx_sys_clk_sel_3,
    up_rx_out_clk_sel_3,
    up_rx_enb_3,
    up_rx_addr_3,
    up_rx_wr_3,
    up_rx_wdata_3,
    up_rx_rdata_3,
    up_rx_ready_3,
    up_tx_pll_locked_3,
    up_tx_rst_3,
    up_tx_user_ready_3,
    up_tx_rst_done_3,
    up_tx_lpm_dfe_n_3,
    up_tx_rate_3,
    up_tx_sys_clk_sel_3,
    up_tx_out_clk_sel_3,
    up_tx_diffctrl_3,
    up_tx_postcursor_3,
    up_tx_precursor_3,
    up_tx_enb_3,
    up_tx_addr_3,
    up_tx_wr_3,
    up_tx_wdata_3,
    up_tx_rdata_3,
    up_tx_ready_3,
    qpll_ref_clk_4,
    up_qpll_rst_4,
    cpll_ref_clk_4,
    up_cpll_rst_4,
    rx_4_p,
    rx_4_n,
    rx_out_clk_4,
    rx_clk_4,
    rx_charisk_4,
    rx_disperr_4,
    rx_notintable_4,
    rx_data_4,
    rx_calign_4,
    tx_4_p,
    tx_4_n,
    tx_out_clk_4,
    tx_clk_4,
    tx_charisk_4,
    tx_data_4,
    up_cm_enb_4,
    up_cm_addr_4,
    up_cm_wr_4,
    up_cm_wdata_4,
    up_cm_rdata_4,
    up_cm_ready_4,
    up_es_enb_4,
    up_es_addr_4,
    up_es_wr_4,
    up_es_wdata_4,
    up_es_rdata_4,
    up_es_ready_4,
    up_es_reset_4,
    up_rx_pll_locked_4,
    up_rx_rst_4,
    up_rx_user_ready_4,
    up_rx_rst_done_4,
    up_rx_lpm_dfe_n_4,
    up_rx_rate_4,
    up_rx_sys_clk_sel_4,
    up_rx_out_clk_sel_4,
    up_rx_enb_4,
    up_rx_addr_4,
    up_rx_wr_4,
    up_rx_wdata_4,
    up_rx_rdata_4,
    up_rx_ready_4,
    up_tx_pll_locked_4,
    up_tx_rst_4,
    up_tx_user_ready_4,
    up_tx_rst_done_4,
    up_tx_lpm_dfe_n_4,
    up_tx_rate_4,
    up_tx_sys_clk_sel_4,
    up_tx_out_clk_sel_4,
    up_tx_diffctrl_4,
    up_tx_postcursor_4,
    up_tx_precursor_4,
    up_tx_enb_4,
    up_tx_addr_4,
    up_tx_wr_4,
    up_tx_wdata_4,
    up_tx_rdata_4,
    up_tx_ready_4,
    cpll_ref_clk_5,
    up_cpll_rst_5,
    rx_5_p,
    rx_5_n,
    rx_out_clk_5,
    rx_clk_5,
    rx_charisk_5,
    rx_disperr_5,
    rx_notintable_5,
    rx_data_5,
    rx_calign_5,
    tx_5_p,
    tx_5_n,
    tx_out_clk_5,
    tx_clk_5,
    tx_charisk_5,
    tx_data_5,
    up_es_enb_5,
    up_es_addr_5,
    up_es_wr_5,
    up_es_wdata_5,
    up_es_rdata_5,
    up_es_ready_5,
    up_es_reset_5,
    up_rx_pll_locked_5,
    up_rx_rst_5,
    up_rx_user_ready_5,
    up_rx_rst_done_5,
    up_rx_lpm_dfe_n_5,
    up_rx_rate_5,
    up_rx_sys_clk_sel_5,
    up_rx_out_clk_sel_5,
    up_rx_enb_5,
    up_rx_addr_5,
    up_rx_wr_5,
    up_rx_wdata_5,
    up_rx_rdata_5,
    up_rx_ready_5,
    up_tx_pll_locked_5,
    up_tx_rst_5,
    up_tx_user_ready_5,
    up_tx_rst_done_5,
    up_tx_lpm_dfe_n_5,
    up_tx_rate_5,
    up_tx_sys_clk_sel_5,
    up_tx_out_clk_sel_5,
    up_tx_diffctrl_5,
    up_tx_postcursor_5,
    up_tx_precursor_5,
    up_tx_enb_5,
    up_tx_addr_5,
    up_tx_wr_5,
    up_tx_wdata_5,
    up_tx_rdata_5,
    up_tx_ready_5,
    cpll_ref_clk_6,
    up_cpll_rst_6,
    rx_6_p,
    rx_6_n,
    rx_out_clk_6,
    rx_clk_6,
    rx_charisk_6,
    rx_disperr_6,
    rx_notintable_6,
    rx_data_6,
    rx_calign_6,
    tx_6_p,
    tx_6_n,
    tx_out_clk_6,
    tx_clk_6,
    tx_charisk_6,
    tx_data_6,
    up_es_enb_6,
    up_es_addr_6,
    up_es_wr_6,
    up_es_wdata_6,
    up_es_rdata_6,
    up_es_ready_6,
    up_es_reset_6,
    up_rx_pll_locked_6,
    up_rx_rst_6,
    up_rx_user_ready_6,
    up_rx_rst_done_6,
    up_rx_lpm_dfe_n_6,
    up_rx_rate_6,
    up_rx_sys_clk_sel_6,
    up_rx_out_clk_sel_6,
    up_rx_enb_6,
    up_rx_addr_6,
    up_rx_wr_6,
    up_rx_wdata_6,
    up_rx_rdata_6,
    up_rx_ready_6,
    up_tx_pll_locked_6,
    up_tx_rst_6,
    up_tx_user_ready_6,
    up_tx_rst_done_6,
    up_tx_lpm_dfe_n_6,
    up_tx_rate_6,
    up_tx_sys_clk_sel_6,
    up_tx_out_clk_sel_6,
    up_tx_diffctrl_6,
    up_tx_postcursor_6,
    up_tx_precursor_6,
    up_tx_enb_6,
    up_tx_addr_6,
    up_tx_wr_6,
    up_tx_wdata_6,
    up_tx_rdata_6,
    up_tx_ready_6,
    cpll_ref_clk_7,
    up_cpll_rst_7,
    rx_7_p,
    rx_7_n,
    rx_out_clk_7,
    rx_clk_7,
    rx_charisk_7,
    rx_disperr_7,
    rx_notintable_7,
    rx_data_7,
    rx_calign_7,
    tx_7_p,
    tx_7_n,
    tx_out_clk_7,
    tx_clk_7,
    tx_charisk_7,
    tx_data_7,
    up_es_enb_7,
    up_es_addr_7,
    up_es_wr_7,
    up_es_wdata_7,
    up_es_rdata_7,
    up_es_ready_7,
    up_es_reset_7,
    up_rx_pll_locked_7,
    up_rx_rst_7,
    up_rx_user_ready_7,
    up_rx_rst_done_7,
    up_rx_lpm_dfe_n_7,
    up_rx_rate_7,
    up_rx_sys_clk_sel_7,
    up_rx_out_clk_sel_7,
    up_rx_enb_7,
    up_rx_addr_7,
    up_rx_wr_7,
    up_rx_wdata_7,
    up_rx_rdata_7,
    up_rx_ready_7,
    up_tx_pll_locked_7,
    up_tx_rst_7,
    up_tx_user_ready_7,
    up_tx_rst_done_7,
    up_tx_lpm_dfe_n_7,
    up_tx_rate_7,
    up_tx_sys_clk_sel_7,
    up_tx_out_clk_sel_7,
    up_tx_diffctrl_7,
    up_tx_postcursor_7,
    up_tx_precursor_7,
    up_tx_enb_7,
    up_tx_addr_7,
    up_tx_wr_7,
    up_tx_wdata_7,
    up_tx_rdata_7,
    up_tx_ready_7,
    qpll_ref_clk_8,
    up_qpll_rst_8,
    cpll_ref_clk_8,
    up_cpll_rst_8,
    rx_8_p,
    rx_8_n,
    rx_out_clk_8,
    rx_clk_8,
    rx_charisk_8,
    rx_disperr_8,
    rx_notintable_8,
    rx_data_8,
    rx_calign_8,
    tx_8_p,
    tx_8_n,
    tx_out_clk_8,
    tx_clk_8,
    tx_charisk_8,
    tx_data_8,
    up_cm_enb_8,
    up_cm_addr_8,
    up_cm_wr_8,
    up_cm_wdata_8,
    up_cm_rdata_8,
    up_cm_ready_8,
    up_es_enb_8,
    up_es_addr_8,
    up_es_wr_8,
    up_es_wdata_8,
    up_es_rdata_8,
    up_es_ready_8,
    up_es_reset_8,
    up_rx_pll_locked_8,
    up_rx_rst_8,
    up_rx_user_ready_8,
    up_rx_rst_done_8,
    up_rx_lpm_dfe_n_8,
    up_rx_rate_8,
    up_rx_sys_clk_sel_8,
    up_rx_out_clk_sel_8,
    up_rx_enb_8,
    up_rx_addr_8,
    up_rx_wr_8,
    up_rx_wdata_8,
    up_rx_rdata_8,
    up_rx_ready_8,
    up_tx_pll_locked_8,
    up_tx_rst_8,
    up_tx_user_ready_8,
    up_tx_rst_done_8,
    up_tx_lpm_dfe_n_8,
    up_tx_rate_8,
    up_tx_sys_clk_sel_8,
    up_tx_out_clk_sel_8,
    up_tx_diffctrl_8,
    up_tx_postcursor_8,
    up_tx_precursor_8,
    up_tx_enb_8,
    up_tx_addr_8,
    up_tx_wr_8,
    up_tx_wdata_8,
    up_tx_rdata_8,
    up_tx_ready_8,
    cpll_ref_clk_9,
    up_cpll_rst_9,
    rx_9_p,
    rx_9_n,
    rx_out_clk_9,
    rx_clk_9,
    rx_charisk_9,
    rx_disperr_9,
    rx_notintable_9,
    rx_data_9,
    rx_calign_9,
    tx_9_p,
    tx_9_n,
    tx_out_clk_9,
    tx_clk_9,
    tx_charisk_9,
    tx_data_9,
    up_es_enb_9,
    up_es_addr_9,
    up_es_wr_9,
    up_es_wdata_9,
    up_es_rdata_9,
    up_es_ready_9,
    up_es_reset_9,
    up_rx_pll_locked_9,
    up_rx_rst_9,
    up_rx_user_ready_9,
    up_rx_rst_done_9,
    up_rx_lpm_dfe_n_9,
    up_rx_rate_9,
    up_rx_sys_clk_sel_9,
    up_rx_out_clk_sel_9,
    up_rx_enb_9,
    up_rx_addr_9,
    up_rx_wr_9,
    up_rx_wdata_9,
    up_rx_rdata_9,
    up_rx_ready_9,
    up_tx_pll_locked_9,
    up_tx_rst_9,
    up_tx_user_ready_9,
    up_tx_rst_done_9,
    up_tx_lpm_dfe_n_9,
    up_tx_rate_9,
    up_tx_sys_clk_sel_9,
    up_tx_out_clk_sel_9,
    up_tx_diffctrl_9,
    up_tx_postcursor_9,
    up_tx_precursor_9,
    up_tx_enb_9,
    up_tx_addr_9,
    up_tx_wr_9,
    up_tx_wdata_9,
    up_tx_rdata_9,
    up_tx_ready_9,
    cpll_ref_clk_10,
    up_cpll_rst_10,
    rx_10_p,
    rx_10_n,
    rx_out_clk_10,
    rx_clk_10,
    rx_charisk_10,
    rx_disperr_10,
    rx_notintable_10,
    rx_data_10,
    rx_calign_10,
    tx_10_p,
    tx_10_n,
    tx_out_clk_10,
    tx_clk_10,
    tx_charisk_10,
    tx_data_10,
    up_es_enb_10,
    up_es_addr_10,
    up_es_wr_10,
    up_es_wdata_10,
    up_es_rdata_10,
    up_es_ready_10,
    up_es_reset_10,
    up_rx_pll_locked_10,
    up_rx_rst_10,
    up_rx_user_ready_10,
    up_rx_rst_done_10,
    up_rx_lpm_dfe_n_10,
    up_rx_rate_10,
    up_rx_sys_clk_sel_10,
    up_rx_out_clk_sel_10,
    up_rx_enb_10,
    up_rx_addr_10,
    up_rx_wr_10,
    up_rx_wdata_10,
    up_rx_rdata_10,
    up_rx_ready_10,
    up_tx_pll_locked_10,
    up_tx_rst_10,
    up_tx_user_ready_10,
    up_tx_rst_done_10,
    up_tx_lpm_dfe_n_10,
    up_tx_rate_10,
    up_tx_sys_clk_sel_10,
    up_tx_out_clk_sel_10,
    up_tx_diffctrl_10,
    up_tx_postcursor_10,
    up_tx_precursor_10,
    up_tx_enb_10,
    up_tx_addr_10,
    up_tx_wr_10,
    up_tx_wdata_10,
    up_tx_rdata_10,
    up_tx_ready_10,
    cpll_ref_clk_11,
    up_cpll_rst_11,
    rx_11_p,
    rx_11_n,
    rx_out_clk_11,
    rx_clk_11,
    rx_charisk_11,
    rx_disperr_11,
    rx_notintable_11,
    rx_data_11,
    rx_calign_11,
    tx_11_p,
    tx_11_n,
    tx_out_clk_11,
    tx_clk_11,
    tx_charisk_11,
    tx_data_11,
    up_es_enb_11,
    up_es_addr_11,
    up_es_wr_11,
    up_es_wdata_11,
    up_es_rdata_11,
    up_es_ready_11,
    up_es_reset_11,
    up_rx_pll_locked_11,
    up_rx_rst_11,
    up_rx_user_ready_11,
    up_rx_rst_done_11,
    up_rx_lpm_dfe_n_11,
    up_rx_rate_11,
    up_rx_sys_clk_sel_11,
    up_rx_out_clk_sel_11,
    up_rx_enb_11,
    up_rx_addr_11,
    up_rx_wr_11,
    up_rx_wdata_11,
    up_rx_rdata_11,
    up_rx_ready_11,
    up_tx_pll_locked_11,
    up_tx_rst_11,
    up_tx_user_ready_11,
    up_tx_rst_done_11,
    up_tx_lpm_dfe_n_11,
    up_tx_rate_11,
    up_tx_sys_clk_sel_11,
    up_tx_out_clk_sel_11,
    up_tx_diffctrl_11,
    up_tx_postcursor_11,
    up_tx_precursor_11,
    up_tx_enb_11,
    up_tx_addr_11,
    up_tx_wr_11,
    up_tx_wdata_11,
    up_tx_rdata_11,
    up_tx_ready_11,
    qpll_ref_clk_12,
    up_qpll_rst_12,
    cpll_ref_clk_12,
    up_cpll_rst_12,
    rx_12_p,
    rx_12_n,
    rx_out_clk_12,
    rx_clk_12,
    rx_charisk_12,
    rx_disperr_12,
    rx_notintable_12,
    rx_data_12,
    rx_calign_12,
    tx_12_p,
    tx_12_n,
    tx_out_clk_12,
    tx_clk_12,
    tx_charisk_12,
    tx_data_12,
    up_cm_enb_12,
    up_cm_addr_12,
    up_cm_wr_12,
    up_cm_wdata_12,
    up_cm_rdata_12,
    up_cm_ready_12,
    up_es_enb_12,
    up_es_addr_12,
    up_es_wr_12,
    up_es_wdata_12,
    up_es_rdata_12,
    up_es_ready_12,
    up_es_reset_12,
    up_rx_pll_locked_12,
    up_rx_rst_12,
    up_rx_user_ready_12,
    up_rx_rst_done_12,
    up_rx_lpm_dfe_n_12,
    up_rx_rate_12,
    up_rx_sys_clk_sel_12,
    up_rx_out_clk_sel_12,
    up_rx_enb_12,
    up_rx_addr_12,
    up_rx_wr_12,
    up_rx_wdata_12,
    up_rx_rdata_12,
    up_rx_ready_12,
    up_tx_pll_locked_12,
    up_tx_rst_12,
    up_tx_user_ready_12,
    up_tx_rst_done_12,
    up_tx_lpm_dfe_n_12,
    up_tx_rate_12,
    up_tx_sys_clk_sel_12,
    up_tx_out_clk_sel_12,
    up_tx_diffctrl_12,
    up_tx_postcursor_12,
    up_tx_precursor_12,
    up_tx_enb_12,
    up_tx_addr_12,
    up_tx_wr_12,
    up_tx_wdata_12,
    up_tx_rdata_12,
    up_tx_ready_12,
    cpll_ref_clk_13,
    up_cpll_rst_13,
    rx_13_p,
    rx_13_n,
    rx_out_clk_13,
    rx_clk_13,
    rx_charisk_13,
    rx_disperr_13,
    rx_notintable_13,
    rx_data_13,
    rx_calign_13,
    tx_13_p,
    tx_13_n,
    tx_out_clk_13,
    tx_clk_13,
    tx_charisk_13,
    tx_data_13,
    up_es_enb_13,
    up_es_addr_13,
    up_es_wr_13,
    up_es_wdata_13,
    up_es_rdata_13,
    up_es_ready_13,
    up_es_reset_13,
    up_rx_pll_locked_13,
    up_rx_rst_13,
    up_rx_user_ready_13,
    up_rx_rst_done_13,
    up_rx_lpm_dfe_n_13,
    up_rx_rate_13,
    up_rx_sys_clk_sel_13,
    up_rx_out_clk_sel_13,
    up_rx_enb_13,
    up_rx_addr_13,
    up_rx_wr_13,
    up_rx_wdata_13,
    up_rx_rdata_13,
    up_rx_ready_13,
    up_tx_pll_locked_13,
    up_tx_rst_13,
    up_tx_user_ready_13,
    up_tx_rst_done_13,
    up_tx_lpm_dfe_n_13,
    up_tx_rate_13,
    up_tx_sys_clk_sel_13,
    up_tx_out_clk_sel_13,
    up_tx_diffctrl_13,
    up_tx_postcursor_13,
    up_tx_precursor_13,
    up_tx_enb_13,
    up_tx_addr_13,
    up_tx_wr_13,
    up_tx_wdata_13,
    up_tx_rdata_13,
    up_tx_ready_13,
    cpll_ref_clk_14,
    up_cpll_rst_14,
    rx_14_p,
    rx_14_n,
    rx_out_clk_14,
    rx_clk_14,
    rx_charisk_14,
    rx_disperr_14,
    rx_notintable_14,
    rx_data_14,
    rx_calign_14,
    tx_14_p,
    tx_14_n,
    tx_out_clk_14,
    tx_clk_14,
    tx_charisk_14,
    tx_data_14,
    up_es_enb_14,
    up_es_addr_14,
    up_es_wr_14,
    up_es_wdata_14,
    up_es_rdata_14,
    up_es_ready_14,
    up_es_reset_14,
    up_rx_pll_locked_14,
    up_rx_rst_14,
    up_rx_user_ready_14,
    up_rx_rst_done_14,
    up_rx_lpm_dfe_n_14,
    up_rx_rate_14,
    up_rx_sys_clk_sel_14,
    up_rx_out_clk_sel_14,
    up_rx_enb_14,
    up_rx_addr_14,
    up_rx_wr_14,
    up_rx_wdata_14,
    up_rx_rdata_14,
    up_rx_ready_14,
    up_tx_pll_locked_14,
    up_tx_rst_14,
    up_tx_user_ready_14,
    up_tx_rst_done_14,
    up_tx_lpm_dfe_n_14,
    up_tx_rate_14,
    up_tx_sys_clk_sel_14,
    up_tx_out_clk_sel_14,
    up_tx_diffctrl_14,
    up_tx_postcursor_14,
    up_tx_precursor_14,
    up_tx_enb_14,
    up_tx_addr_14,
    up_tx_wr_14,
    up_tx_wdata_14,
    up_tx_rdata_14,
    up_tx_ready_14,
    cpll_ref_clk_15,
    up_cpll_rst_15,
    rx_15_p,
    rx_15_n,
    rx_out_clk_15,
    rx_clk_15,
    rx_charisk_15,
    rx_disperr_15,
    rx_notintable_15,
    rx_data_15,
    rx_calign_15,
    tx_15_p,
    tx_15_n,
    tx_out_clk_15,
    tx_clk_15,
    tx_charisk_15,
    tx_data_15,
    up_es_enb_15,
    up_es_addr_15,
    up_es_wr_15,
    up_es_wdata_15,
    up_es_rdata_15,
    up_es_ready_15,
    up_es_reset_15,
    up_rx_pll_locked_15,
    up_rx_rst_15,
    up_rx_user_ready_15,
    up_rx_rst_done_15,
    up_rx_lpm_dfe_n_15,
    up_rx_rate_15,
    up_rx_sys_clk_sel_15,
    up_rx_out_clk_sel_15,
    up_rx_enb_15,
    up_rx_addr_15,
    up_rx_wr_15,
    up_rx_wdata_15,
    up_rx_rdata_15,
    up_rx_ready_15,
    up_tx_pll_locked_15,
    up_tx_rst_15,
    up_tx_user_ready_15,
    up_tx_rst_done_15,
    up_tx_lpm_dfe_n_15,
    up_tx_rate_15,
    up_tx_sys_clk_sel_15,
    up_tx_out_clk_sel_15,
    up_tx_diffctrl_15,
    up_tx_postcursor_15,
    up_tx_precursor_15,
    up_tx_enb_15,
    up_tx_addr_15,
    up_tx_wr_15,
    up_tx_wdata_15,
    up_tx_rdata_15,
    up_tx_ready_15);
  input up_rstn;
  input up_clk;
  input qpll_ref_clk_0;
  input up_qpll_rst_0;
  input cpll_ref_clk_0;
  input up_cpll_rst_0;
  input rx_0_p;
  input rx_0_n;
  output rx_out_clk_0;
  input rx_clk_0;
  output [3:0]rx_charisk_0;
  output [3:0]rx_disperr_0;
  output [3:0]rx_notintable_0;
  output [31:0]rx_data_0;
  input rx_calign_0;
  output tx_0_p;
  output tx_0_n;
  output tx_out_clk_0;
  input tx_clk_0;
  input [3:0]tx_charisk_0;
  input [31:0]tx_data_0;
  input up_cm_enb_0;
  input [11:0]up_cm_addr_0;
  input up_cm_wr_0;
  input [15:0]up_cm_wdata_0;
  output [15:0]up_cm_rdata_0;
  output up_cm_ready_0;
  input up_es_enb_0;
  input [11:0]up_es_addr_0;
  input up_es_wr_0;
  input [15:0]up_es_wdata_0;
  output [15:0]up_es_rdata_0;
  output up_es_ready_0;
  input up_es_reset_0;
  output up_rx_pll_locked_0;
  input up_rx_rst_0;
  input up_rx_user_ready_0;
  output up_rx_rst_done_0;
  input up_rx_lpm_dfe_n_0;
  input [2:0]up_rx_rate_0;
  input [1:0]up_rx_sys_clk_sel_0;
  input [2:0]up_rx_out_clk_sel_0;
  input up_rx_enb_0;
  input [11:0]up_rx_addr_0;
  input up_rx_wr_0;
  input [15:0]up_rx_wdata_0;
  output [15:0]up_rx_rdata_0;
  output up_rx_ready_0;
  output up_tx_pll_locked_0;
  input up_tx_rst_0;
  input up_tx_user_ready_0;
  output up_tx_rst_done_0;
  input up_tx_lpm_dfe_n_0;
  input [2:0]up_tx_rate_0;
  input [1:0]up_tx_sys_clk_sel_0;
  input [2:0]up_tx_out_clk_sel_0;
  input [4:0]up_tx_diffctrl_0;
  input [4:0]up_tx_postcursor_0;
  input [4:0]up_tx_precursor_0;
  input up_tx_enb_0;
  input [11:0]up_tx_addr_0;
  input up_tx_wr_0;
  input [15:0]up_tx_wdata_0;
  output [15:0]up_tx_rdata_0;
  output up_tx_ready_0;
  input cpll_ref_clk_1;
  input up_cpll_rst_1;
  input rx_1_p;
  input rx_1_n;
  output rx_out_clk_1;
  input rx_clk_1;
  output [3:0]rx_charisk_1;
  output [3:0]rx_disperr_1;
  output [3:0]rx_notintable_1;
  output [31:0]rx_data_1;
  input rx_calign_1;
  output tx_1_p;
  output tx_1_n;
  output tx_out_clk_1;
  input tx_clk_1;
  input [3:0]tx_charisk_1;
  input [31:0]tx_data_1;
  input up_es_enb_1;
  input [11:0]up_es_addr_1;
  input up_es_wr_1;
  input [15:0]up_es_wdata_1;
  output [15:0]up_es_rdata_1;
  output up_es_ready_1;
  input up_es_reset_1;
  output up_rx_pll_locked_1;
  input up_rx_rst_1;
  input up_rx_user_ready_1;
  output up_rx_rst_done_1;
  input up_rx_lpm_dfe_n_1;
  input [2:0]up_rx_rate_1;
  input [1:0]up_rx_sys_clk_sel_1;
  input [2:0]up_rx_out_clk_sel_1;
  input up_rx_enb_1;
  input [11:0]up_rx_addr_1;
  input up_rx_wr_1;
  input [15:0]up_rx_wdata_1;
  output [15:0]up_rx_rdata_1;
  output up_rx_ready_1;
  output up_tx_pll_locked_1;
  input up_tx_rst_1;
  input up_tx_user_ready_1;
  output up_tx_rst_done_1;
  input up_tx_lpm_dfe_n_1;
  input [2:0]up_tx_rate_1;
  input [1:0]up_tx_sys_clk_sel_1;
  input [2:0]up_tx_out_clk_sel_1;
  input [4:0]up_tx_diffctrl_1;
  input [4:0]up_tx_postcursor_1;
  input [4:0]up_tx_precursor_1;
  input up_tx_enb_1;
  input [11:0]up_tx_addr_1;
  input up_tx_wr_1;
  input [15:0]up_tx_wdata_1;
  output [15:0]up_tx_rdata_1;
  output up_tx_ready_1;
  input cpll_ref_clk_2;
  input up_cpll_rst_2;
  input rx_2_p;
  input rx_2_n;
  output rx_out_clk_2;
  input rx_clk_2;
  output [3:0]rx_charisk_2;
  output [3:0]rx_disperr_2;
  output [3:0]rx_notintable_2;
  output [31:0]rx_data_2;
  input rx_calign_2;
  output tx_2_p;
  output tx_2_n;
  output tx_out_clk_2;
  input tx_clk_2;
  input [3:0]tx_charisk_2;
  input [31:0]tx_data_2;
  input up_es_enb_2;
  input [11:0]up_es_addr_2;
  input up_es_wr_2;
  input [15:0]up_es_wdata_2;
  output [15:0]up_es_rdata_2;
  output up_es_ready_2;
  input up_es_reset_2;
  output up_rx_pll_locked_2;
  input up_rx_rst_2;
  input up_rx_user_ready_2;
  output up_rx_rst_done_2;
  input up_rx_lpm_dfe_n_2;
  input [2:0]up_rx_rate_2;
  input [1:0]up_rx_sys_clk_sel_2;
  input [2:0]up_rx_out_clk_sel_2;
  input up_rx_enb_2;
  input [11:0]up_rx_addr_2;
  input up_rx_wr_2;
  input [15:0]up_rx_wdata_2;
  output [15:0]up_rx_rdata_2;
  output up_rx_ready_2;
  output up_tx_pll_locked_2;
  input up_tx_rst_2;
  input up_tx_user_ready_2;
  output up_tx_rst_done_2;
  input up_tx_lpm_dfe_n_2;
  input [2:0]up_tx_rate_2;
  input [1:0]up_tx_sys_clk_sel_2;
  input [2:0]up_tx_out_clk_sel_2;
  input [4:0]up_tx_diffctrl_2;
  input [4:0]up_tx_postcursor_2;
  input [4:0]up_tx_precursor_2;
  input up_tx_enb_2;
  input [11:0]up_tx_addr_2;
  input up_tx_wr_2;
  input [15:0]up_tx_wdata_2;
  output [15:0]up_tx_rdata_2;
  output up_tx_ready_2;
  input cpll_ref_clk_3;
  input up_cpll_rst_3;
  input rx_3_p;
  input rx_3_n;
  output rx_out_clk_3;
  input rx_clk_3;
  output [3:0]rx_charisk_3;
  output [3:0]rx_disperr_3;
  output [3:0]rx_notintable_3;
  output [31:0]rx_data_3;
  input rx_calign_3;
  output tx_3_p;
  output tx_3_n;
  output tx_out_clk_3;
  input tx_clk_3;
  input [3:0]tx_charisk_3;
  input [31:0]tx_data_3;
  input up_es_enb_3;
  input [11:0]up_es_addr_3;
  input up_es_wr_3;
  input [15:0]up_es_wdata_3;
  output [15:0]up_es_rdata_3;
  output up_es_ready_3;
  input up_es_reset_3;
  output up_rx_pll_locked_3;
  input up_rx_rst_3;
  input up_rx_user_ready_3;
  output up_rx_rst_done_3;
  input up_rx_lpm_dfe_n_3;
  input [2:0]up_rx_rate_3;
  input [1:0]up_rx_sys_clk_sel_3;
  input [2:0]up_rx_out_clk_sel_3;
  input up_rx_enb_3;
  input [11:0]up_rx_addr_3;
  input up_rx_wr_3;
  input [15:0]up_rx_wdata_3;
  output [15:0]up_rx_rdata_3;
  output up_rx_ready_3;
  output up_tx_pll_locked_3;
  input up_tx_rst_3;
  input up_tx_user_ready_3;
  output up_tx_rst_done_3;
  input up_tx_lpm_dfe_n_3;
  input [2:0]up_tx_rate_3;
  input [1:0]up_tx_sys_clk_sel_3;
  input [2:0]up_tx_out_clk_sel_3;
  input [4:0]up_tx_diffctrl_3;
  input [4:0]up_tx_postcursor_3;
  input [4:0]up_tx_precursor_3;
  input up_tx_enb_3;
  input [11:0]up_tx_addr_3;
  input up_tx_wr_3;
  input [15:0]up_tx_wdata_3;
  output [15:0]up_tx_rdata_3;
  output up_tx_ready_3;
  input qpll_ref_clk_4;
  input up_qpll_rst_4;
  input cpll_ref_clk_4;
  input up_cpll_rst_4;
  input rx_4_p;
  input rx_4_n;
  output rx_out_clk_4;
  input rx_clk_4;
  output [3:0]rx_charisk_4;
  output [3:0]rx_disperr_4;
  output [3:0]rx_notintable_4;
  output [31:0]rx_data_4;
  input rx_calign_4;
  output tx_4_p;
  output tx_4_n;
  output tx_out_clk_4;
  input tx_clk_4;
  input [3:0]tx_charisk_4;
  input [31:0]tx_data_4;
  input up_cm_enb_4;
  input [11:0]up_cm_addr_4;
  input up_cm_wr_4;
  input [15:0]up_cm_wdata_4;
  output [15:0]up_cm_rdata_4;
  output up_cm_ready_4;
  input up_es_enb_4;
  input [11:0]up_es_addr_4;
  input up_es_wr_4;
  input [15:0]up_es_wdata_4;
  output [15:0]up_es_rdata_4;
  output up_es_ready_4;
  input up_es_reset_4;
  output up_rx_pll_locked_4;
  input up_rx_rst_4;
  input up_rx_user_ready_4;
  output up_rx_rst_done_4;
  input up_rx_lpm_dfe_n_4;
  input [2:0]up_rx_rate_4;
  input [1:0]up_rx_sys_clk_sel_4;
  input [2:0]up_rx_out_clk_sel_4;
  input up_rx_enb_4;
  input [11:0]up_rx_addr_4;
  input up_rx_wr_4;
  input [15:0]up_rx_wdata_4;
  output [15:0]up_rx_rdata_4;
  output up_rx_ready_4;
  output up_tx_pll_locked_4;
  input up_tx_rst_4;
  input up_tx_user_ready_4;
  output up_tx_rst_done_4;
  input up_tx_lpm_dfe_n_4;
  input [2:0]up_tx_rate_4;
  input [1:0]up_tx_sys_clk_sel_4;
  input [2:0]up_tx_out_clk_sel_4;
  input [4:0]up_tx_diffctrl_4;
  input [4:0]up_tx_postcursor_4;
  input [4:0]up_tx_precursor_4;
  input up_tx_enb_4;
  input [11:0]up_tx_addr_4;
  input up_tx_wr_4;
  input [15:0]up_tx_wdata_4;
  output [15:0]up_tx_rdata_4;
  output up_tx_ready_4;
  input cpll_ref_clk_5;
  input up_cpll_rst_5;
  input rx_5_p;
  input rx_5_n;
  output rx_out_clk_5;
  input rx_clk_5;
  output [3:0]rx_charisk_5;
  output [3:0]rx_disperr_5;
  output [3:0]rx_notintable_5;
  output [31:0]rx_data_5;
  input rx_calign_5;
  output tx_5_p;
  output tx_5_n;
  output tx_out_clk_5;
  input tx_clk_5;
  input [3:0]tx_charisk_5;
  input [31:0]tx_data_5;
  input up_es_enb_5;
  input [11:0]up_es_addr_5;
  input up_es_wr_5;
  input [15:0]up_es_wdata_5;
  output [15:0]up_es_rdata_5;
  output up_es_ready_5;
  input up_es_reset_5;
  output up_rx_pll_locked_5;
  input up_rx_rst_5;
  input up_rx_user_ready_5;
  output up_rx_rst_done_5;
  input up_rx_lpm_dfe_n_5;
  input [2:0]up_rx_rate_5;
  input [1:0]up_rx_sys_clk_sel_5;
  input [2:0]up_rx_out_clk_sel_5;
  input up_rx_enb_5;
  input [11:0]up_rx_addr_5;
  input up_rx_wr_5;
  input [15:0]up_rx_wdata_5;
  output [15:0]up_rx_rdata_5;
  output up_rx_ready_5;
  output up_tx_pll_locked_5;
  input up_tx_rst_5;
  input up_tx_user_ready_5;
  output up_tx_rst_done_5;
  input up_tx_lpm_dfe_n_5;
  input [2:0]up_tx_rate_5;
  input [1:0]up_tx_sys_clk_sel_5;
  input [2:0]up_tx_out_clk_sel_5;
  input [4:0]up_tx_diffctrl_5;
  input [4:0]up_tx_postcursor_5;
  input [4:0]up_tx_precursor_5;
  input up_tx_enb_5;
  input [11:0]up_tx_addr_5;
  input up_tx_wr_5;
  input [15:0]up_tx_wdata_5;
  output [15:0]up_tx_rdata_5;
  output up_tx_ready_5;
  input cpll_ref_clk_6;
  input up_cpll_rst_6;
  input rx_6_p;
  input rx_6_n;
  output rx_out_clk_6;
  input rx_clk_6;
  output [3:0]rx_charisk_6;
  output [3:0]rx_disperr_6;
  output [3:0]rx_notintable_6;
  output [31:0]rx_data_6;
  input rx_calign_6;
  output tx_6_p;
  output tx_6_n;
  output tx_out_clk_6;
  input tx_clk_6;
  input [3:0]tx_charisk_6;
  input [31:0]tx_data_6;
  input up_es_enb_6;
  input [11:0]up_es_addr_6;
  input up_es_wr_6;
  input [15:0]up_es_wdata_6;
  output [15:0]up_es_rdata_6;
  output up_es_ready_6;
  input up_es_reset_6;
  output up_rx_pll_locked_6;
  input up_rx_rst_6;
  input up_rx_user_ready_6;
  output up_rx_rst_done_6;
  input up_rx_lpm_dfe_n_6;
  input [2:0]up_rx_rate_6;
  input [1:0]up_rx_sys_clk_sel_6;
  input [2:0]up_rx_out_clk_sel_6;
  input up_rx_enb_6;
  input [11:0]up_rx_addr_6;
  input up_rx_wr_6;
  input [15:0]up_rx_wdata_6;
  output [15:0]up_rx_rdata_6;
  output up_rx_ready_6;
  output up_tx_pll_locked_6;
  input up_tx_rst_6;
  input up_tx_user_ready_6;
  output up_tx_rst_done_6;
  input up_tx_lpm_dfe_n_6;
  input [2:0]up_tx_rate_6;
  input [1:0]up_tx_sys_clk_sel_6;
  input [2:0]up_tx_out_clk_sel_6;
  input [4:0]up_tx_diffctrl_6;
  input [4:0]up_tx_postcursor_6;
  input [4:0]up_tx_precursor_6;
  input up_tx_enb_6;
  input [11:0]up_tx_addr_6;
  input up_tx_wr_6;
  input [15:0]up_tx_wdata_6;
  output [15:0]up_tx_rdata_6;
  output up_tx_ready_6;
  input cpll_ref_clk_7;
  input up_cpll_rst_7;
  input rx_7_p;
  input rx_7_n;
  output rx_out_clk_7;
  input rx_clk_7;
  output [3:0]rx_charisk_7;
  output [3:0]rx_disperr_7;
  output [3:0]rx_notintable_7;
  output [31:0]rx_data_7;
  input rx_calign_7;
  output tx_7_p;
  output tx_7_n;
  output tx_out_clk_7;
  input tx_clk_7;
  input [3:0]tx_charisk_7;
  input [31:0]tx_data_7;
  input up_es_enb_7;
  input [11:0]up_es_addr_7;
  input up_es_wr_7;
  input [15:0]up_es_wdata_7;
  output [15:0]up_es_rdata_7;
  output up_es_ready_7;
  input up_es_reset_7;
  output up_rx_pll_locked_7;
  input up_rx_rst_7;
  input up_rx_user_ready_7;
  output up_rx_rst_done_7;
  input up_rx_lpm_dfe_n_7;
  input [2:0]up_rx_rate_7;
  input [1:0]up_rx_sys_clk_sel_7;
  input [2:0]up_rx_out_clk_sel_7;
  input up_rx_enb_7;
  input [11:0]up_rx_addr_7;
  input up_rx_wr_7;
  input [15:0]up_rx_wdata_7;
  output [15:0]up_rx_rdata_7;
  output up_rx_ready_7;
  output up_tx_pll_locked_7;
  input up_tx_rst_7;
  input up_tx_user_ready_7;
  output up_tx_rst_done_7;
  input up_tx_lpm_dfe_n_7;
  input [2:0]up_tx_rate_7;
  input [1:0]up_tx_sys_clk_sel_7;
  input [2:0]up_tx_out_clk_sel_7;
  input [4:0]up_tx_diffctrl_7;
  input [4:0]up_tx_postcursor_7;
  input [4:0]up_tx_precursor_7;
  input up_tx_enb_7;
  input [11:0]up_tx_addr_7;
  input up_tx_wr_7;
  input [15:0]up_tx_wdata_7;
  output [15:0]up_tx_rdata_7;
  output up_tx_ready_7;
  input qpll_ref_clk_8;
  input up_qpll_rst_8;
  input cpll_ref_clk_8;
  input up_cpll_rst_8;
  input rx_8_p;
  input rx_8_n;
  output rx_out_clk_8;
  input rx_clk_8;
  output [3:0]rx_charisk_8;
  output [3:0]rx_disperr_8;
  output [3:0]rx_notintable_8;
  output [31:0]rx_data_8;
  input rx_calign_8;
  output tx_8_p;
  output tx_8_n;
  output tx_out_clk_8;
  input tx_clk_8;
  input [3:0]tx_charisk_8;
  input [31:0]tx_data_8;
  input up_cm_enb_8;
  input [11:0]up_cm_addr_8;
  input up_cm_wr_8;
  input [15:0]up_cm_wdata_8;
  output [15:0]up_cm_rdata_8;
  output up_cm_ready_8;
  input up_es_enb_8;
  input [11:0]up_es_addr_8;
  input up_es_wr_8;
  input [15:0]up_es_wdata_8;
  output [15:0]up_es_rdata_8;
  output up_es_ready_8;
  input up_es_reset_8;
  output up_rx_pll_locked_8;
  input up_rx_rst_8;
  input up_rx_user_ready_8;
  output up_rx_rst_done_8;
  input up_rx_lpm_dfe_n_8;
  input [2:0]up_rx_rate_8;
  input [1:0]up_rx_sys_clk_sel_8;
  input [2:0]up_rx_out_clk_sel_8;
  input up_rx_enb_8;
  input [11:0]up_rx_addr_8;
  input up_rx_wr_8;
  input [15:0]up_rx_wdata_8;
  output [15:0]up_rx_rdata_8;
  output up_rx_ready_8;
  output up_tx_pll_locked_8;
  input up_tx_rst_8;
  input up_tx_user_ready_8;
  output up_tx_rst_done_8;
  input up_tx_lpm_dfe_n_8;
  input [2:0]up_tx_rate_8;
  input [1:0]up_tx_sys_clk_sel_8;
  input [2:0]up_tx_out_clk_sel_8;
  input [4:0]up_tx_diffctrl_8;
  input [4:0]up_tx_postcursor_8;
  input [4:0]up_tx_precursor_8;
  input up_tx_enb_8;
  input [11:0]up_tx_addr_8;
  input up_tx_wr_8;
  input [15:0]up_tx_wdata_8;
  output [15:0]up_tx_rdata_8;
  output up_tx_ready_8;
  input cpll_ref_clk_9;
  input up_cpll_rst_9;
  input rx_9_p;
  input rx_9_n;
  output rx_out_clk_9;
  input rx_clk_9;
  output [3:0]rx_charisk_9;
  output [3:0]rx_disperr_9;
  output [3:0]rx_notintable_9;
  output [31:0]rx_data_9;
  input rx_calign_9;
  output tx_9_p;
  output tx_9_n;
  output tx_out_clk_9;
  input tx_clk_9;
  input [3:0]tx_charisk_9;
  input [31:0]tx_data_9;
  input up_es_enb_9;
  input [11:0]up_es_addr_9;
  input up_es_wr_9;
  input [15:0]up_es_wdata_9;
  output [15:0]up_es_rdata_9;
  output up_es_ready_9;
  input up_es_reset_9;
  output up_rx_pll_locked_9;
  input up_rx_rst_9;
  input up_rx_user_ready_9;
  output up_rx_rst_done_9;
  input up_rx_lpm_dfe_n_9;
  input [2:0]up_rx_rate_9;
  input [1:0]up_rx_sys_clk_sel_9;
  input [2:0]up_rx_out_clk_sel_9;
  input up_rx_enb_9;
  input [11:0]up_rx_addr_9;
  input up_rx_wr_9;
  input [15:0]up_rx_wdata_9;
  output [15:0]up_rx_rdata_9;
  output up_rx_ready_9;
  output up_tx_pll_locked_9;
  input up_tx_rst_9;
  input up_tx_user_ready_9;
  output up_tx_rst_done_9;
  input up_tx_lpm_dfe_n_9;
  input [2:0]up_tx_rate_9;
  input [1:0]up_tx_sys_clk_sel_9;
  input [2:0]up_tx_out_clk_sel_9;
  input [4:0]up_tx_diffctrl_9;
  input [4:0]up_tx_postcursor_9;
  input [4:0]up_tx_precursor_9;
  input up_tx_enb_9;
  input [11:0]up_tx_addr_9;
  input up_tx_wr_9;
  input [15:0]up_tx_wdata_9;
  output [15:0]up_tx_rdata_9;
  output up_tx_ready_9;
  input cpll_ref_clk_10;
  input up_cpll_rst_10;
  input rx_10_p;
  input rx_10_n;
  output rx_out_clk_10;
  input rx_clk_10;
  output [3:0]rx_charisk_10;
  output [3:0]rx_disperr_10;
  output [3:0]rx_notintable_10;
  output [31:0]rx_data_10;
  input rx_calign_10;
  output tx_10_p;
  output tx_10_n;
  output tx_out_clk_10;
  input tx_clk_10;
  input [3:0]tx_charisk_10;
  input [31:0]tx_data_10;
  input up_es_enb_10;
  input [11:0]up_es_addr_10;
  input up_es_wr_10;
  input [15:0]up_es_wdata_10;
  output [15:0]up_es_rdata_10;
  output up_es_ready_10;
  input up_es_reset_10;
  output up_rx_pll_locked_10;
  input up_rx_rst_10;
  input up_rx_user_ready_10;
  output up_rx_rst_done_10;
  input up_rx_lpm_dfe_n_10;
  input [2:0]up_rx_rate_10;
  input [1:0]up_rx_sys_clk_sel_10;
  input [2:0]up_rx_out_clk_sel_10;
  input up_rx_enb_10;
  input [11:0]up_rx_addr_10;
  input up_rx_wr_10;
  input [15:0]up_rx_wdata_10;
  output [15:0]up_rx_rdata_10;
  output up_rx_ready_10;
  output up_tx_pll_locked_10;
  input up_tx_rst_10;
  input up_tx_user_ready_10;
  output up_tx_rst_done_10;
  input up_tx_lpm_dfe_n_10;
  input [2:0]up_tx_rate_10;
  input [1:0]up_tx_sys_clk_sel_10;
  input [2:0]up_tx_out_clk_sel_10;
  input [4:0]up_tx_diffctrl_10;
  input [4:0]up_tx_postcursor_10;
  input [4:0]up_tx_precursor_10;
  input up_tx_enb_10;
  input [11:0]up_tx_addr_10;
  input up_tx_wr_10;
  input [15:0]up_tx_wdata_10;
  output [15:0]up_tx_rdata_10;
  output up_tx_ready_10;
  input cpll_ref_clk_11;
  input up_cpll_rst_11;
  input rx_11_p;
  input rx_11_n;
  output rx_out_clk_11;
  input rx_clk_11;
  output [3:0]rx_charisk_11;
  output [3:0]rx_disperr_11;
  output [3:0]rx_notintable_11;
  output [31:0]rx_data_11;
  input rx_calign_11;
  output tx_11_p;
  output tx_11_n;
  output tx_out_clk_11;
  input tx_clk_11;
  input [3:0]tx_charisk_11;
  input [31:0]tx_data_11;
  input up_es_enb_11;
  input [11:0]up_es_addr_11;
  input up_es_wr_11;
  input [15:0]up_es_wdata_11;
  output [15:0]up_es_rdata_11;
  output up_es_ready_11;
  input up_es_reset_11;
  output up_rx_pll_locked_11;
  input up_rx_rst_11;
  input up_rx_user_ready_11;
  output up_rx_rst_done_11;
  input up_rx_lpm_dfe_n_11;
  input [2:0]up_rx_rate_11;
  input [1:0]up_rx_sys_clk_sel_11;
  input [2:0]up_rx_out_clk_sel_11;
  input up_rx_enb_11;
  input [11:0]up_rx_addr_11;
  input up_rx_wr_11;
  input [15:0]up_rx_wdata_11;
  output [15:0]up_rx_rdata_11;
  output up_rx_ready_11;
  output up_tx_pll_locked_11;
  input up_tx_rst_11;
  input up_tx_user_ready_11;
  output up_tx_rst_done_11;
  input up_tx_lpm_dfe_n_11;
  input [2:0]up_tx_rate_11;
  input [1:0]up_tx_sys_clk_sel_11;
  input [2:0]up_tx_out_clk_sel_11;
  input [4:0]up_tx_diffctrl_11;
  input [4:0]up_tx_postcursor_11;
  input [4:0]up_tx_precursor_11;
  input up_tx_enb_11;
  input [11:0]up_tx_addr_11;
  input up_tx_wr_11;
  input [15:0]up_tx_wdata_11;
  output [15:0]up_tx_rdata_11;
  output up_tx_ready_11;
  input qpll_ref_clk_12;
  input up_qpll_rst_12;
  input cpll_ref_clk_12;
  input up_cpll_rst_12;
  input rx_12_p;
  input rx_12_n;
  output rx_out_clk_12;
  input rx_clk_12;
  output [3:0]rx_charisk_12;
  output [3:0]rx_disperr_12;
  output [3:0]rx_notintable_12;
  output [31:0]rx_data_12;
  input rx_calign_12;
  output tx_12_p;
  output tx_12_n;
  output tx_out_clk_12;
  input tx_clk_12;
  input [3:0]tx_charisk_12;
  input [31:0]tx_data_12;
  input up_cm_enb_12;
  input [11:0]up_cm_addr_12;
  input up_cm_wr_12;
  input [15:0]up_cm_wdata_12;
  output [15:0]up_cm_rdata_12;
  output up_cm_ready_12;
  input up_es_enb_12;
  input [11:0]up_es_addr_12;
  input up_es_wr_12;
  input [15:0]up_es_wdata_12;
  output [15:0]up_es_rdata_12;
  output up_es_ready_12;
  input up_es_reset_12;
  output up_rx_pll_locked_12;
  input up_rx_rst_12;
  input up_rx_user_ready_12;
  output up_rx_rst_done_12;
  input up_rx_lpm_dfe_n_12;
  input [2:0]up_rx_rate_12;
  input [1:0]up_rx_sys_clk_sel_12;
  input [2:0]up_rx_out_clk_sel_12;
  input up_rx_enb_12;
  input [11:0]up_rx_addr_12;
  input up_rx_wr_12;
  input [15:0]up_rx_wdata_12;
  output [15:0]up_rx_rdata_12;
  output up_rx_ready_12;
  output up_tx_pll_locked_12;
  input up_tx_rst_12;
  input up_tx_user_ready_12;
  output up_tx_rst_done_12;
  input up_tx_lpm_dfe_n_12;
  input [2:0]up_tx_rate_12;
  input [1:0]up_tx_sys_clk_sel_12;
  input [2:0]up_tx_out_clk_sel_12;
  input [4:0]up_tx_diffctrl_12;
  input [4:0]up_tx_postcursor_12;
  input [4:0]up_tx_precursor_12;
  input up_tx_enb_12;
  input [11:0]up_tx_addr_12;
  input up_tx_wr_12;
  input [15:0]up_tx_wdata_12;
  output [15:0]up_tx_rdata_12;
  output up_tx_ready_12;
  input cpll_ref_clk_13;
  input up_cpll_rst_13;
  input rx_13_p;
  input rx_13_n;
  output rx_out_clk_13;
  input rx_clk_13;
  output [3:0]rx_charisk_13;
  output [3:0]rx_disperr_13;
  output [3:0]rx_notintable_13;
  output [31:0]rx_data_13;
  input rx_calign_13;
  output tx_13_p;
  output tx_13_n;
  output tx_out_clk_13;
  input tx_clk_13;
  input [3:0]tx_charisk_13;
  input [31:0]tx_data_13;
  input up_es_enb_13;
  input [11:0]up_es_addr_13;
  input up_es_wr_13;
  input [15:0]up_es_wdata_13;
  output [15:0]up_es_rdata_13;
  output up_es_ready_13;
  input up_es_reset_13;
  output up_rx_pll_locked_13;
  input up_rx_rst_13;
  input up_rx_user_ready_13;
  output up_rx_rst_done_13;
  input up_rx_lpm_dfe_n_13;
  input [2:0]up_rx_rate_13;
  input [1:0]up_rx_sys_clk_sel_13;
  input [2:0]up_rx_out_clk_sel_13;
  input up_rx_enb_13;
  input [11:0]up_rx_addr_13;
  input up_rx_wr_13;
  input [15:0]up_rx_wdata_13;
  output [15:0]up_rx_rdata_13;
  output up_rx_ready_13;
  output up_tx_pll_locked_13;
  input up_tx_rst_13;
  input up_tx_user_ready_13;
  output up_tx_rst_done_13;
  input up_tx_lpm_dfe_n_13;
  input [2:0]up_tx_rate_13;
  input [1:0]up_tx_sys_clk_sel_13;
  input [2:0]up_tx_out_clk_sel_13;
  input [4:0]up_tx_diffctrl_13;
  input [4:0]up_tx_postcursor_13;
  input [4:0]up_tx_precursor_13;
  input up_tx_enb_13;
  input [11:0]up_tx_addr_13;
  input up_tx_wr_13;
  input [15:0]up_tx_wdata_13;
  output [15:0]up_tx_rdata_13;
  output up_tx_ready_13;
  input cpll_ref_clk_14;
  input up_cpll_rst_14;
  input rx_14_p;
  input rx_14_n;
  output rx_out_clk_14;
  input rx_clk_14;
  output [3:0]rx_charisk_14;
  output [3:0]rx_disperr_14;
  output [3:0]rx_notintable_14;
  output [31:0]rx_data_14;
  input rx_calign_14;
  output tx_14_p;
  output tx_14_n;
  output tx_out_clk_14;
  input tx_clk_14;
  input [3:0]tx_charisk_14;
  input [31:0]tx_data_14;
  input up_es_enb_14;
  input [11:0]up_es_addr_14;
  input up_es_wr_14;
  input [15:0]up_es_wdata_14;
  output [15:0]up_es_rdata_14;
  output up_es_ready_14;
  input up_es_reset_14;
  output up_rx_pll_locked_14;
  input up_rx_rst_14;
  input up_rx_user_ready_14;
  output up_rx_rst_done_14;
  input up_rx_lpm_dfe_n_14;
  input [2:0]up_rx_rate_14;
  input [1:0]up_rx_sys_clk_sel_14;
  input [2:0]up_rx_out_clk_sel_14;
  input up_rx_enb_14;
  input [11:0]up_rx_addr_14;
  input up_rx_wr_14;
  input [15:0]up_rx_wdata_14;
  output [15:0]up_rx_rdata_14;
  output up_rx_ready_14;
  output up_tx_pll_locked_14;
  input up_tx_rst_14;
  input up_tx_user_ready_14;
  output up_tx_rst_done_14;
  input up_tx_lpm_dfe_n_14;
  input [2:0]up_tx_rate_14;
  input [1:0]up_tx_sys_clk_sel_14;
  input [2:0]up_tx_out_clk_sel_14;
  input [4:0]up_tx_diffctrl_14;
  input [4:0]up_tx_postcursor_14;
  input [4:0]up_tx_precursor_14;
  input up_tx_enb_14;
  input [11:0]up_tx_addr_14;
  input up_tx_wr_14;
  input [15:0]up_tx_wdata_14;
  output [15:0]up_tx_rdata_14;
  output up_tx_ready_14;
  input cpll_ref_clk_15;
  input up_cpll_rst_15;
  input rx_15_p;
  input rx_15_n;
  output rx_out_clk_15;
  input rx_clk_15;
  output [3:0]rx_charisk_15;
  output [3:0]rx_disperr_15;
  output [3:0]rx_notintable_15;
  output [31:0]rx_data_15;
  input rx_calign_15;
  output tx_15_p;
  output tx_15_n;
  output tx_out_clk_15;
  input tx_clk_15;
  input [3:0]tx_charisk_15;
  input [31:0]tx_data_15;
  input up_es_enb_15;
  input [11:0]up_es_addr_15;
  input up_es_wr_15;
  input [15:0]up_es_wdata_15;
  output [15:0]up_es_rdata_15;
  output up_es_ready_15;
  input up_es_reset_15;
  output up_rx_pll_locked_15;
  input up_rx_rst_15;
  input up_rx_user_ready_15;
  output up_rx_rst_done_15;
  input up_rx_lpm_dfe_n_15;
  input [2:0]up_rx_rate_15;
  input [1:0]up_rx_sys_clk_sel_15;
  input [2:0]up_rx_out_clk_sel_15;
  input up_rx_enb_15;
  input [11:0]up_rx_addr_15;
  input up_rx_wr_15;
  input [15:0]up_rx_wdata_15;
  output [15:0]up_rx_rdata_15;
  output up_rx_ready_15;
  output up_tx_pll_locked_15;
  input up_tx_rst_15;
  input up_tx_user_ready_15;
  output up_tx_rst_done_15;
  input up_tx_lpm_dfe_n_15;
  input [2:0]up_tx_rate_15;
  input [1:0]up_tx_sys_clk_sel_15;
  input [2:0]up_tx_out_clk_sel_15;
  input [4:0]up_tx_diffctrl_15;
  input [4:0]up_tx_postcursor_15;
  input [4:0]up_tx_precursor_15;
  input up_tx_enb_15;
  input [11:0]up_tx_addr_15;
  input up_tx_wr_15;
  input [15:0]up_tx_wdata_15;
  output [15:0]up_tx_rdata_15;
  output up_tx_ready_15;

  wire \<const0> ;
  wire cpll_ref_clk_0;
  wire cpll_ref_clk_1;
  wire cpll_ref_clk_2;
  wire cpll_ref_clk_3;
  wire i_xch_3_n_49;
  wire qpll2ch_clk_0;
  wire qpll2ch_locked_0;
  wire qpll2ch_ref_clk_0;
  wire qpll_ref_clk_0;
  wire rx_0_n;
  wire rx_0_p;
  wire rx_1_n;
  wire rx_1_p;
  wire rx_2_n;
  wire rx_2_p;
  wire rx_3_n;
  wire rx_3_p;
  wire rx_calign_0;
  wire rx_calign_1;
  wire rx_calign_2;
  wire rx_calign_3;
  wire [3:0]rx_charisk_0;
  wire [3:0]rx_charisk_1;
  wire [3:0]rx_charisk_2;
  wire [3:0]rx_charisk_3;
  wire rx_clk_0;
  wire rx_clk_1;
  wire rx_clk_2;
  wire rx_clk_3;
  wire [31:0]rx_data_0;
  wire [31:0]rx_data_1;
  wire [31:0]rx_data_2;
  wire [31:0]rx_data_3;
  wire [3:0]rx_disperr_0;
  wire [3:0]rx_disperr_1;
  wire [3:0]rx_disperr_2;
  wire [3:0]rx_disperr_3;
  wire [3:0]rx_notintable_0;
  wire [3:0]rx_notintable_1;
  wire [3:0]rx_notintable_2;
  wire [3:0]rx_notintable_3;
  wire rx_out_clk_0;
  wire rx_out_clk_1;
  wire rx_out_clk_2;
  wire rx_out_clk_3;
  wire tx_0_n;
  wire tx_0_p;
  wire tx_1_n;
  wire tx_1_p;
  wire tx_2_n;
  wire tx_2_p;
  wire tx_3_n;
  wire tx_3_p;
  wire [3:0]tx_charisk_0;
  wire [3:0]tx_charisk_1;
  wire [3:0]tx_charisk_2;
  wire [3:0]tx_charisk_3;
  wire tx_clk_0;
  wire tx_clk_1;
  wire tx_clk_2;
  wire tx_clk_3;
  wire [31:0]tx_data_0;
  wire [31:0]tx_data_1;
  wire [31:0]tx_data_2;
  wire [31:0]tx_data_3;
  wire tx_out_clk_0;
  wire tx_out_clk_1;
  wire tx_out_clk_2;
  wire tx_out_clk_3;
  wire up_clk;
  wire [11:0]up_cm_addr_0;
  wire up_cm_enb_0;
  wire [15:0]up_cm_rdata_0;
  wire up_cm_ready_0;
  wire [15:0]up_cm_wdata_0;
  wire up_cm_wr_0;
  wire up_cpll_rst_0;
  wire up_cpll_rst_1;
  wire up_cpll_rst_2;
  wire up_cpll_rst_3;
  wire [11:0]up_es_addr_0;
  wire [11:0]up_es_addr_1;
  wire [11:0]up_es_addr_2;
  wire [11:0]up_es_addr_3;
  wire up_es_enb_0;
  wire up_es_enb_1;
  wire up_es_enb_2;
  wire up_es_enb_3;
  wire [15:0]up_es_rdata_0;
  wire [15:0]up_es_rdata_1;
  wire [15:0]up_es_rdata_2;
  wire [15:0]up_es_rdata_3;
  wire up_es_ready_0;
  wire up_es_ready_1;
  wire up_es_ready_2;
  wire up_es_ready_3;
  wire [15:0]up_es_wdata_0;
  wire [15:0]up_es_wdata_1;
  wire [15:0]up_es_wdata_2;
  wire [15:0]up_es_wdata_3;
  wire up_es_wr_0;
  wire up_es_wr_1;
  wire up_es_wr_2;
  wire up_es_wr_3;
  wire up_qpll_rst_0;
  wire up_rstn;
  wire [11:0]up_rx_addr_0;
  wire [11:0]up_rx_addr_1;
  wire [11:0]up_rx_addr_2;
  wire [11:0]up_rx_addr_3;
  wire up_rx_enb_0;
  wire up_rx_enb_1;
  wire up_rx_enb_2;
  wire up_rx_enb_3;
  wire up_rx_lpm_dfe_n_0;
  wire up_rx_lpm_dfe_n_1;
  wire up_rx_lpm_dfe_n_2;
  wire up_rx_lpm_dfe_n_3;
  wire [2:0]up_rx_out_clk_sel_0;
  wire [2:0]up_rx_out_clk_sel_1;
  wire [2:0]up_rx_out_clk_sel_2;
  wire [2:0]up_rx_out_clk_sel_3;
  wire up_rx_pll_locked_0;
  wire up_rx_pll_locked_1;
  wire up_rx_pll_locked_2;
  wire up_rx_pll_locked_3;
  wire [2:0]up_rx_rate_0;
  wire [2:0]up_rx_rate_1;
  wire [2:0]up_rx_rate_2;
  wire [2:0]up_rx_rate_3;
  wire [15:0]up_rx_rdata_0;
  wire [15:0]up_rx_rdata_1;
  wire [15:0]up_rx_rdata_2;
  wire [15:0]up_rx_rdata_3;
  wire up_rx_ready_0;
  wire up_rx_ready_1;
  wire up_rx_ready_2;
  wire up_rx_ready_3;
  wire up_rx_rst_0;
  wire up_rx_rst_1;
  wire up_rx_rst_2;
  wire up_rx_rst_3;
  wire up_rx_rst_done_0;
  wire up_rx_rst_done_1;
  wire up_rx_rst_done_2;
  wire up_rx_rst_done_3;
  wire [1:0]up_rx_sys_clk_sel_0;
  wire [1:0]up_rx_sys_clk_sel_1;
  wire [1:0]up_rx_sys_clk_sel_2;
  wire [1:0]up_rx_sys_clk_sel_3;
  wire up_rx_user_ready_0;
  wire up_rx_user_ready_1;
  wire up_rx_user_ready_2;
  wire up_rx_user_ready_3;
  wire [15:0]up_rx_wdata_0;
  wire [15:0]up_rx_wdata_1;
  wire [15:0]up_rx_wdata_2;
  wire [15:0]up_rx_wdata_3;
  wire up_rx_wr_0;
  wire up_rx_wr_1;
  wire up_rx_wr_2;
  wire up_rx_wr_3;
  wire [11:0]up_tx_addr_0;
  wire [11:0]up_tx_addr_1;
  wire [11:0]up_tx_addr_2;
  wire [11:0]up_tx_addr_3;
  wire [4:0]up_tx_diffctrl_0;
  wire [4:0]up_tx_diffctrl_1;
  wire [4:0]up_tx_diffctrl_2;
  wire [4:0]up_tx_diffctrl_3;
  wire up_tx_enb_0;
  wire up_tx_enb_1;
  wire up_tx_enb_2;
  wire up_tx_enb_3;
  wire [2:0]up_tx_out_clk_sel_0;
  wire [2:0]up_tx_out_clk_sel_1;
  wire [2:0]up_tx_out_clk_sel_2;
  wire [2:0]up_tx_out_clk_sel_3;
  wire up_tx_pll_locked_0;
  wire up_tx_pll_locked_1;
  wire up_tx_pll_locked_2;
  wire up_tx_pll_locked_3;
  wire [4:0]up_tx_postcursor_0;
  wire [4:0]up_tx_postcursor_1;
  wire [4:0]up_tx_postcursor_2;
  wire [4:0]up_tx_postcursor_3;
  wire [4:0]up_tx_precursor_0;
  wire [4:0]up_tx_precursor_1;
  wire [4:0]up_tx_precursor_2;
  wire [4:0]up_tx_precursor_3;
  wire [2:0]up_tx_rate_0;
  wire [2:0]up_tx_rate_1;
  wire [2:0]up_tx_rate_2;
  wire [2:0]up_tx_rate_3;
  wire [15:0]up_tx_rdata_0;
  wire [15:0]up_tx_rdata_1;
  wire [15:0]up_tx_rdata_2;
  wire [15:0]up_tx_rdata_3;
  wire up_tx_ready_0;
  wire up_tx_ready_1;
  wire up_tx_ready_2;
  wire up_tx_ready_3;
  wire up_tx_rst_0;
  wire up_tx_rst_1;
  wire up_tx_rst_2;
  wire up_tx_rst_3;
  wire up_tx_rst_done_0;
  wire up_tx_rst_done_1;
  wire up_tx_rst_done_2;
  wire up_tx_rst_done_3;
  wire [1:0]up_tx_sys_clk_sel_0;
  wire [1:0]up_tx_sys_clk_sel_1;
  wire [1:0]up_tx_sys_clk_sel_2;
  wire [1:0]up_tx_sys_clk_sel_3;
  wire up_tx_user_ready_0;
  wire up_tx_user_ready_1;
  wire up_tx_user_ready_2;
  wire up_tx_user_ready_3;
  wire [15:0]up_tx_wdata_0;
  wire [15:0]up_tx_wdata_1;
  wire [15:0]up_tx_wdata_2;
  wire [15:0]up_tx_wdata_3;
  wire up_tx_wr_0;
  wire up_tx_wr_1;
  wire up_tx_wr_2;
  wire up_tx_wr_3;

  assign rx_charisk_10[3] = \<const0> ;
  assign rx_charisk_10[2] = \<const0> ;
  assign rx_charisk_10[1] = \<const0> ;
  assign rx_charisk_10[0] = \<const0> ;
  assign rx_charisk_11[3] = \<const0> ;
  assign rx_charisk_11[2] = \<const0> ;
  assign rx_charisk_11[1] = \<const0> ;
  assign rx_charisk_11[0] = \<const0> ;
  assign rx_charisk_12[3] = \<const0> ;
  assign rx_charisk_12[2] = \<const0> ;
  assign rx_charisk_12[1] = \<const0> ;
  assign rx_charisk_12[0] = \<const0> ;
  assign rx_charisk_13[3] = \<const0> ;
  assign rx_charisk_13[2] = \<const0> ;
  assign rx_charisk_13[1] = \<const0> ;
  assign rx_charisk_13[0] = \<const0> ;
  assign rx_charisk_14[3] = \<const0> ;
  assign rx_charisk_14[2] = \<const0> ;
  assign rx_charisk_14[1] = \<const0> ;
  assign rx_charisk_14[0] = \<const0> ;
  assign rx_charisk_15[3] = \<const0> ;
  assign rx_charisk_15[2] = \<const0> ;
  assign rx_charisk_15[1] = \<const0> ;
  assign rx_charisk_15[0] = \<const0> ;
  assign rx_charisk_4[3] = \<const0> ;
  assign rx_charisk_4[2] = \<const0> ;
  assign rx_charisk_4[1] = \<const0> ;
  assign rx_charisk_4[0] = \<const0> ;
  assign rx_charisk_5[3] = \<const0> ;
  assign rx_charisk_5[2] = \<const0> ;
  assign rx_charisk_5[1] = \<const0> ;
  assign rx_charisk_5[0] = \<const0> ;
  assign rx_charisk_6[3] = \<const0> ;
  assign rx_charisk_6[2] = \<const0> ;
  assign rx_charisk_6[1] = \<const0> ;
  assign rx_charisk_6[0] = \<const0> ;
  assign rx_charisk_7[3] = \<const0> ;
  assign rx_charisk_7[2] = \<const0> ;
  assign rx_charisk_7[1] = \<const0> ;
  assign rx_charisk_7[0] = \<const0> ;
  assign rx_charisk_8[3] = \<const0> ;
  assign rx_charisk_8[2] = \<const0> ;
  assign rx_charisk_8[1] = \<const0> ;
  assign rx_charisk_8[0] = \<const0> ;
  assign rx_charisk_9[3] = \<const0> ;
  assign rx_charisk_9[2] = \<const0> ;
  assign rx_charisk_9[1] = \<const0> ;
  assign rx_charisk_9[0] = \<const0> ;
  assign rx_data_10[31] = \<const0> ;
  assign rx_data_10[30] = \<const0> ;
  assign rx_data_10[29] = \<const0> ;
  assign rx_data_10[28] = \<const0> ;
  assign rx_data_10[27] = \<const0> ;
  assign rx_data_10[26] = \<const0> ;
  assign rx_data_10[25] = \<const0> ;
  assign rx_data_10[24] = \<const0> ;
  assign rx_data_10[23] = \<const0> ;
  assign rx_data_10[22] = \<const0> ;
  assign rx_data_10[21] = \<const0> ;
  assign rx_data_10[20] = \<const0> ;
  assign rx_data_10[19] = \<const0> ;
  assign rx_data_10[18] = \<const0> ;
  assign rx_data_10[17] = \<const0> ;
  assign rx_data_10[16] = \<const0> ;
  assign rx_data_10[15] = \<const0> ;
  assign rx_data_10[14] = \<const0> ;
  assign rx_data_10[13] = \<const0> ;
  assign rx_data_10[12] = \<const0> ;
  assign rx_data_10[11] = \<const0> ;
  assign rx_data_10[10] = \<const0> ;
  assign rx_data_10[9] = \<const0> ;
  assign rx_data_10[8] = \<const0> ;
  assign rx_data_10[7] = \<const0> ;
  assign rx_data_10[6] = \<const0> ;
  assign rx_data_10[5] = \<const0> ;
  assign rx_data_10[4] = \<const0> ;
  assign rx_data_10[3] = \<const0> ;
  assign rx_data_10[2] = \<const0> ;
  assign rx_data_10[1] = \<const0> ;
  assign rx_data_10[0] = \<const0> ;
  assign rx_data_11[31] = \<const0> ;
  assign rx_data_11[30] = \<const0> ;
  assign rx_data_11[29] = \<const0> ;
  assign rx_data_11[28] = \<const0> ;
  assign rx_data_11[27] = \<const0> ;
  assign rx_data_11[26] = \<const0> ;
  assign rx_data_11[25] = \<const0> ;
  assign rx_data_11[24] = \<const0> ;
  assign rx_data_11[23] = \<const0> ;
  assign rx_data_11[22] = \<const0> ;
  assign rx_data_11[21] = \<const0> ;
  assign rx_data_11[20] = \<const0> ;
  assign rx_data_11[19] = \<const0> ;
  assign rx_data_11[18] = \<const0> ;
  assign rx_data_11[17] = \<const0> ;
  assign rx_data_11[16] = \<const0> ;
  assign rx_data_11[15] = \<const0> ;
  assign rx_data_11[14] = \<const0> ;
  assign rx_data_11[13] = \<const0> ;
  assign rx_data_11[12] = \<const0> ;
  assign rx_data_11[11] = \<const0> ;
  assign rx_data_11[10] = \<const0> ;
  assign rx_data_11[9] = \<const0> ;
  assign rx_data_11[8] = \<const0> ;
  assign rx_data_11[7] = \<const0> ;
  assign rx_data_11[6] = \<const0> ;
  assign rx_data_11[5] = \<const0> ;
  assign rx_data_11[4] = \<const0> ;
  assign rx_data_11[3] = \<const0> ;
  assign rx_data_11[2] = \<const0> ;
  assign rx_data_11[1] = \<const0> ;
  assign rx_data_11[0] = \<const0> ;
  assign rx_data_12[31] = \<const0> ;
  assign rx_data_12[30] = \<const0> ;
  assign rx_data_12[29] = \<const0> ;
  assign rx_data_12[28] = \<const0> ;
  assign rx_data_12[27] = \<const0> ;
  assign rx_data_12[26] = \<const0> ;
  assign rx_data_12[25] = \<const0> ;
  assign rx_data_12[24] = \<const0> ;
  assign rx_data_12[23] = \<const0> ;
  assign rx_data_12[22] = \<const0> ;
  assign rx_data_12[21] = \<const0> ;
  assign rx_data_12[20] = \<const0> ;
  assign rx_data_12[19] = \<const0> ;
  assign rx_data_12[18] = \<const0> ;
  assign rx_data_12[17] = \<const0> ;
  assign rx_data_12[16] = \<const0> ;
  assign rx_data_12[15] = \<const0> ;
  assign rx_data_12[14] = \<const0> ;
  assign rx_data_12[13] = \<const0> ;
  assign rx_data_12[12] = \<const0> ;
  assign rx_data_12[11] = \<const0> ;
  assign rx_data_12[10] = \<const0> ;
  assign rx_data_12[9] = \<const0> ;
  assign rx_data_12[8] = \<const0> ;
  assign rx_data_12[7] = \<const0> ;
  assign rx_data_12[6] = \<const0> ;
  assign rx_data_12[5] = \<const0> ;
  assign rx_data_12[4] = \<const0> ;
  assign rx_data_12[3] = \<const0> ;
  assign rx_data_12[2] = \<const0> ;
  assign rx_data_12[1] = \<const0> ;
  assign rx_data_12[0] = \<const0> ;
  assign rx_data_13[31] = \<const0> ;
  assign rx_data_13[30] = \<const0> ;
  assign rx_data_13[29] = \<const0> ;
  assign rx_data_13[28] = \<const0> ;
  assign rx_data_13[27] = \<const0> ;
  assign rx_data_13[26] = \<const0> ;
  assign rx_data_13[25] = \<const0> ;
  assign rx_data_13[24] = \<const0> ;
  assign rx_data_13[23] = \<const0> ;
  assign rx_data_13[22] = \<const0> ;
  assign rx_data_13[21] = \<const0> ;
  assign rx_data_13[20] = \<const0> ;
  assign rx_data_13[19] = \<const0> ;
  assign rx_data_13[18] = \<const0> ;
  assign rx_data_13[17] = \<const0> ;
  assign rx_data_13[16] = \<const0> ;
  assign rx_data_13[15] = \<const0> ;
  assign rx_data_13[14] = \<const0> ;
  assign rx_data_13[13] = \<const0> ;
  assign rx_data_13[12] = \<const0> ;
  assign rx_data_13[11] = \<const0> ;
  assign rx_data_13[10] = \<const0> ;
  assign rx_data_13[9] = \<const0> ;
  assign rx_data_13[8] = \<const0> ;
  assign rx_data_13[7] = \<const0> ;
  assign rx_data_13[6] = \<const0> ;
  assign rx_data_13[5] = \<const0> ;
  assign rx_data_13[4] = \<const0> ;
  assign rx_data_13[3] = \<const0> ;
  assign rx_data_13[2] = \<const0> ;
  assign rx_data_13[1] = \<const0> ;
  assign rx_data_13[0] = \<const0> ;
  assign rx_data_14[31] = \<const0> ;
  assign rx_data_14[30] = \<const0> ;
  assign rx_data_14[29] = \<const0> ;
  assign rx_data_14[28] = \<const0> ;
  assign rx_data_14[27] = \<const0> ;
  assign rx_data_14[26] = \<const0> ;
  assign rx_data_14[25] = \<const0> ;
  assign rx_data_14[24] = \<const0> ;
  assign rx_data_14[23] = \<const0> ;
  assign rx_data_14[22] = \<const0> ;
  assign rx_data_14[21] = \<const0> ;
  assign rx_data_14[20] = \<const0> ;
  assign rx_data_14[19] = \<const0> ;
  assign rx_data_14[18] = \<const0> ;
  assign rx_data_14[17] = \<const0> ;
  assign rx_data_14[16] = \<const0> ;
  assign rx_data_14[15] = \<const0> ;
  assign rx_data_14[14] = \<const0> ;
  assign rx_data_14[13] = \<const0> ;
  assign rx_data_14[12] = \<const0> ;
  assign rx_data_14[11] = \<const0> ;
  assign rx_data_14[10] = \<const0> ;
  assign rx_data_14[9] = \<const0> ;
  assign rx_data_14[8] = \<const0> ;
  assign rx_data_14[7] = \<const0> ;
  assign rx_data_14[6] = \<const0> ;
  assign rx_data_14[5] = \<const0> ;
  assign rx_data_14[4] = \<const0> ;
  assign rx_data_14[3] = \<const0> ;
  assign rx_data_14[2] = \<const0> ;
  assign rx_data_14[1] = \<const0> ;
  assign rx_data_14[0] = \<const0> ;
  assign rx_data_15[31] = \<const0> ;
  assign rx_data_15[30] = \<const0> ;
  assign rx_data_15[29] = \<const0> ;
  assign rx_data_15[28] = \<const0> ;
  assign rx_data_15[27] = \<const0> ;
  assign rx_data_15[26] = \<const0> ;
  assign rx_data_15[25] = \<const0> ;
  assign rx_data_15[24] = \<const0> ;
  assign rx_data_15[23] = \<const0> ;
  assign rx_data_15[22] = \<const0> ;
  assign rx_data_15[21] = \<const0> ;
  assign rx_data_15[20] = \<const0> ;
  assign rx_data_15[19] = \<const0> ;
  assign rx_data_15[18] = \<const0> ;
  assign rx_data_15[17] = \<const0> ;
  assign rx_data_15[16] = \<const0> ;
  assign rx_data_15[15] = \<const0> ;
  assign rx_data_15[14] = \<const0> ;
  assign rx_data_15[13] = \<const0> ;
  assign rx_data_15[12] = \<const0> ;
  assign rx_data_15[11] = \<const0> ;
  assign rx_data_15[10] = \<const0> ;
  assign rx_data_15[9] = \<const0> ;
  assign rx_data_15[8] = \<const0> ;
  assign rx_data_15[7] = \<const0> ;
  assign rx_data_15[6] = \<const0> ;
  assign rx_data_15[5] = \<const0> ;
  assign rx_data_15[4] = \<const0> ;
  assign rx_data_15[3] = \<const0> ;
  assign rx_data_15[2] = \<const0> ;
  assign rx_data_15[1] = \<const0> ;
  assign rx_data_15[0] = \<const0> ;
  assign rx_data_4[31] = \<const0> ;
  assign rx_data_4[30] = \<const0> ;
  assign rx_data_4[29] = \<const0> ;
  assign rx_data_4[28] = \<const0> ;
  assign rx_data_4[27] = \<const0> ;
  assign rx_data_4[26] = \<const0> ;
  assign rx_data_4[25] = \<const0> ;
  assign rx_data_4[24] = \<const0> ;
  assign rx_data_4[23] = \<const0> ;
  assign rx_data_4[22] = \<const0> ;
  assign rx_data_4[21] = \<const0> ;
  assign rx_data_4[20] = \<const0> ;
  assign rx_data_4[19] = \<const0> ;
  assign rx_data_4[18] = \<const0> ;
  assign rx_data_4[17] = \<const0> ;
  assign rx_data_4[16] = \<const0> ;
  assign rx_data_4[15] = \<const0> ;
  assign rx_data_4[14] = \<const0> ;
  assign rx_data_4[13] = \<const0> ;
  assign rx_data_4[12] = \<const0> ;
  assign rx_data_4[11] = \<const0> ;
  assign rx_data_4[10] = \<const0> ;
  assign rx_data_4[9] = \<const0> ;
  assign rx_data_4[8] = \<const0> ;
  assign rx_data_4[7] = \<const0> ;
  assign rx_data_4[6] = \<const0> ;
  assign rx_data_4[5] = \<const0> ;
  assign rx_data_4[4] = \<const0> ;
  assign rx_data_4[3] = \<const0> ;
  assign rx_data_4[2] = \<const0> ;
  assign rx_data_4[1] = \<const0> ;
  assign rx_data_4[0] = \<const0> ;
  assign rx_data_5[31] = \<const0> ;
  assign rx_data_5[30] = \<const0> ;
  assign rx_data_5[29] = \<const0> ;
  assign rx_data_5[28] = \<const0> ;
  assign rx_data_5[27] = \<const0> ;
  assign rx_data_5[26] = \<const0> ;
  assign rx_data_5[25] = \<const0> ;
  assign rx_data_5[24] = \<const0> ;
  assign rx_data_5[23] = \<const0> ;
  assign rx_data_5[22] = \<const0> ;
  assign rx_data_5[21] = \<const0> ;
  assign rx_data_5[20] = \<const0> ;
  assign rx_data_5[19] = \<const0> ;
  assign rx_data_5[18] = \<const0> ;
  assign rx_data_5[17] = \<const0> ;
  assign rx_data_5[16] = \<const0> ;
  assign rx_data_5[15] = \<const0> ;
  assign rx_data_5[14] = \<const0> ;
  assign rx_data_5[13] = \<const0> ;
  assign rx_data_5[12] = \<const0> ;
  assign rx_data_5[11] = \<const0> ;
  assign rx_data_5[10] = \<const0> ;
  assign rx_data_5[9] = \<const0> ;
  assign rx_data_5[8] = \<const0> ;
  assign rx_data_5[7] = \<const0> ;
  assign rx_data_5[6] = \<const0> ;
  assign rx_data_5[5] = \<const0> ;
  assign rx_data_5[4] = \<const0> ;
  assign rx_data_5[3] = \<const0> ;
  assign rx_data_5[2] = \<const0> ;
  assign rx_data_5[1] = \<const0> ;
  assign rx_data_5[0] = \<const0> ;
  assign rx_data_6[31] = \<const0> ;
  assign rx_data_6[30] = \<const0> ;
  assign rx_data_6[29] = \<const0> ;
  assign rx_data_6[28] = \<const0> ;
  assign rx_data_6[27] = \<const0> ;
  assign rx_data_6[26] = \<const0> ;
  assign rx_data_6[25] = \<const0> ;
  assign rx_data_6[24] = \<const0> ;
  assign rx_data_6[23] = \<const0> ;
  assign rx_data_6[22] = \<const0> ;
  assign rx_data_6[21] = \<const0> ;
  assign rx_data_6[20] = \<const0> ;
  assign rx_data_6[19] = \<const0> ;
  assign rx_data_6[18] = \<const0> ;
  assign rx_data_6[17] = \<const0> ;
  assign rx_data_6[16] = \<const0> ;
  assign rx_data_6[15] = \<const0> ;
  assign rx_data_6[14] = \<const0> ;
  assign rx_data_6[13] = \<const0> ;
  assign rx_data_6[12] = \<const0> ;
  assign rx_data_6[11] = \<const0> ;
  assign rx_data_6[10] = \<const0> ;
  assign rx_data_6[9] = \<const0> ;
  assign rx_data_6[8] = \<const0> ;
  assign rx_data_6[7] = \<const0> ;
  assign rx_data_6[6] = \<const0> ;
  assign rx_data_6[5] = \<const0> ;
  assign rx_data_6[4] = \<const0> ;
  assign rx_data_6[3] = \<const0> ;
  assign rx_data_6[2] = \<const0> ;
  assign rx_data_6[1] = \<const0> ;
  assign rx_data_6[0] = \<const0> ;
  assign rx_data_7[31] = \<const0> ;
  assign rx_data_7[30] = \<const0> ;
  assign rx_data_7[29] = \<const0> ;
  assign rx_data_7[28] = \<const0> ;
  assign rx_data_7[27] = \<const0> ;
  assign rx_data_7[26] = \<const0> ;
  assign rx_data_7[25] = \<const0> ;
  assign rx_data_7[24] = \<const0> ;
  assign rx_data_7[23] = \<const0> ;
  assign rx_data_7[22] = \<const0> ;
  assign rx_data_7[21] = \<const0> ;
  assign rx_data_7[20] = \<const0> ;
  assign rx_data_7[19] = \<const0> ;
  assign rx_data_7[18] = \<const0> ;
  assign rx_data_7[17] = \<const0> ;
  assign rx_data_7[16] = \<const0> ;
  assign rx_data_7[15] = \<const0> ;
  assign rx_data_7[14] = \<const0> ;
  assign rx_data_7[13] = \<const0> ;
  assign rx_data_7[12] = \<const0> ;
  assign rx_data_7[11] = \<const0> ;
  assign rx_data_7[10] = \<const0> ;
  assign rx_data_7[9] = \<const0> ;
  assign rx_data_7[8] = \<const0> ;
  assign rx_data_7[7] = \<const0> ;
  assign rx_data_7[6] = \<const0> ;
  assign rx_data_7[5] = \<const0> ;
  assign rx_data_7[4] = \<const0> ;
  assign rx_data_7[3] = \<const0> ;
  assign rx_data_7[2] = \<const0> ;
  assign rx_data_7[1] = \<const0> ;
  assign rx_data_7[0] = \<const0> ;
  assign rx_data_8[31] = \<const0> ;
  assign rx_data_8[30] = \<const0> ;
  assign rx_data_8[29] = \<const0> ;
  assign rx_data_8[28] = \<const0> ;
  assign rx_data_8[27] = \<const0> ;
  assign rx_data_8[26] = \<const0> ;
  assign rx_data_8[25] = \<const0> ;
  assign rx_data_8[24] = \<const0> ;
  assign rx_data_8[23] = \<const0> ;
  assign rx_data_8[22] = \<const0> ;
  assign rx_data_8[21] = \<const0> ;
  assign rx_data_8[20] = \<const0> ;
  assign rx_data_8[19] = \<const0> ;
  assign rx_data_8[18] = \<const0> ;
  assign rx_data_8[17] = \<const0> ;
  assign rx_data_8[16] = \<const0> ;
  assign rx_data_8[15] = \<const0> ;
  assign rx_data_8[14] = \<const0> ;
  assign rx_data_8[13] = \<const0> ;
  assign rx_data_8[12] = \<const0> ;
  assign rx_data_8[11] = \<const0> ;
  assign rx_data_8[10] = \<const0> ;
  assign rx_data_8[9] = \<const0> ;
  assign rx_data_8[8] = \<const0> ;
  assign rx_data_8[7] = \<const0> ;
  assign rx_data_8[6] = \<const0> ;
  assign rx_data_8[5] = \<const0> ;
  assign rx_data_8[4] = \<const0> ;
  assign rx_data_8[3] = \<const0> ;
  assign rx_data_8[2] = \<const0> ;
  assign rx_data_8[1] = \<const0> ;
  assign rx_data_8[0] = \<const0> ;
  assign rx_data_9[31] = \<const0> ;
  assign rx_data_9[30] = \<const0> ;
  assign rx_data_9[29] = \<const0> ;
  assign rx_data_9[28] = \<const0> ;
  assign rx_data_9[27] = \<const0> ;
  assign rx_data_9[26] = \<const0> ;
  assign rx_data_9[25] = \<const0> ;
  assign rx_data_9[24] = \<const0> ;
  assign rx_data_9[23] = \<const0> ;
  assign rx_data_9[22] = \<const0> ;
  assign rx_data_9[21] = \<const0> ;
  assign rx_data_9[20] = \<const0> ;
  assign rx_data_9[19] = \<const0> ;
  assign rx_data_9[18] = \<const0> ;
  assign rx_data_9[17] = \<const0> ;
  assign rx_data_9[16] = \<const0> ;
  assign rx_data_9[15] = \<const0> ;
  assign rx_data_9[14] = \<const0> ;
  assign rx_data_9[13] = \<const0> ;
  assign rx_data_9[12] = \<const0> ;
  assign rx_data_9[11] = \<const0> ;
  assign rx_data_9[10] = \<const0> ;
  assign rx_data_9[9] = \<const0> ;
  assign rx_data_9[8] = \<const0> ;
  assign rx_data_9[7] = \<const0> ;
  assign rx_data_9[6] = \<const0> ;
  assign rx_data_9[5] = \<const0> ;
  assign rx_data_9[4] = \<const0> ;
  assign rx_data_9[3] = \<const0> ;
  assign rx_data_9[2] = \<const0> ;
  assign rx_data_9[1] = \<const0> ;
  assign rx_data_9[0] = \<const0> ;
  assign rx_disperr_10[3] = \<const0> ;
  assign rx_disperr_10[2] = \<const0> ;
  assign rx_disperr_10[1] = \<const0> ;
  assign rx_disperr_10[0] = \<const0> ;
  assign rx_disperr_11[3] = \<const0> ;
  assign rx_disperr_11[2] = \<const0> ;
  assign rx_disperr_11[1] = \<const0> ;
  assign rx_disperr_11[0] = \<const0> ;
  assign rx_disperr_12[3] = \<const0> ;
  assign rx_disperr_12[2] = \<const0> ;
  assign rx_disperr_12[1] = \<const0> ;
  assign rx_disperr_12[0] = \<const0> ;
  assign rx_disperr_13[3] = \<const0> ;
  assign rx_disperr_13[2] = \<const0> ;
  assign rx_disperr_13[1] = \<const0> ;
  assign rx_disperr_13[0] = \<const0> ;
  assign rx_disperr_14[3] = \<const0> ;
  assign rx_disperr_14[2] = \<const0> ;
  assign rx_disperr_14[1] = \<const0> ;
  assign rx_disperr_14[0] = \<const0> ;
  assign rx_disperr_15[3] = \<const0> ;
  assign rx_disperr_15[2] = \<const0> ;
  assign rx_disperr_15[1] = \<const0> ;
  assign rx_disperr_15[0] = \<const0> ;
  assign rx_disperr_4[3] = \<const0> ;
  assign rx_disperr_4[2] = \<const0> ;
  assign rx_disperr_4[1] = \<const0> ;
  assign rx_disperr_4[0] = \<const0> ;
  assign rx_disperr_5[3] = \<const0> ;
  assign rx_disperr_5[2] = \<const0> ;
  assign rx_disperr_5[1] = \<const0> ;
  assign rx_disperr_5[0] = \<const0> ;
  assign rx_disperr_6[3] = \<const0> ;
  assign rx_disperr_6[2] = \<const0> ;
  assign rx_disperr_6[1] = \<const0> ;
  assign rx_disperr_6[0] = \<const0> ;
  assign rx_disperr_7[3] = \<const0> ;
  assign rx_disperr_7[2] = \<const0> ;
  assign rx_disperr_7[1] = \<const0> ;
  assign rx_disperr_7[0] = \<const0> ;
  assign rx_disperr_8[3] = \<const0> ;
  assign rx_disperr_8[2] = \<const0> ;
  assign rx_disperr_8[1] = \<const0> ;
  assign rx_disperr_8[0] = \<const0> ;
  assign rx_disperr_9[3] = \<const0> ;
  assign rx_disperr_9[2] = \<const0> ;
  assign rx_disperr_9[1] = \<const0> ;
  assign rx_disperr_9[0] = \<const0> ;
  assign rx_notintable_10[3] = \<const0> ;
  assign rx_notintable_10[2] = \<const0> ;
  assign rx_notintable_10[1] = \<const0> ;
  assign rx_notintable_10[0] = \<const0> ;
  assign rx_notintable_11[3] = \<const0> ;
  assign rx_notintable_11[2] = \<const0> ;
  assign rx_notintable_11[1] = \<const0> ;
  assign rx_notintable_11[0] = \<const0> ;
  assign rx_notintable_12[3] = \<const0> ;
  assign rx_notintable_12[2] = \<const0> ;
  assign rx_notintable_12[1] = \<const0> ;
  assign rx_notintable_12[0] = \<const0> ;
  assign rx_notintable_13[3] = \<const0> ;
  assign rx_notintable_13[2] = \<const0> ;
  assign rx_notintable_13[1] = \<const0> ;
  assign rx_notintable_13[0] = \<const0> ;
  assign rx_notintable_14[3] = \<const0> ;
  assign rx_notintable_14[2] = \<const0> ;
  assign rx_notintable_14[1] = \<const0> ;
  assign rx_notintable_14[0] = \<const0> ;
  assign rx_notintable_15[3] = \<const0> ;
  assign rx_notintable_15[2] = \<const0> ;
  assign rx_notintable_15[1] = \<const0> ;
  assign rx_notintable_15[0] = \<const0> ;
  assign rx_notintable_4[3] = \<const0> ;
  assign rx_notintable_4[2] = \<const0> ;
  assign rx_notintable_4[1] = \<const0> ;
  assign rx_notintable_4[0] = \<const0> ;
  assign rx_notintable_5[3] = \<const0> ;
  assign rx_notintable_5[2] = \<const0> ;
  assign rx_notintable_5[1] = \<const0> ;
  assign rx_notintable_5[0] = \<const0> ;
  assign rx_notintable_6[3] = \<const0> ;
  assign rx_notintable_6[2] = \<const0> ;
  assign rx_notintable_6[1] = \<const0> ;
  assign rx_notintable_6[0] = \<const0> ;
  assign rx_notintable_7[3] = \<const0> ;
  assign rx_notintable_7[2] = \<const0> ;
  assign rx_notintable_7[1] = \<const0> ;
  assign rx_notintable_7[0] = \<const0> ;
  assign rx_notintable_8[3] = \<const0> ;
  assign rx_notintable_8[2] = \<const0> ;
  assign rx_notintable_8[1] = \<const0> ;
  assign rx_notintable_8[0] = \<const0> ;
  assign rx_notintable_9[3] = \<const0> ;
  assign rx_notintable_9[2] = \<const0> ;
  assign rx_notintable_9[1] = \<const0> ;
  assign rx_notintable_9[0] = \<const0> ;
  assign rx_out_clk_10 = \<const0> ;
  assign rx_out_clk_11 = \<const0> ;
  assign rx_out_clk_12 = \<const0> ;
  assign rx_out_clk_13 = \<const0> ;
  assign rx_out_clk_14 = \<const0> ;
  assign rx_out_clk_15 = \<const0> ;
  assign rx_out_clk_4 = \<const0> ;
  assign rx_out_clk_5 = \<const0> ;
  assign rx_out_clk_6 = \<const0> ;
  assign rx_out_clk_7 = \<const0> ;
  assign rx_out_clk_8 = \<const0> ;
  assign rx_out_clk_9 = \<const0> ;
  assign tx_10_n = \<const0> ;
  assign tx_10_p = \<const0> ;
  assign tx_11_n = \<const0> ;
  assign tx_11_p = \<const0> ;
  assign tx_12_n = \<const0> ;
  assign tx_12_p = \<const0> ;
  assign tx_13_n = \<const0> ;
  assign tx_13_p = \<const0> ;
  assign tx_14_n = \<const0> ;
  assign tx_14_p = \<const0> ;
  assign tx_15_n = \<const0> ;
  assign tx_15_p = \<const0> ;
  assign tx_4_n = \<const0> ;
  assign tx_4_p = \<const0> ;
  assign tx_5_n = \<const0> ;
  assign tx_5_p = \<const0> ;
  assign tx_6_n = \<const0> ;
  assign tx_6_p = \<const0> ;
  assign tx_7_n = \<const0> ;
  assign tx_7_p = \<const0> ;
  assign tx_8_n = \<const0> ;
  assign tx_8_p = \<const0> ;
  assign tx_9_n = \<const0> ;
  assign tx_9_p = \<const0> ;
  assign tx_out_clk_10 = \<const0> ;
  assign tx_out_clk_11 = \<const0> ;
  assign tx_out_clk_12 = \<const0> ;
  assign tx_out_clk_13 = \<const0> ;
  assign tx_out_clk_14 = \<const0> ;
  assign tx_out_clk_15 = \<const0> ;
  assign tx_out_clk_4 = \<const0> ;
  assign tx_out_clk_5 = \<const0> ;
  assign tx_out_clk_6 = \<const0> ;
  assign tx_out_clk_7 = \<const0> ;
  assign tx_out_clk_8 = \<const0> ;
  assign tx_out_clk_9 = \<const0> ;
  assign up_cm_rdata_12[15] = \<const0> ;
  assign up_cm_rdata_12[14] = \<const0> ;
  assign up_cm_rdata_12[13] = \<const0> ;
  assign up_cm_rdata_12[12] = \<const0> ;
  assign up_cm_rdata_12[11] = \<const0> ;
  assign up_cm_rdata_12[10] = \<const0> ;
  assign up_cm_rdata_12[9] = \<const0> ;
  assign up_cm_rdata_12[8] = \<const0> ;
  assign up_cm_rdata_12[7] = \<const0> ;
  assign up_cm_rdata_12[6] = \<const0> ;
  assign up_cm_rdata_12[5] = \<const0> ;
  assign up_cm_rdata_12[4] = \<const0> ;
  assign up_cm_rdata_12[3] = \<const0> ;
  assign up_cm_rdata_12[2] = \<const0> ;
  assign up_cm_rdata_12[1] = \<const0> ;
  assign up_cm_rdata_12[0] = \<const0> ;
  assign up_cm_rdata_4[15] = \<const0> ;
  assign up_cm_rdata_4[14] = \<const0> ;
  assign up_cm_rdata_4[13] = \<const0> ;
  assign up_cm_rdata_4[12] = \<const0> ;
  assign up_cm_rdata_4[11] = \<const0> ;
  assign up_cm_rdata_4[10] = \<const0> ;
  assign up_cm_rdata_4[9] = \<const0> ;
  assign up_cm_rdata_4[8] = \<const0> ;
  assign up_cm_rdata_4[7] = \<const0> ;
  assign up_cm_rdata_4[6] = \<const0> ;
  assign up_cm_rdata_4[5] = \<const0> ;
  assign up_cm_rdata_4[4] = \<const0> ;
  assign up_cm_rdata_4[3] = \<const0> ;
  assign up_cm_rdata_4[2] = \<const0> ;
  assign up_cm_rdata_4[1] = \<const0> ;
  assign up_cm_rdata_4[0] = \<const0> ;
  assign up_cm_rdata_8[15] = \<const0> ;
  assign up_cm_rdata_8[14] = \<const0> ;
  assign up_cm_rdata_8[13] = \<const0> ;
  assign up_cm_rdata_8[12] = \<const0> ;
  assign up_cm_rdata_8[11] = \<const0> ;
  assign up_cm_rdata_8[10] = \<const0> ;
  assign up_cm_rdata_8[9] = \<const0> ;
  assign up_cm_rdata_8[8] = \<const0> ;
  assign up_cm_rdata_8[7] = \<const0> ;
  assign up_cm_rdata_8[6] = \<const0> ;
  assign up_cm_rdata_8[5] = \<const0> ;
  assign up_cm_rdata_8[4] = \<const0> ;
  assign up_cm_rdata_8[3] = \<const0> ;
  assign up_cm_rdata_8[2] = \<const0> ;
  assign up_cm_rdata_8[1] = \<const0> ;
  assign up_cm_rdata_8[0] = \<const0> ;
  assign up_cm_ready_12 = \<const0> ;
  assign up_cm_ready_4 = \<const0> ;
  assign up_cm_ready_8 = \<const0> ;
  assign up_es_rdata_10[15] = \<const0> ;
  assign up_es_rdata_10[14] = \<const0> ;
  assign up_es_rdata_10[13] = \<const0> ;
  assign up_es_rdata_10[12] = \<const0> ;
  assign up_es_rdata_10[11] = \<const0> ;
  assign up_es_rdata_10[10] = \<const0> ;
  assign up_es_rdata_10[9] = \<const0> ;
  assign up_es_rdata_10[8] = \<const0> ;
  assign up_es_rdata_10[7] = \<const0> ;
  assign up_es_rdata_10[6] = \<const0> ;
  assign up_es_rdata_10[5] = \<const0> ;
  assign up_es_rdata_10[4] = \<const0> ;
  assign up_es_rdata_10[3] = \<const0> ;
  assign up_es_rdata_10[2] = \<const0> ;
  assign up_es_rdata_10[1] = \<const0> ;
  assign up_es_rdata_10[0] = \<const0> ;
  assign up_es_rdata_11[15] = \<const0> ;
  assign up_es_rdata_11[14] = \<const0> ;
  assign up_es_rdata_11[13] = \<const0> ;
  assign up_es_rdata_11[12] = \<const0> ;
  assign up_es_rdata_11[11] = \<const0> ;
  assign up_es_rdata_11[10] = \<const0> ;
  assign up_es_rdata_11[9] = \<const0> ;
  assign up_es_rdata_11[8] = \<const0> ;
  assign up_es_rdata_11[7] = \<const0> ;
  assign up_es_rdata_11[6] = \<const0> ;
  assign up_es_rdata_11[5] = \<const0> ;
  assign up_es_rdata_11[4] = \<const0> ;
  assign up_es_rdata_11[3] = \<const0> ;
  assign up_es_rdata_11[2] = \<const0> ;
  assign up_es_rdata_11[1] = \<const0> ;
  assign up_es_rdata_11[0] = \<const0> ;
  assign up_es_rdata_12[15] = \<const0> ;
  assign up_es_rdata_12[14] = \<const0> ;
  assign up_es_rdata_12[13] = \<const0> ;
  assign up_es_rdata_12[12] = \<const0> ;
  assign up_es_rdata_12[11] = \<const0> ;
  assign up_es_rdata_12[10] = \<const0> ;
  assign up_es_rdata_12[9] = \<const0> ;
  assign up_es_rdata_12[8] = \<const0> ;
  assign up_es_rdata_12[7] = \<const0> ;
  assign up_es_rdata_12[6] = \<const0> ;
  assign up_es_rdata_12[5] = \<const0> ;
  assign up_es_rdata_12[4] = \<const0> ;
  assign up_es_rdata_12[3] = \<const0> ;
  assign up_es_rdata_12[2] = \<const0> ;
  assign up_es_rdata_12[1] = \<const0> ;
  assign up_es_rdata_12[0] = \<const0> ;
  assign up_es_rdata_13[15] = \<const0> ;
  assign up_es_rdata_13[14] = \<const0> ;
  assign up_es_rdata_13[13] = \<const0> ;
  assign up_es_rdata_13[12] = \<const0> ;
  assign up_es_rdata_13[11] = \<const0> ;
  assign up_es_rdata_13[10] = \<const0> ;
  assign up_es_rdata_13[9] = \<const0> ;
  assign up_es_rdata_13[8] = \<const0> ;
  assign up_es_rdata_13[7] = \<const0> ;
  assign up_es_rdata_13[6] = \<const0> ;
  assign up_es_rdata_13[5] = \<const0> ;
  assign up_es_rdata_13[4] = \<const0> ;
  assign up_es_rdata_13[3] = \<const0> ;
  assign up_es_rdata_13[2] = \<const0> ;
  assign up_es_rdata_13[1] = \<const0> ;
  assign up_es_rdata_13[0] = \<const0> ;
  assign up_es_rdata_14[15] = \<const0> ;
  assign up_es_rdata_14[14] = \<const0> ;
  assign up_es_rdata_14[13] = \<const0> ;
  assign up_es_rdata_14[12] = \<const0> ;
  assign up_es_rdata_14[11] = \<const0> ;
  assign up_es_rdata_14[10] = \<const0> ;
  assign up_es_rdata_14[9] = \<const0> ;
  assign up_es_rdata_14[8] = \<const0> ;
  assign up_es_rdata_14[7] = \<const0> ;
  assign up_es_rdata_14[6] = \<const0> ;
  assign up_es_rdata_14[5] = \<const0> ;
  assign up_es_rdata_14[4] = \<const0> ;
  assign up_es_rdata_14[3] = \<const0> ;
  assign up_es_rdata_14[2] = \<const0> ;
  assign up_es_rdata_14[1] = \<const0> ;
  assign up_es_rdata_14[0] = \<const0> ;
  assign up_es_rdata_15[15] = \<const0> ;
  assign up_es_rdata_15[14] = \<const0> ;
  assign up_es_rdata_15[13] = \<const0> ;
  assign up_es_rdata_15[12] = \<const0> ;
  assign up_es_rdata_15[11] = \<const0> ;
  assign up_es_rdata_15[10] = \<const0> ;
  assign up_es_rdata_15[9] = \<const0> ;
  assign up_es_rdata_15[8] = \<const0> ;
  assign up_es_rdata_15[7] = \<const0> ;
  assign up_es_rdata_15[6] = \<const0> ;
  assign up_es_rdata_15[5] = \<const0> ;
  assign up_es_rdata_15[4] = \<const0> ;
  assign up_es_rdata_15[3] = \<const0> ;
  assign up_es_rdata_15[2] = \<const0> ;
  assign up_es_rdata_15[1] = \<const0> ;
  assign up_es_rdata_15[0] = \<const0> ;
  assign up_es_rdata_4[15] = \<const0> ;
  assign up_es_rdata_4[14] = \<const0> ;
  assign up_es_rdata_4[13] = \<const0> ;
  assign up_es_rdata_4[12] = \<const0> ;
  assign up_es_rdata_4[11] = \<const0> ;
  assign up_es_rdata_4[10] = \<const0> ;
  assign up_es_rdata_4[9] = \<const0> ;
  assign up_es_rdata_4[8] = \<const0> ;
  assign up_es_rdata_4[7] = \<const0> ;
  assign up_es_rdata_4[6] = \<const0> ;
  assign up_es_rdata_4[5] = \<const0> ;
  assign up_es_rdata_4[4] = \<const0> ;
  assign up_es_rdata_4[3] = \<const0> ;
  assign up_es_rdata_4[2] = \<const0> ;
  assign up_es_rdata_4[1] = \<const0> ;
  assign up_es_rdata_4[0] = \<const0> ;
  assign up_es_rdata_5[15] = \<const0> ;
  assign up_es_rdata_5[14] = \<const0> ;
  assign up_es_rdata_5[13] = \<const0> ;
  assign up_es_rdata_5[12] = \<const0> ;
  assign up_es_rdata_5[11] = \<const0> ;
  assign up_es_rdata_5[10] = \<const0> ;
  assign up_es_rdata_5[9] = \<const0> ;
  assign up_es_rdata_5[8] = \<const0> ;
  assign up_es_rdata_5[7] = \<const0> ;
  assign up_es_rdata_5[6] = \<const0> ;
  assign up_es_rdata_5[5] = \<const0> ;
  assign up_es_rdata_5[4] = \<const0> ;
  assign up_es_rdata_5[3] = \<const0> ;
  assign up_es_rdata_5[2] = \<const0> ;
  assign up_es_rdata_5[1] = \<const0> ;
  assign up_es_rdata_5[0] = \<const0> ;
  assign up_es_rdata_6[15] = \<const0> ;
  assign up_es_rdata_6[14] = \<const0> ;
  assign up_es_rdata_6[13] = \<const0> ;
  assign up_es_rdata_6[12] = \<const0> ;
  assign up_es_rdata_6[11] = \<const0> ;
  assign up_es_rdata_6[10] = \<const0> ;
  assign up_es_rdata_6[9] = \<const0> ;
  assign up_es_rdata_6[8] = \<const0> ;
  assign up_es_rdata_6[7] = \<const0> ;
  assign up_es_rdata_6[6] = \<const0> ;
  assign up_es_rdata_6[5] = \<const0> ;
  assign up_es_rdata_6[4] = \<const0> ;
  assign up_es_rdata_6[3] = \<const0> ;
  assign up_es_rdata_6[2] = \<const0> ;
  assign up_es_rdata_6[1] = \<const0> ;
  assign up_es_rdata_6[0] = \<const0> ;
  assign up_es_rdata_7[15] = \<const0> ;
  assign up_es_rdata_7[14] = \<const0> ;
  assign up_es_rdata_7[13] = \<const0> ;
  assign up_es_rdata_7[12] = \<const0> ;
  assign up_es_rdata_7[11] = \<const0> ;
  assign up_es_rdata_7[10] = \<const0> ;
  assign up_es_rdata_7[9] = \<const0> ;
  assign up_es_rdata_7[8] = \<const0> ;
  assign up_es_rdata_7[7] = \<const0> ;
  assign up_es_rdata_7[6] = \<const0> ;
  assign up_es_rdata_7[5] = \<const0> ;
  assign up_es_rdata_7[4] = \<const0> ;
  assign up_es_rdata_7[3] = \<const0> ;
  assign up_es_rdata_7[2] = \<const0> ;
  assign up_es_rdata_7[1] = \<const0> ;
  assign up_es_rdata_7[0] = \<const0> ;
  assign up_es_rdata_8[15] = \<const0> ;
  assign up_es_rdata_8[14] = \<const0> ;
  assign up_es_rdata_8[13] = \<const0> ;
  assign up_es_rdata_8[12] = \<const0> ;
  assign up_es_rdata_8[11] = \<const0> ;
  assign up_es_rdata_8[10] = \<const0> ;
  assign up_es_rdata_8[9] = \<const0> ;
  assign up_es_rdata_8[8] = \<const0> ;
  assign up_es_rdata_8[7] = \<const0> ;
  assign up_es_rdata_8[6] = \<const0> ;
  assign up_es_rdata_8[5] = \<const0> ;
  assign up_es_rdata_8[4] = \<const0> ;
  assign up_es_rdata_8[3] = \<const0> ;
  assign up_es_rdata_8[2] = \<const0> ;
  assign up_es_rdata_8[1] = \<const0> ;
  assign up_es_rdata_8[0] = \<const0> ;
  assign up_es_rdata_9[15] = \<const0> ;
  assign up_es_rdata_9[14] = \<const0> ;
  assign up_es_rdata_9[13] = \<const0> ;
  assign up_es_rdata_9[12] = \<const0> ;
  assign up_es_rdata_9[11] = \<const0> ;
  assign up_es_rdata_9[10] = \<const0> ;
  assign up_es_rdata_9[9] = \<const0> ;
  assign up_es_rdata_9[8] = \<const0> ;
  assign up_es_rdata_9[7] = \<const0> ;
  assign up_es_rdata_9[6] = \<const0> ;
  assign up_es_rdata_9[5] = \<const0> ;
  assign up_es_rdata_9[4] = \<const0> ;
  assign up_es_rdata_9[3] = \<const0> ;
  assign up_es_rdata_9[2] = \<const0> ;
  assign up_es_rdata_9[1] = \<const0> ;
  assign up_es_rdata_9[0] = \<const0> ;
  assign up_es_ready_10 = \<const0> ;
  assign up_es_ready_11 = \<const0> ;
  assign up_es_ready_12 = \<const0> ;
  assign up_es_ready_13 = \<const0> ;
  assign up_es_ready_14 = \<const0> ;
  assign up_es_ready_15 = \<const0> ;
  assign up_es_ready_4 = \<const0> ;
  assign up_es_ready_5 = \<const0> ;
  assign up_es_ready_6 = \<const0> ;
  assign up_es_ready_7 = \<const0> ;
  assign up_es_ready_8 = \<const0> ;
  assign up_es_ready_9 = \<const0> ;
  assign up_rx_pll_locked_10 = \<const0> ;
  assign up_rx_pll_locked_11 = \<const0> ;
  assign up_rx_pll_locked_12 = \<const0> ;
  assign up_rx_pll_locked_13 = \<const0> ;
  assign up_rx_pll_locked_14 = \<const0> ;
  assign up_rx_pll_locked_15 = \<const0> ;
  assign up_rx_pll_locked_4 = \<const0> ;
  assign up_rx_pll_locked_5 = \<const0> ;
  assign up_rx_pll_locked_6 = \<const0> ;
  assign up_rx_pll_locked_7 = \<const0> ;
  assign up_rx_pll_locked_8 = \<const0> ;
  assign up_rx_pll_locked_9 = \<const0> ;
  assign up_rx_rdata_10[15] = \<const0> ;
  assign up_rx_rdata_10[14] = \<const0> ;
  assign up_rx_rdata_10[13] = \<const0> ;
  assign up_rx_rdata_10[12] = \<const0> ;
  assign up_rx_rdata_10[11] = \<const0> ;
  assign up_rx_rdata_10[10] = \<const0> ;
  assign up_rx_rdata_10[9] = \<const0> ;
  assign up_rx_rdata_10[8] = \<const0> ;
  assign up_rx_rdata_10[7] = \<const0> ;
  assign up_rx_rdata_10[6] = \<const0> ;
  assign up_rx_rdata_10[5] = \<const0> ;
  assign up_rx_rdata_10[4] = \<const0> ;
  assign up_rx_rdata_10[3] = \<const0> ;
  assign up_rx_rdata_10[2] = \<const0> ;
  assign up_rx_rdata_10[1] = \<const0> ;
  assign up_rx_rdata_10[0] = \<const0> ;
  assign up_rx_rdata_11[15] = \<const0> ;
  assign up_rx_rdata_11[14] = \<const0> ;
  assign up_rx_rdata_11[13] = \<const0> ;
  assign up_rx_rdata_11[12] = \<const0> ;
  assign up_rx_rdata_11[11] = \<const0> ;
  assign up_rx_rdata_11[10] = \<const0> ;
  assign up_rx_rdata_11[9] = \<const0> ;
  assign up_rx_rdata_11[8] = \<const0> ;
  assign up_rx_rdata_11[7] = \<const0> ;
  assign up_rx_rdata_11[6] = \<const0> ;
  assign up_rx_rdata_11[5] = \<const0> ;
  assign up_rx_rdata_11[4] = \<const0> ;
  assign up_rx_rdata_11[3] = \<const0> ;
  assign up_rx_rdata_11[2] = \<const0> ;
  assign up_rx_rdata_11[1] = \<const0> ;
  assign up_rx_rdata_11[0] = \<const0> ;
  assign up_rx_rdata_12[15] = \<const0> ;
  assign up_rx_rdata_12[14] = \<const0> ;
  assign up_rx_rdata_12[13] = \<const0> ;
  assign up_rx_rdata_12[12] = \<const0> ;
  assign up_rx_rdata_12[11] = \<const0> ;
  assign up_rx_rdata_12[10] = \<const0> ;
  assign up_rx_rdata_12[9] = \<const0> ;
  assign up_rx_rdata_12[8] = \<const0> ;
  assign up_rx_rdata_12[7] = \<const0> ;
  assign up_rx_rdata_12[6] = \<const0> ;
  assign up_rx_rdata_12[5] = \<const0> ;
  assign up_rx_rdata_12[4] = \<const0> ;
  assign up_rx_rdata_12[3] = \<const0> ;
  assign up_rx_rdata_12[2] = \<const0> ;
  assign up_rx_rdata_12[1] = \<const0> ;
  assign up_rx_rdata_12[0] = \<const0> ;
  assign up_rx_rdata_13[15] = \<const0> ;
  assign up_rx_rdata_13[14] = \<const0> ;
  assign up_rx_rdata_13[13] = \<const0> ;
  assign up_rx_rdata_13[12] = \<const0> ;
  assign up_rx_rdata_13[11] = \<const0> ;
  assign up_rx_rdata_13[10] = \<const0> ;
  assign up_rx_rdata_13[9] = \<const0> ;
  assign up_rx_rdata_13[8] = \<const0> ;
  assign up_rx_rdata_13[7] = \<const0> ;
  assign up_rx_rdata_13[6] = \<const0> ;
  assign up_rx_rdata_13[5] = \<const0> ;
  assign up_rx_rdata_13[4] = \<const0> ;
  assign up_rx_rdata_13[3] = \<const0> ;
  assign up_rx_rdata_13[2] = \<const0> ;
  assign up_rx_rdata_13[1] = \<const0> ;
  assign up_rx_rdata_13[0] = \<const0> ;
  assign up_rx_rdata_14[15] = \<const0> ;
  assign up_rx_rdata_14[14] = \<const0> ;
  assign up_rx_rdata_14[13] = \<const0> ;
  assign up_rx_rdata_14[12] = \<const0> ;
  assign up_rx_rdata_14[11] = \<const0> ;
  assign up_rx_rdata_14[10] = \<const0> ;
  assign up_rx_rdata_14[9] = \<const0> ;
  assign up_rx_rdata_14[8] = \<const0> ;
  assign up_rx_rdata_14[7] = \<const0> ;
  assign up_rx_rdata_14[6] = \<const0> ;
  assign up_rx_rdata_14[5] = \<const0> ;
  assign up_rx_rdata_14[4] = \<const0> ;
  assign up_rx_rdata_14[3] = \<const0> ;
  assign up_rx_rdata_14[2] = \<const0> ;
  assign up_rx_rdata_14[1] = \<const0> ;
  assign up_rx_rdata_14[0] = \<const0> ;
  assign up_rx_rdata_15[15] = \<const0> ;
  assign up_rx_rdata_15[14] = \<const0> ;
  assign up_rx_rdata_15[13] = \<const0> ;
  assign up_rx_rdata_15[12] = \<const0> ;
  assign up_rx_rdata_15[11] = \<const0> ;
  assign up_rx_rdata_15[10] = \<const0> ;
  assign up_rx_rdata_15[9] = \<const0> ;
  assign up_rx_rdata_15[8] = \<const0> ;
  assign up_rx_rdata_15[7] = \<const0> ;
  assign up_rx_rdata_15[6] = \<const0> ;
  assign up_rx_rdata_15[5] = \<const0> ;
  assign up_rx_rdata_15[4] = \<const0> ;
  assign up_rx_rdata_15[3] = \<const0> ;
  assign up_rx_rdata_15[2] = \<const0> ;
  assign up_rx_rdata_15[1] = \<const0> ;
  assign up_rx_rdata_15[0] = \<const0> ;
  assign up_rx_rdata_4[15] = \<const0> ;
  assign up_rx_rdata_4[14] = \<const0> ;
  assign up_rx_rdata_4[13] = \<const0> ;
  assign up_rx_rdata_4[12] = \<const0> ;
  assign up_rx_rdata_4[11] = \<const0> ;
  assign up_rx_rdata_4[10] = \<const0> ;
  assign up_rx_rdata_4[9] = \<const0> ;
  assign up_rx_rdata_4[8] = \<const0> ;
  assign up_rx_rdata_4[7] = \<const0> ;
  assign up_rx_rdata_4[6] = \<const0> ;
  assign up_rx_rdata_4[5] = \<const0> ;
  assign up_rx_rdata_4[4] = \<const0> ;
  assign up_rx_rdata_4[3] = \<const0> ;
  assign up_rx_rdata_4[2] = \<const0> ;
  assign up_rx_rdata_4[1] = \<const0> ;
  assign up_rx_rdata_4[0] = \<const0> ;
  assign up_rx_rdata_5[15] = \<const0> ;
  assign up_rx_rdata_5[14] = \<const0> ;
  assign up_rx_rdata_5[13] = \<const0> ;
  assign up_rx_rdata_5[12] = \<const0> ;
  assign up_rx_rdata_5[11] = \<const0> ;
  assign up_rx_rdata_5[10] = \<const0> ;
  assign up_rx_rdata_5[9] = \<const0> ;
  assign up_rx_rdata_5[8] = \<const0> ;
  assign up_rx_rdata_5[7] = \<const0> ;
  assign up_rx_rdata_5[6] = \<const0> ;
  assign up_rx_rdata_5[5] = \<const0> ;
  assign up_rx_rdata_5[4] = \<const0> ;
  assign up_rx_rdata_5[3] = \<const0> ;
  assign up_rx_rdata_5[2] = \<const0> ;
  assign up_rx_rdata_5[1] = \<const0> ;
  assign up_rx_rdata_5[0] = \<const0> ;
  assign up_rx_rdata_6[15] = \<const0> ;
  assign up_rx_rdata_6[14] = \<const0> ;
  assign up_rx_rdata_6[13] = \<const0> ;
  assign up_rx_rdata_6[12] = \<const0> ;
  assign up_rx_rdata_6[11] = \<const0> ;
  assign up_rx_rdata_6[10] = \<const0> ;
  assign up_rx_rdata_6[9] = \<const0> ;
  assign up_rx_rdata_6[8] = \<const0> ;
  assign up_rx_rdata_6[7] = \<const0> ;
  assign up_rx_rdata_6[6] = \<const0> ;
  assign up_rx_rdata_6[5] = \<const0> ;
  assign up_rx_rdata_6[4] = \<const0> ;
  assign up_rx_rdata_6[3] = \<const0> ;
  assign up_rx_rdata_6[2] = \<const0> ;
  assign up_rx_rdata_6[1] = \<const0> ;
  assign up_rx_rdata_6[0] = \<const0> ;
  assign up_rx_rdata_7[15] = \<const0> ;
  assign up_rx_rdata_7[14] = \<const0> ;
  assign up_rx_rdata_7[13] = \<const0> ;
  assign up_rx_rdata_7[12] = \<const0> ;
  assign up_rx_rdata_7[11] = \<const0> ;
  assign up_rx_rdata_7[10] = \<const0> ;
  assign up_rx_rdata_7[9] = \<const0> ;
  assign up_rx_rdata_7[8] = \<const0> ;
  assign up_rx_rdata_7[7] = \<const0> ;
  assign up_rx_rdata_7[6] = \<const0> ;
  assign up_rx_rdata_7[5] = \<const0> ;
  assign up_rx_rdata_7[4] = \<const0> ;
  assign up_rx_rdata_7[3] = \<const0> ;
  assign up_rx_rdata_7[2] = \<const0> ;
  assign up_rx_rdata_7[1] = \<const0> ;
  assign up_rx_rdata_7[0] = \<const0> ;
  assign up_rx_rdata_8[15] = \<const0> ;
  assign up_rx_rdata_8[14] = \<const0> ;
  assign up_rx_rdata_8[13] = \<const0> ;
  assign up_rx_rdata_8[12] = \<const0> ;
  assign up_rx_rdata_8[11] = \<const0> ;
  assign up_rx_rdata_8[10] = \<const0> ;
  assign up_rx_rdata_8[9] = \<const0> ;
  assign up_rx_rdata_8[8] = \<const0> ;
  assign up_rx_rdata_8[7] = \<const0> ;
  assign up_rx_rdata_8[6] = \<const0> ;
  assign up_rx_rdata_8[5] = \<const0> ;
  assign up_rx_rdata_8[4] = \<const0> ;
  assign up_rx_rdata_8[3] = \<const0> ;
  assign up_rx_rdata_8[2] = \<const0> ;
  assign up_rx_rdata_8[1] = \<const0> ;
  assign up_rx_rdata_8[0] = \<const0> ;
  assign up_rx_rdata_9[15] = \<const0> ;
  assign up_rx_rdata_9[14] = \<const0> ;
  assign up_rx_rdata_9[13] = \<const0> ;
  assign up_rx_rdata_9[12] = \<const0> ;
  assign up_rx_rdata_9[11] = \<const0> ;
  assign up_rx_rdata_9[10] = \<const0> ;
  assign up_rx_rdata_9[9] = \<const0> ;
  assign up_rx_rdata_9[8] = \<const0> ;
  assign up_rx_rdata_9[7] = \<const0> ;
  assign up_rx_rdata_9[6] = \<const0> ;
  assign up_rx_rdata_9[5] = \<const0> ;
  assign up_rx_rdata_9[4] = \<const0> ;
  assign up_rx_rdata_9[3] = \<const0> ;
  assign up_rx_rdata_9[2] = \<const0> ;
  assign up_rx_rdata_9[1] = \<const0> ;
  assign up_rx_rdata_9[0] = \<const0> ;
  assign up_rx_ready_10 = \<const0> ;
  assign up_rx_ready_11 = \<const0> ;
  assign up_rx_ready_12 = \<const0> ;
  assign up_rx_ready_13 = \<const0> ;
  assign up_rx_ready_14 = \<const0> ;
  assign up_rx_ready_15 = \<const0> ;
  assign up_rx_ready_4 = \<const0> ;
  assign up_rx_ready_5 = \<const0> ;
  assign up_rx_ready_6 = \<const0> ;
  assign up_rx_ready_7 = \<const0> ;
  assign up_rx_ready_8 = \<const0> ;
  assign up_rx_ready_9 = \<const0> ;
  assign up_rx_rst_done_10 = \<const0> ;
  assign up_rx_rst_done_11 = \<const0> ;
  assign up_rx_rst_done_12 = \<const0> ;
  assign up_rx_rst_done_13 = \<const0> ;
  assign up_rx_rst_done_14 = \<const0> ;
  assign up_rx_rst_done_15 = \<const0> ;
  assign up_rx_rst_done_4 = \<const0> ;
  assign up_rx_rst_done_5 = \<const0> ;
  assign up_rx_rst_done_6 = \<const0> ;
  assign up_rx_rst_done_7 = \<const0> ;
  assign up_rx_rst_done_8 = \<const0> ;
  assign up_rx_rst_done_9 = \<const0> ;
  assign up_tx_pll_locked_10 = \<const0> ;
  assign up_tx_pll_locked_11 = \<const0> ;
  assign up_tx_pll_locked_12 = \<const0> ;
  assign up_tx_pll_locked_13 = \<const0> ;
  assign up_tx_pll_locked_14 = \<const0> ;
  assign up_tx_pll_locked_15 = \<const0> ;
  assign up_tx_pll_locked_4 = \<const0> ;
  assign up_tx_pll_locked_5 = \<const0> ;
  assign up_tx_pll_locked_6 = \<const0> ;
  assign up_tx_pll_locked_7 = \<const0> ;
  assign up_tx_pll_locked_8 = \<const0> ;
  assign up_tx_pll_locked_9 = \<const0> ;
  assign up_tx_rdata_10[15] = \<const0> ;
  assign up_tx_rdata_10[14] = \<const0> ;
  assign up_tx_rdata_10[13] = \<const0> ;
  assign up_tx_rdata_10[12] = \<const0> ;
  assign up_tx_rdata_10[11] = \<const0> ;
  assign up_tx_rdata_10[10] = \<const0> ;
  assign up_tx_rdata_10[9] = \<const0> ;
  assign up_tx_rdata_10[8] = \<const0> ;
  assign up_tx_rdata_10[7] = \<const0> ;
  assign up_tx_rdata_10[6] = \<const0> ;
  assign up_tx_rdata_10[5] = \<const0> ;
  assign up_tx_rdata_10[4] = \<const0> ;
  assign up_tx_rdata_10[3] = \<const0> ;
  assign up_tx_rdata_10[2] = \<const0> ;
  assign up_tx_rdata_10[1] = \<const0> ;
  assign up_tx_rdata_10[0] = \<const0> ;
  assign up_tx_rdata_11[15] = \<const0> ;
  assign up_tx_rdata_11[14] = \<const0> ;
  assign up_tx_rdata_11[13] = \<const0> ;
  assign up_tx_rdata_11[12] = \<const0> ;
  assign up_tx_rdata_11[11] = \<const0> ;
  assign up_tx_rdata_11[10] = \<const0> ;
  assign up_tx_rdata_11[9] = \<const0> ;
  assign up_tx_rdata_11[8] = \<const0> ;
  assign up_tx_rdata_11[7] = \<const0> ;
  assign up_tx_rdata_11[6] = \<const0> ;
  assign up_tx_rdata_11[5] = \<const0> ;
  assign up_tx_rdata_11[4] = \<const0> ;
  assign up_tx_rdata_11[3] = \<const0> ;
  assign up_tx_rdata_11[2] = \<const0> ;
  assign up_tx_rdata_11[1] = \<const0> ;
  assign up_tx_rdata_11[0] = \<const0> ;
  assign up_tx_rdata_12[15] = \<const0> ;
  assign up_tx_rdata_12[14] = \<const0> ;
  assign up_tx_rdata_12[13] = \<const0> ;
  assign up_tx_rdata_12[12] = \<const0> ;
  assign up_tx_rdata_12[11] = \<const0> ;
  assign up_tx_rdata_12[10] = \<const0> ;
  assign up_tx_rdata_12[9] = \<const0> ;
  assign up_tx_rdata_12[8] = \<const0> ;
  assign up_tx_rdata_12[7] = \<const0> ;
  assign up_tx_rdata_12[6] = \<const0> ;
  assign up_tx_rdata_12[5] = \<const0> ;
  assign up_tx_rdata_12[4] = \<const0> ;
  assign up_tx_rdata_12[3] = \<const0> ;
  assign up_tx_rdata_12[2] = \<const0> ;
  assign up_tx_rdata_12[1] = \<const0> ;
  assign up_tx_rdata_12[0] = \<const0> ;
  assign up_tx_rdata_13[15] = \<const0> ;
  assign up_tx_rdata_13[14] = \<const0> ;
  assign up_tx_rdata_13[13] = \<const0> ;
  assign up_tx_rdata_13[12] = \<const0> ;
  assign up_tx_rdata_13[11] = \<const0> ;
  assign up_tx_rdata_13[10] = \<const0> ;
  assign up_tx_rdata_13[9] = \<const0> ;
  assign up_tx_rdata_13[8] = \<const0> ;
  assign up_tx_rdata_13[7] = \<const0> ;
  assign up_tx_rdata_13[6] = \<const0> ;
  assign up_tx_rdata_13[5] = \<const0> ;
  assign up_tx_rdata_13[4] = \<const0> ;
  assign up_tx_rdata_13[3] = \<const0> ;
  assign up_tx_rdata_13[2] = \<const0> ;
  assign up_tx_rdata_13[1] = \<const0> ;
  assign up_tx_rdata_13[0] = \<const0> ;
  assign up_tx_rdata_14[15] = \<const0> ;
  assign up_tx_rdata_14[14] = \<const0> ;
  assign up_tx_rdata_14[13] = \<const0> ;
  assign up_tx_rdata_14[12] = \<const0> ;
  assign up_tx_rdata_14[11] = \<const0> ;
  assign up_tx_rdata_14[10] = \<const0> ;
  assign up_tx_rdata_14[9] = \<const0> ;
  assign up_tx_rdata_14[8] = \<const0> ;
  assign up_tx_rdata_14[7] = \<const0> ;
  assign up_tx_rdata_14[6] = \<const0> ;
  assign up_tx_rdata_14[5] = \<const0> ;
  assign up_tx_rdata_14[4] = \<const0> ;
  assign up_tx_rdata_14[3] = \<const0> ;
  assign up_tx_rdata_14[2] = \<const0> ;
  assign up_tx_rdata_14[1] = \<const0> ;
  assign up_tx_rdata_14[0] = \<const0> ;
  assign up_tx_rdata_15[15] = \<const0> ;
  assign up_tx_rdata_15[14] = \<const0> ;
  assign up_tx_rdata_15[13] = \<const0> ;
  assign up_tx_rdata_15[12] = \<const0> ;
  assign up_tx_rdata_15[11] = \<const0> ;
  assign up_tx_rdata_15[10] = \<const0> ;
  assign up_tx_rdata_15[9] = \<const0> ;
  assign up_tx_rdata_15[8] = \<const0> ;
  assign up_tx_rdata_15[7] = \<const0> ;
  assign up_tx_rdata_15[6] = \<const0> ;
  assign up_tx_rdata_15[5] = \<const0> ;
  assign up_tx_rdata_15[4] = \<const0> ;
  assign up_tx_rdata_15[3] = \<const0> ;
  assign up_tx_rdata_15[2] = \<const0> ;
  assign up_tx_rdata_15[1] = \<const0> ;
  assign up_tx_rdata_15[0] = \<const0> ;
  assign up_tx_rdata_4[15] = \<const0> ;
  assign up_tx_rdata_4[14] = \<const0> ;
  assign up_tx_rdata_4[13] = \<const0> ;
  assign up_tx_rdata_4[12] = \<const0> ;
  assign up_tx_rdata_4[11] = \<const0> ;
  assign up_tx_rdata_4[10] = \<const0> ;
  assign up_tx_rdata_4[9] = \<const0> ;
  assign up_tx_rdata_4[8] = \<const0> ;
  assign up_tx_rdata_4[7] = \<const0> ;
  assign up_tx_rdata_4[6] = \<const0> ;
  assign up_tx_rdata_4[5] = \<const0> ;
  assign up_tx_rdata_4[4] = \<const0> ;
  assign up_tx_rdata_4[3] = \<const0> ;
  assign up_tx_rdata_4[2] = \<const0> ;
  assign up_tx_rdata_4[1] = \<const0> ;
  assign up_tx_rdata_4[0] = \<const0> ;
  assign up_tx_rdata_5[15] = \<const0> ;
  assign up_tx_rdata_5[14] = \<const0> ;
  assign up_tx_rdata_5[13] = \<const0> ;
  assign up_tx_rdata_5[12] = \<const0> ;
  assign up_tx_rdata_5[11] = \<const0> ;
  assign up_tx_rdata_5[10] = \<const0> ;
  assign up_tx_rdata_5[9] = \<const0> ;
  assign up_tx_rdata_5[8] = \<const0> ;
  assign up_tx_rdata_5[7] = \<const0> ;
  assign up_tx_rdata_5[6] = \<const0> ;
  assign up_tx_rdata_5[5] = \<const0> ;
  assign up_tx_rdata_5[4] = \<const0> ;
  assign up_tx_rdata_5[3] = \<const0> ;
  assign up_tx_rdata_5[2] = \<const0> ;
  assign up_tx_rdata_5[1] = \<const0> ;
  assign up_tx_rdata_5[0] = \<const0> ;
  assign up_tx_rdata_6[15] = \<const0> ;
  assign up_tx_rdata_6[14] = \<const0> ;
  assign up_tx_rdata_6[13] = \<const0> ;
  assign up_tx_rdata_6[12] = \<const0> ;
  assign up_tx_rdata_6[11] = \<const0> ;
  assign up_tx_rdata_6[10] = \<const0> ;
  assign up_tx_rdata_6[9] = \<const0> ;
  assign up_tx_rdata_6[8] = \<const0> ;
  assign up_tx_rdata_6[7] = \<const0> ;
  assign up_tx_rdata_6[6] = \<const0> ;
  assign up_tx_rdata_6[5] = \<const0> ;
  assign up_tx_rdata_6[4] = \<const0> ;
  assign up_tx_rdata_6[3] = \<const0> ;
  assign up_tx_rdata_6[2] = \<const0> ;
  assign up_tx_rdata_6[1] = \<const0> ;
  assign up_tx_rdata_6[0] = \<const0> ;
  assign up_tx_rdata_7[15] = \<const0> ;
  assign up_tx_rdata_7[14] = \<const0> ;
  assign up_tx_rdata_7[13] = \<const0> ;
  assign up_tx_rdata_7[12] = \<const0> ;
  assign up_tx_rdata_7[11] = \<const0> ;
  assign up_tx_rdata_7[10] = \<const0> ;
  assign up_tx_rdata_7[9] = \<const0> ;
  assign up_tx_rdata_7[8] = \<const0> ;
  assign up_tx_rdata_7[7] = \<const0> ;
  assign up_tx_rdata_7[6] = \<const0> ;
  assign up_tx_rdata_7[5] = \<const0> ;
  assign up_tx_rdata_7[4] = \<const0> ;
  assign up_tx_rdata_7[3] = \<const0> ;
  assign up_tx_rdata_7[2] = \<const0> ;
  assign up_tx_rdata_7[1] = \<const0> ;
  assign up_tx_rdata_7[0] = \<const0> ;
  assign up_tx_rdata_8[15] = \<const0> ;
  assign up_tx_rdata_8[14] = \<const0> ;
  assign up_tx_rdata_8[13] = \<const0> ;
  assign up_tx_rdata_8[12] = \<const0> ;
  assign up_tx_rdata_8[11] = \<const0> ;
  assign up_tx_rdata_8[10] = \<const0> ;
  assign up_tx_rdata_8[9] = \<const0> ;
  assign up_tx_rdata_8[8] = \<const0> ;
  assign up_tx_rdata_8[7] = \<const0> ;
  assign up_tx_rdata_8[6] = \<const0> ;
  assign up_tx_rdata_8[5] = \<const0> ;
  assign up_tx_rdata_8[4] = \<const0> ;
  assign up_tx_rdata_8[3] = \<const0> ;
  assign up_tx_rdata_8[2] = \<const0> ;
  assign up_tx_rdata_8[1] = \<const0> ;
  assign up_tx_rdata_8[0] = \<const0> ;
  assign up_tx_rdata_9[15] = \<const0> ;
  assign up_tx_rdata_9[14] = \<const0> ;
  assign up_tx_rdata_9[13] = \<const0> ;
  assign up_tx_rdata_9[12] = \<const0> ;
  assign up_tx_rdata_9[11] = \<const0> ;
  assign up_tx_rdata_9[10] = \<const0> ;
  assign up_tx_rdata_9[9] = \<const0> ;
  assign up_tx_rdata_9[8] = \<const0> ;
  assign up_tx_rdata_9[7] = \<const0> ;
  assign up_tx_rdata_9[6] = \<const0> ;
  assign up_tx_rdata_9[5] = \<const0> ;
  assign up_tx_rdata_9[4] = \<const0> ;
  assign up_tx_rdata_9[3] = \<const0> ;
  assign up_tx_rdata_9[2] = \<const0> ;
  assign up_tx_rdata_9[1] = \<const0> ;
  assign up_tx_rdata_9[0] = \<const0> ;
  assign up_tx_ready_10 = \<const0> ;
  assign up_tx_ready_11 = \<const0> ;
  assign up_tx_ready_12 = \<const0> ;
  assign up_tx_ready_13 = \<const0> ;
  assign up_tx_ready_14 = \<const0> ;
  assign up_tx_ready_15 = \<const0> ;
  assign up_tx_ready_4 = \<const0> ;
  assign up_tx_ready_5 = \<const0> ;
  assign up_tx_ready_6 = \<const0> ;
  assign up_tx_ready_7 = \<const0> ;
  assign up_tx_ready_8 = \<const0> ;
  assign up_tx_ready_9 = \<const0> ;
  assign up_tx_rst_done_10 = \<const0> ;
  assign up_tx_rst_done_11 = \<const0> ;
  assign up_tx_rst_done_12 = \<const0> ;
  assign up_tx_rst_done_13 = \<const0> ;
  assign up_tx_rst_done_14 = \<const0> ;
  assign up_tx_rst_done_15 = \<const0> ;
  assign up_tx_rst_done_4 = \<const0> ;
  assign up_tx_rst_done_5 = \<const0> ;
  assign up_tx_rst_done_6 = \<const0> ;
  assign up_tx_rst_done_7 = \<const0> ;
  assign up_tx_rst_done_8 = \<const0> ;
  assign up_tx_rst_done_9 = \<const0> ;
  GND GND
       (.G(\<const0> ));
  util_adxcvr_0_util_adxcvr_xch__xdcDup__1 i_xch_0
       (.cpll_ref_clk_0(cpll_ref_clk_0),
        .qpll2ch_clk(qpll2ch_clk_0),
        .qpll2ch_locked(qpll2ch_locked_0),
        .qpll2ch_ref_clk(qpll2ch_ref_clk_0),
        .rx_0_n(rx_0_n),
        .rx_0_p(rx_0_p),
        .rx_calign_0(rx_calign_0),
        .rx_charisk_0(rx_charisk_0),
        .rx_clk_0(rx_clk_0),
        .rx_data_0(rx_data_0),
        .rx_disperr_0(rx_disperr_0),
        .rx_notintable_0(rx_notintable_0),
        .rx_out_clk_0(rx_out_clk_0),
        .tx_0_n(tx_0_n),
        .tx_0_p(tx_0_p),
        .tx_charisk_0(tx_charisk_0),
        .tx_clk_0(tx_clk_0),
        .tx_data_0(tx_data_0),
        .tx_out_clk_0(tx_out_clk_0),
        .up_clk(up_clk),
        .up_cpll_rst_0(up_cpll_rst_0),
        .up_es_addr_0(up_es_addr_0[8:0]),
        .up_es_enb_0(up_es_enb_0),
        .up_es_rdata_0(up_es_rdata_0),
        .up_es_ready_0(up_es_ready_0),
        .up_es_wdata_0(up_es_wdata_0),
        .up_es_wr_0(up_es_wr_0),
        .up_rx_addr_0(up_rx_addr_0[8:0]),
        .up_rx_enb_0(up_rx_enb_0),
        .up_rx_lpm_dfe_n_0(up_rx_lpm_dfe_n_0),
        .up_rx_out_clk_sel_0(up_rx_out_clk_sel_0),
        .up_rx_pll_locked_0(up_rx_pll_locked_0),
        .up_rx_rate_0(up_rx_rate_0),
        .up_rx_rdata_0(up_rx_rdata_0),
        .up_rx_ready_0(up_rx_ready_0),
        .up_rx_rst_0(up_rx_rst_0),
        .up_rx_rst_done_0(up_rx_rst_done_0),
        .up_rx_sys_clk_sel_0(up_rx_sys_clk_sel_0),
        .up_rx_user_ready_0(up_rx_user_ready_0),
        .up_rx_wdata_0(up_rx_wdata_0),
        .up_rx_wr_0(up_rx_wr_0),
        .up_tx_addr_0(up_tx_addr_0[8:0]),
        .up_tx_diffctrl_0(up_tx_diffctrl_0[3:0]),
        .up_tx_enb_0(up_tx_enb_0),
        .up_tx_out_clk_sel_0(up_tx_out_clk_sel_0),
        .up_tx_pll_locked_0(up_tx_pll_locked_0),
        .up_tx_postcursor_0(up_tx_postcursor_0),
        .up_tx_precursor_0(up_tx_precursor_0),
        .up_tx_rate_0(up_tx_rate_0),
        .up_tx_rdata_0(up_tx_rdata_0),
        .up_tx_ready_0(up_tx_ready_0),
        .up_tx_rst_0(up_tx_rst_0),
        .up_tx_rst_done_0(up_tx_rst_done_0),
        .up_tx_sys_clk_sel_0(up_tx_sys_clk_sel_0),
        .up_tx_user_ready_0(up_tx_user_ready_0),
        .up_tx_wdata_0(up_tx_wdata_0),
        .up_tx_wr_0(up_tx_wr_0),
        .up_wr_int_reg_0(i_xch_3_n_49));
  util_adxcvr_0_util_adxcvr_xch__xdcDup__2 i_xch_1
       (.cpll_ref_clk_1(cpll_ref_clk_1),
        .qpll2ch_clk(qpll2ch_clk_0),
        .qpll2ch_locked(qpll2ch_locked_0),
        .qpll2ch_ref_clk(qpll2ch_ref_clk_0),
        .rx_1_n(rx_1_n),
        .rx_1_p(rx_1_p),
        .rx_calign_1(rx_calign_1),
        .rx_charisk_1(rx_charisk_1),
        .rx_clk_1(rx_clk_1),
        .rx_data_1(rx_data_1),
        .rx_disperr_1(rx_disperr_1),
        .rx_notintable_1(rx_notintable_1),
        .rx_out_clk_1(rx_out_clk_1),
        .tx_1_n(tx_1_n),
        .tx_1_p(tx_1_p),
        .tx_charisk_1(tx_charisk_1),
        .tx_clk_1(tx_clk_1),
        .tx_data_1(tx_data_1),
        .tx_out_clk_1(tx_out_clk_1),
        .up_clk(up_clk),
        .up_cpll_rst_1(up_cpll_rst_1),
        .up_enb_int_reg_0(i_xch_3_n_49),
        .up_es_addr_1(up_es_addr_1[8:0]),
        .up_es_enb_1(up_es_enb_1),
        .up_es_rdata_1(up_es_rdata_1),
        .up_es_ready_1(up_es_ready_1),
        .up_es_wdata_1(up_es_wdata_1),
        .up_es_wr_1(up_es_wr_1),
        .up_rx_addr_1(up_rx_addr_1[8:0]),
        .up_rx_enb_1(up_rx_enb_1),
        .up_rx_lpm_dfe_n_1(up_rx_lpm_dfe_n_1),
        .up_rx_out_clk_sel_1(up_rx_out_clk_sel_1),
        .up_rx_pll_locked_1(up_rx_pll_locked_1),
        .up_rx_rate_1(up_rx_rate_1),
        .up_rx_rdata_1(up_rx_rdata_1),
        .up_rx_ready_1(up_rx_ready_1),
        .up_rx_rst_1(up_rx_rst_1),
        .up_rx_rst_done_1(up_rx_rst_done_1),
        .up_rx_sys_clk_sel_1(up_rx_sys_clk_sel_1),
        .up_rx_user_ready_1(up_rx_user_ready_1),
        .up_rx_wdata_1(up_rx_wdata_1),
        .up_rx_wr_1(up_rx_wr_1),
        .up_tx_addr_1(up_tx_addr_1[8:0]),
        .up_tx_diffctrl_1(up_tx_diffctrl_1[3:0]),
        .up_tx_enb_1(up_tx_enb_1),
        .up_tx_out_clk_sel_1(up_tx_out_clk_sel_1),
        .up_tx_pll_locked_1(up_tx_pll_locked_1),
        .up_tx_postcursor_1(up_tx_postcursor_1),
        .up_tx_precursor_1(up_tx_precursor_1),
        .up_tx_rate_1(up_tx_rate_1),
        .up_tx_rdata_1(up_tx_rdata_1),
        .up_tx_ready_1(up_tx_ready_1),
        .up_tx_rst_1(up_tx_rst_1),
        .up_tx_rst_done_1(up_tx_rst_done_1),
        .up_tx_sys_clk_sel_1(up_tx_sys_clk_sel_1),
        .up_tx_user_ready_1(up_tx_user_ready_1),
        .up_tx_wdata_1(up_tx_wdata_1),
        .up_tx_wr_1(up_tx_wr_1));
  util_adxcvr_0_util_adxcvr_xch__xdcDup__3 i_xch_2
       (.cpll_ref_clk_2(cpll_ref_clk_2),
        .qpll2ch_clk(qpll2ch_clk_0),
        .qpll2ch_locked(qpll2ch_locked_0),
        .qpll2ch_ref_clk(qpll2ch_ref_clk_0),
        .rx_2_n(rx_2_n),
        .rx_2_p(rx_2_p),
        .rx_calign_2(rx_calign_2),
        .rx_charisk_2(rx_charisk_2),
        .rx_clk_2(rx_clk_2),
        .rx_data_2(rx_data_2),
        .rx_disperr_2(rx_disperr_2),
        .rx_notintable_2(rx_notintable_2),
        .rx_out_clk_2(rx_out_clk_2),
        .tx_2_n(tx_2_n),
        .tx_2_p(tx_2_p),
        .tx_charisk_2(tx_charisk_2),
        .tx_clk_2(tx_clk_2),
        .tx_data_2(tx_data_2),
        .tx_out_clk_2(tx_out_clk_2),
        .up_clk(up_clk),
        .up_cpll_rst_2(up_cpll_rst_2),
        .up_es_addr_2(up_es_addr_2[8:0]),
        .up_es_enb_2(up_es_enb_2),
        .up_es_rdata_2(up_es_rdata_2),
        .up_es_ready_2(up_es_ready_2),
        .up_es_wdata_2(up_es_wdata_2),
        .up_es_wr_2(up_es_wr_2),
        .up_rx_addr_2(up_rx_addr_2[8:0]),
        .up_rx_enb_2(up_rx_enb_2),
        .up_rx_lpm_dfe_n_2(up_rx_lpm_dfe_n_2),
        .up_rx_out_clk_sel_2(up_rx_out_clk_sel_2),
        .up_rx_pll_locked_2(up_rx_pll_locked_2),
        .up_rx_rate_2(up_rx_rate_2),
        .up_rx_rdata_2(up_rx_rdata_2),
        .up_rx_ready_2(up_rx_ready_2),
        .up_rx_rst_2(up_rx_rst_2),
        .up_rx_rst_done_2(up_rx_rst_done_2),
        .up_rx_sys_clk_sel_2(up_rx_sys_clk_sel_2),
        .up_rx_user_ready_2(up_rx_user_ready_2),
        .up_rx_wdata_2(up_rx_wdata_2),
        .up_rx_wr_2(up_rx_wr_2),
        .up_tx_addr_2(up_tx_addr_2[8:0]),
        .up_tx_diffctrl_2(up_tx_diffctrl_2[3:0]),
        .up_tx_enb_2(up_tx_enb_2),
        .up_tx_out_clk_sel_2(up_tx_out_clk_sel_2),
        .up_tx_pll_locked_2(up_tx_pll_locked_2),
        .up_tx_postcursor_2(up_tx_postcursor_2),
        .up_tx_precursor_2(up_tx_precursor_2),
        .up_tx_rate_2(up_tx_rate_2),
        .up_tx_rdata_2(up_tx_rdata_2),
        .up_tx_ready_2(up_tx_ready_2),
        .up_tx_rst_2(up_tx_rst_2),
        .up_tx_rst_done_2(up_tx_rst_done_2),
        .up_tx_sys_clk_sel_2(up_tx_sys_clk_sel_2),
        .up_tx_user_ready_2(up_tx_user_ready_2),
        .up_tx_wdata_2(up_tx_wdata_2),
        .up_tx_wr_2(up_tx_wr_2),
        .up_wr_int_reg_0(i_xch_3_n_49));
  util_adxcvr_0_util_adxcvr_xch i_xch_3
       (.cpll_ref_clk_3(cpll_ref_clk_3),
        .qpll2ch_clk(qpll2ch_clk_0),
        .qpll2ch_locked(qpll2ch_locked_0),
        .qpll2ch_ref_clk(qpll2ch_ref_clk_0),
        .rx_3_n(rx_3_n),
        .rx_3_p(rx_3_p),
        .rx_calign_3(rx_calign_3),
        .rx_charisk_3(rx_charisk_3),
        .rx_clk_3(rx_clk_3),
        .rx_data_3(rx_data_3),
        .rx_disperr_3(rx_disperr_3),
        .rx_notintable_3(rx_notintable_3),
        .rx_out_clk_3(rx_out_clk_3),
        .tx_3_n(tx_3_n),
        .tx_3_p(tx_3_p),
        .tx_charisk_3(tx_charisk_3),
        .tx_clk_3(tx_clk_3),
        .tx_data_3(tx_data_3),
        .tx_out_clk_3(tx_out_clk_3),
        .up_clk(up_clk),
        .up_cpll_rst_3(up_cpll_rst_3),
        .up_es_addr_3(up_es_addr_3[8:0]),
        .up_es_enb_3(up_es_enb_3),
        .up_es_rdata_3(up_es_rdata_3),
        .up_es_ready_3(up_es_ready_3),
        .up_es_wdata_3(up_es_wdata_3),
        .up_es_wr_3(up_es_wr_3),
        .up_rstn(up_rstn),
        .up_rstn_0(i_xch_3_n_49),
        .up_rx_addr_3(up_rx_addr_3[8:0]),
        .up_rx_enb_3(up_rx_enb_3),
        .up_rx_lpm_dfe_n_3(up_rx_lpm_dfe_n_3),
        .up_rx_out_clk_sel_3(up_rx_out_clk_sel_3),
        .up_rx_pll_locked_3(up_rx_pll_locked_3),
        .up_rx_rate_3(up_rx_rate_3),
        .up_rx_rdata_3(up_rx_rdata_3),
        .up_rx_ready_3(up_rx_ready_3),
        .up_rx_rst_3(up_rx_rst_3),
        .up_rx_rst_done_3(up_rx_rst_done_3),
        .up_rx_sys_clk_sel_3(up_rx_sys_clk_sel_3),
        .up_rx_user_ready_3(up_rx_user_ready_3),
        .up_rx_wdata_3(up_rx_wdata_3),
        .up_rx_wr_3(up_rx_wr_3),
        .up_tx_addr_3(up_tx_addr_3[8:0]),
        .up_tx_diffctrl_3(up_tx_diffctrl_3[3:0]),
        .up_tx_enb_3(up_tx_enb_3),
        .up_tx_out_clk_sel_3(up_tx_out_clk_sel_3),
        .up_tx_pll_locked_3(up_tx_pll_locked_3),
        .up_tx_postcursor_3(up_tx_postcursor_3),
        .up_tx_precursor_3(up_tx_precursor_3),
        .up_tx_rate_3(up_tx_rate_3),
        .up_tx_rdata_3(up_tx_rdata_3),
        .up_tx_ready_3(up_tx_ready_3),
        .up_tx_rst_3(up_tx_rst_3),
        .up_tx_rst_done_3(up_tx_rst_done_3),
        .up_tx_sys_clk_sel_3(up_tx_sys_clk_sel_3),
        .up_tx_user_ready_3(up_tx_user_ready_3),
        .up_tx_wdata_3(up_tx_wdata_3),
        .up_tx_wr_3(up_tx_wr_3));
  util_adxcvr_0_util_adxcvr_xcm i_xcm_0
       (.qpll2ch_clk(qpll2ch_clk_0),
        .qpll2ch_locked(qpll2ch_locked_0),
        .qpll2ch_ref_clk(qpll2ch_ref_clk_0),
        .qpll_ref_clk_0(qpll_ref_clk_0),
        .up_clk(up_clk),
        .up_cm_addr_0(up_cm_addr_0[7:0]),
        .up_cm_enb_0(up_cm_enb_0),
        .up_cm_rdata_0(up_cm_rdata_0),
        .up_cm_ready_0(up_cm_ready_0),
        .up_cm_wdata_0(up_cm_wdata_0),
        .up_cm_wr_0(up_cm_wr_0),
        .up_qpll_rst_0(up_qpll_rst_0),
        .\up_rdata_int_reg[15]_0 (i_xch_3_n_49));
endmodule

(* CHECK_LICENSE_TYPE = "util_adxcvr_0,util_adxcvr,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "package_project" *) 
(* X_CORE_INFO = "util_adxcvr,Vivado 2019.2" *) 
(* NotValidForBitStream *)
module util_adxcvr_0
   (up_rstn,
    up_clk,
    qpll_ref_clk_0,
    up_qpll_rst_0,
    cpll_ref_clk_0,
    up_cpll_rst_0,
    rx_0_p,
    rx_0_n,
    rx_out_clk_0,
    rx_clk_0,
    rx_charisk_0,
    rx_disperr_0,
    rx_notintable_0,
    rx_data_0,
    rx_calign_0,
    tx_0_p,
    tx_0_n,
    tx_out_clk_0,
    tx_clk_0,
    tx_charisk_0,
    tx_data_0,
    up_cm_enb_0,
    up_cm_addr_0,
    up_cm_wr_0,
    up_cm_wdata_0,
    up_cm_rdata_0,
    up_cm_ready_0,
    up_es_enb_0,
    up_es_addr_0,
    up_es_wr_0,
    up_es_wdata_0,
    up_es_rdata_0,
    up_es_ready_0,
    up_es_reset_0,
    up_rx_pll_locked_0,
    up_rx_rst_0,
    up_rx_user_ready_0,
    up_rx_rst_done_0,
    up_rx_lpm_dfe_n_0,
    up_rx_rate_0,
    up_rx_sys_clk_sel_0,
    up_rx_out_clk_sel_0,
    up_rx_enb_0,
    up_rx_addr_0,
    up_rx_wr_0,
    up_rx_wdata_0,
    up_rx_rdata_0,
    up_rx_ready_0,
    up_tx_pll_locked_0,
    up_tx_rst_0,
    up_tx_user_ready_0,
    up_tx_rst_done_0,
    up_tx_lpm_dfe_n_0,
    up_tx_rate_0,
    up_tx_sys_clk_sel_0,
    up_tx_out_clk_sel_0,
    up_tx_diffctrl_0,
    up_tx_postcursor_0,
    up_tx_precursor_0,
    up_tx_enb_0,
    up_tx_addr_0,
    up_tx_wr_0,
    up_tx_wdata_0,
    up_tx_rdata_0,
    up_tx_ready_0,
    cpll_ref_clk_1,
    up_cpll_rst_1,
    rx_1_p,
    rx_1_n,
    rx_out_clk_1,
    rx_clk_1,
    rx_charisk_1,
    rx_disperr_1,
    rx_notintable_1,
    rx_data_1,
    rx_calign_1,
    tx_1_p,
    tx_1_n,
    tx_out_clk_1,
    tx_clk_1,
    tx_charisk_1,
    tx_data_1,
    up_es_enb_1,
    up_es_addr_1,
    up_es_wr_1,
    up_es_wdata_1,
    up_es_rdata_1,
    up_es_ready_1,
    up_es_reset_1,
    up_rx_pll_locked_1,
    up_rx_rst_1,
    up_rx_user_ready_1,
    up_rx_rst_done_1,
    up_rx_lpm_dfe_n_1,
    up_rx_rate_1,
    up_rx_sys_clk_sel_1,
    up_rx_out_clk_sel_1,
    up_rx_enb_1,
    up_rx_addr_1,
    up_rx_wr_1,
    up_rx_wdata_1,
    up_rx_rdata_1,
    up_rx_ready_1,
    up_tx_pll_locked_1,
    up_tx_rst_1,
    up_tx_user_ready_1,
    up_tx_rst_done_1,
    up_tx_lpm_dfe_n_1,
    up_tx_rate_1,
    up_tx_sys_clk_sel_1,
    up_tx_out_clk_sel_1,
    up_tx_diffctrl_1,
    up_tx_postcursor_1,
    up_tx_precursor_1,
    up_tx_enb_1,
    up_tx_addr_1,
    up_tx_wr_1,
    up_tx_wdata_1,
    up_tx_rdata_1,
    up_tx_ready_1,
    cpll_ref_clk_2,
    up_cpll_rst_2,
    rx_2_p,
    rx_2_n,
    rx_out_clk_2,
    rx_clk_2,
    rx_charisk_2,
    rx_disperr_2,
    rx_notintable_2,
    rx_data_2,
    rx_calign_2,
    tx_2_p,
    tx_2_n,
    tx_out_clk_2,
    tx_clk_2,
    tx_charisk_2,
    tx_data_2,
    up_es_enb_2,
    up_es_addr_2,
    up_es_wr_2,
    up_es_wdata_2,
    up_es_rdata_2,
    up_es_ready_2,
    up_es_reset_2,
    up_rx_pll_locked_2,
    up_rx_rst_2,
    up_rx_user_ready_2,
    up_rx_rst_done_2,
    up_rx_lpm_dfe_n_2,
    up_rx_rate_2,
    up_rx_sys_clk_sel_2,
    up_rx_out_clk_sel_2,
    up_rx_enb_2,
    up_rx_addr_2,
    up_rx_wr_2,
    up_rx_wdata_2,
    up_rx_rdata_2,
    up_rx_ready_2,
    up_tx_pll_locked_2,
    up_tx_rst_2,
    up_tx_user_ready_2,
    up_tx_rst_done_2,
    up_tx_lpm_dfe_n_2,
    up_tx_rate_2,
    up_tx_sys_clk_sel_2,
    up_tx_out_clk_sel_2,
    up_tx_diffctrl_2,
    up_tx_postcursor_2,
    up_tx_precursor_2,
    up_tx_enb_2,
    up_tx_addr_2,
    up_tx_wr_2,
    up_tx_wdata_2,
    up_tx_rdata_2,
    up_tx_ready_2,
    cpll_ref_clk_3,
    up_cpll_rst_3,
    rx_3_p,
    rx_3_n,
    rx_out_clk_3,
    rx_clk_3,
    rx_charisk_3,
    rx_disperr_3,
    rx_notintable_3,
    rx_data_3,
    rx_calign_3,
    tx_3_p,
    tx_3_n,
    tx_out_clk_3,
    tx_clk_3,
    tx_charisk_3,
    tx_data_3,
    up_es_enb_3,
    up_es_addr_3,
    up_es_wr_3,
    up_es_wdata_3,
    up_es_rdata_3,
    up_es_ready_3,
    up_es_reset_3,
    up_rx_pll_locked_3,
    up_rx_rst_3,
    up_rx_user_ready_3,
    up_rx_rst_done_3,
    up_rx_lpm_dfe_n_3,
    up_rx_rate_3,
    up_rx_sys_clk_sel_3,
    up_rx_out_clk_sel_3,
    up_rx_enb_3,
    up_rx_addr_3,
    up_rx_wr_3,
    up_rx_wdata_3,
    up_rx_rdata_3,
    up_rx_ready_3,
    up_tx_pll_locked_3,
    up_tx_rst_3,
    up_tx_user_ready_3,
    up_tx_rst_done_3,
    up_tx_lpm_dfe_n_3,
    up_tx_rate_3,
    up_tx_sys_clk_sel_3,
    up_tx_out_clk_sel_3,
    up_tx_diffctrl_3,
    up_tx_postcursor_3,
    up_tx_precursor_3,
    up_tx_enb_3,
    up_tx_addr_3,
    up_tx_wr_3,
    up_tx_wdata_3,
    up_tx_rdata_3,
    up_tx_ready_3);
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 up_rstn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME up_rstn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input up_rstn;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 up_clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME up_clk, ASSOCIATED_RESET up_rstn, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) input up_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 qpll_ref_clk_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME qpll_ref_clk_0, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) input qpll_ref_clk_0;
  input up_qpll_rst_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 cpll_ref_clk_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME cpll_ref_clk_0, ASSOCIATED_RESET up_rx_rst_0:up_tx_rst_0, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) input cpll_ref_clk_0;
  input up_cpll_rst_0;
  input rx_0_p;
  input rx_0_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 rx_out_clk_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rx_out_clk_0, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) output rx_out_clk_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 rx_clk_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rx_clk_0, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) input rx_clk_0;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_0 rxcharisk" *) output [3:0]rx_charisk_0;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_0 rxdisperr" *) output [3:0]rx_disperr_0;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_0 rxnotintable" *) output [3:0]rx_notintable_0;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_0 rxdata" *) output [31:0]rx_data_0;
  input rx_calign_0;
  output tx_0_p;
  output tx_0_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 tx_out_clk_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME tx_out_clk_0, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) output tx_out_clk_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 tx_clk_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME tx_clk_0, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) input tx_clk_0;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_tx_bus:1.0 tx_0 txcharisk" *) input [3:0]tx_charisk_0;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_tx_bus:1.0 tx_0 txdata" *) input [31:0]tx_data_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_cm_0 enb" *) input up_cm_enb_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_cm_0 addr" *) input [11:0]up_cm_addr_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_cm_0 wr" *) input up_cm_wr_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_cm_0 wdata" *) input [15:0]up_cm_wdata_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_cm_0 rdata" *) output [15:0]up_cm_rdata_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_cm_0 ready" *) output up_cm_ready_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_0 enb" *) input up_es_enb_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_0 addr" *) input [11:0]up_es_addr_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_0 wr" *) input up_es_wr_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_0 wdata" *) input [15:0]up_es_wdata_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_0 rdata" *) output [15:0]up_es_rdata_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_0 ready" *) output up_es_ready_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_0 reset" *) input up_es_reset_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 pll_locked" *) output up_rx_pll_locked_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 up_rx_rst_0 RST, analog.com:interface:if_xcvr_ch:1.0 up_rx_0 rst" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME up_rx_rst_0, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input up_rx_rst_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 user_ready" *) input up_rx_user_ready_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 rst_done" *) output up_rx_rst_done_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 lpm_dfe_n" *) input up_rx_lpm_dfe_n_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 rate" *) input [2:0]up_rx_rate_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 sys_clk_sel" *) input [1:0]up_rx_sys_clk_sel_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 out_clk_sel" *) input [2:0]up_rx_out_clk_sel_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 enb" *) input up_rx_enb_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 addr" *) input [11:0]up_rx_addr_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 wr" *) input up_rx_wr_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 wdata" *) input [15:0]up_rx_wdata_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 rdata" *) output [15:0]up_rx_rdata_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 ready" *) output up_rx_ready_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 pll_locked" *) output up_tx_pll_locked_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 up_tx_rst_0 RST, analog.com:interface:if_xcvr_ch:1.0 up_tx_0 rst" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME up_tx_rst_0, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input up_tx_rst_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 user_ready" *) input up_tx_user_ready_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 rst_done" *) output up_tx_rst_done_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 lpm_dfe_n" *) input up_tx_lpm_dfe_n_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 rate" *) input [2:0]up_tx_rate_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 sys_clk_sel" *) input [1:0]up_tx_sys_clk_sel_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 out_clk_sel" *) input [2:0]up_tx_out_clk_sel_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 tx_diffctrl" *) input [4:0]up_tx_diffctrl_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 tx_postcursor" *) input [4:0]up_tx_postcursor_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 tx_precursor" *) input [4:0]up_tx_precursor_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 enb" *) input up_tx_enb_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 addr" *) input [11:0]up_tx_addr_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 wr" *) input up_tx_wr_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 wdata" *) input [15:0]up_tx_wdata_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 rdata" *) output [15:0]up_tx_rdata_0;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 ready" *) output up_tx_ready_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 cpll_ref_clk_1 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME cpll_ref_clk_1, ASSOCIATED_RESET up_rx_rst_1:up_tx_rst_1, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) input cpll_ref_clk_1;
  input up_cpll_rst_1;
  input rx_1_p;
  input rx_1_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 rx_out_clk_1 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rx_out_clk_1, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) output rx_out_clk_1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 rx_clk_1 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rx_clk_1, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) input rx_clk_1;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_1 rxcharisk" *) output [3:0]rx_charisk_1;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_1 rxdisperr" *) output [3:0]rx_disperr_1;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_1 rxnotintable" *) output [3:0]rx_notintable_1;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_1 rxdata" *) output [31:0]rx_data_1;
  input rx_calign_1;
  output tx_1_p;
  output tx_1_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 tx_out_clk_1 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME tx_out_clk_1, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) output tx_out_clk_1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 tx_clk_1 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME tx_clk_1, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) input tx_clk_1;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_tx_bus:1.0 tx_1 txcharisk" *) input [3:0]tx_charisk_1;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_tx_bus:1.0 tx_1 txdata" *) input [31:0]tx_data_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_1 enb" *) input up_es_enb_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_1 addr" *) input [11:0]up_es_addr_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_1 wr" *) input up_es_wr_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_1 wdata" *) input [15:0]up_es_wdata_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_1 rdata" *) output [15:0]up_es_rdata_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_1 ready" *) output up_es_ready_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_1 reset" *) input up_es_reset_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 pll_locked" *) output up_rx_pll_locked_1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 up_rx_rst_1 RST, analog.com:interface:if_xcvr_ch:1.0 up_rx_1 rst" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME up_rx_rst_1, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input up_rx_rst_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 user_ready" *) input up_rx_user_ready_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 rst_done" *) output up_rx_rst_done_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 lpm_dfe_n" *) input up_rx_lpm_dfe_n_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 rate" *) input [2:0]up_rx_rate_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 sys_clk_sel" *) input [1:0]up_rx_sys_clk_sel_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 out_clk_sel" *) input [2:0]up_rx_out_clk_sel_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 enb" *) input up_rx_enb_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 addr" *) input [11:0]up_rx_addr_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 wr" *) input up_rx_wr_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 wdata" *) input [15:0]up_rx_wdata_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 rdata" *) output [15:0]up_rx_rdata_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 ready" *) output up_rx_ready_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 pll_locked" *) output up_tx_pll_locked_1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 up_tx_rst_1 RST, analog.com:interface:if_xcvr_ch:1.0 up_tx_1 rst" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME up_tx_rst_1, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input up_tx_rst_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 user_ready" *) input up_tx_user_ready_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 rst_done" *) output up_tx_rst_done_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 lpm_dfe_n" *) input up_tx_lpm_dfe_n_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 rate" *) input [2:0]up_tx_rate_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 sys_clk_sel" *) input [1:0]up_tx_sys_clk_sel_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 out_clk_sel" *) input [2:0]up_tx_out_clk_sel_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 tx_diffctrl" *) input [4:0]up_tx_diffctrl_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 tx_postcursor" *) input [4:0]up_tx_postcursor_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 tx_precursor" *) input [4:0]up_tx_precursor_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 enb" *) input up_tx_enb_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 addr" *) input [11:0]up_tx_addr_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 wr" *) input up_tx_wr_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 wdata" *) input [15:0]up_tx_wdata_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 rdata" *) output [15:0]up_tx_rdata_1;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 ready" *) output up_tx_ready_1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 cpll_ref_clk_2 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME cpll_ref_clk_2, ASSOCIATED_RESET up_rx_rst_2:up_tx_rst_2, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) input cpll_ref_clk_2;
  input up_cpll_rst_2;
  input rx_2_p;
  input rx_2_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 rx_out_clk_2 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rx_out_clk_2, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) output rx_out_clk_2;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 rx_clk_2 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rx_clk_2, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) input rx_clk_2;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_2 rxcharisk" *) output [3:0]rx_charisk_2;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_2 rxdisperr" *) output [3:0]rx_disperr_2;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_2 rxnotintable" *) output [3:0]rx_notintable_2;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_2 rxdata" *) output [31:0]rx_data_2;
  input rx_calign_2;
  output tx_2_p;
  output tx_2_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 tx_out_clk_2 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME tx_out_clk_2, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) output tx_out_clk_2;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 tx_clk_2 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME tx_clk_2, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) input tx_clk_2;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_tx_bus:1.0 tx_2 txcharisk" *) input [3:0]tx_charisk_2;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_tx_bus:1.0 tx_2 txdata" *) input [31:0]tx_data_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_2 enb" *) input up_es_enb_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_2 addr" *) input [11:0]up_es_addr_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_2 wr" *) input up_es_wr_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_2 wdata" *) input [15:0]up_es_wdata_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_2 rdata" *) output [15:0]up_es_rdata_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_2 ready" *) output up_es_ready_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_2 reset" *) input up_es_reset_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 pll_locked" *) output up_rx_pll_locked_2;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 up_rx_rst_2 RST, analog.com:interface:if_xcvr_ch:1.0 up_rx_2 rst" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME up_rx_rst_2, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input up_rx_rst_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 user_ready" *) input up_rx_user_ready_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 rst_done" *) output up_rx_rst_done_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 lpm_dfe_n" *) input up_rx_lpm_dfe_n_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 rate" *) input [2:0]up_rx_rate_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 sys_clk_sel" *) input [1:0]up_rx_sys_clk_sel_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 out_clk_sel" *) input [2:0]up_rx_out_clk_sel_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 enb" *) input up_rx_enb_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 addr" *) input [11:0]up_rx_addr_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 wr" *) input up_rx_wr_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 wdata" *) input [15:0]up_rx_wdata_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 rdata" *) output [15:0]up_rx_rdata_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 ready" *) output up_rx_ready_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 pll_locked" *) output up_tx_pll_locked_2;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 up_tx_rst_2 RST, analog.com:interface:if_xcvr_ch:1.0 up_tx_2 rst" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME up_tx_rst_2, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input up_tx_rst_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 user_ready" *) input up_tx_user_ready_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 rst_done" *) output up_tx_rst_done_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 lpm_dfe_n" *) input up_tx_lpm_dfe_n_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 rate" *) input [2:0]up_tx_rate_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 sys_clk_sel" *) input [1:0]up_tx_sys_clk_sel_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 out_clk_sel" *) input [2:0]up_tx_out_clk_sel_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 tx_diffctrl" *) input [4:0]up_tx_diffctrl_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 tx_postcursor" *) input [4:0]up_tx_postcursor_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 tx_precursor" *) input [4:0]up_tx_precursor_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 enb" *) input up_tx_enb_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 addr" *) input [11:0]up_tx_addr_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 wr" *) input up_tx_wr_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 wdata" *) input [15:0]up_tx_wdata_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 rdata" *) output [15:0]up_tx_rdata_2;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 ready" *) output up_tx_ready_2;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 cpll_ref_clk_3 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME cpll_ref_clk_3, ASSOCIATED_RESET up_rx_rst_3:up_tx_rst_3, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) input cpll_ref_clk_3;
  input up_cpll_rst_3;
  input rx_3_p;
  input rx_3_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 rx_out_clk_3 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rx_out_clk_3, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) output rx_out_clk_3;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 rx_clk_3 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rx_clk_3, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) input rx_clk_3;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_3 rxcharisk" *) output [3:0]rx_charisk_3;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_3 rxdisperr" *) output [3:0]rx_disperr_3;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_3 rxnotintable" *) output [3:0]rx_notintable_3;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_3 rxdata" *) output [31:0]rx_data_3;
  input rx_calign_3;
  output tx_3_p;
  output tx_3_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 tx_out_clk_3 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME tx_out_clk_3, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) output tx_out_clk_3;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 tx_clk_3 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME tx_clk_3, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) input tx_clk_3;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_tx_bus:1.0 tx_3 txcharisk" *) input [3:0]tx_charisk_3;
  (* X_INTERFACE_INFO = "xilinx.com:display_jesd204:jesd204_tx_bus:1.0 tx_3 txdata" *) input [31:0]tx_data_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_3 enb" *) input up_es_enb_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_3 addr" *) input [11:0]up_es_addr_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_3 wr" *) input up_es_wr_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_3 wdata" *) input [15:0]up_es_wdata_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_3 rdata" *) output [15:0]up_es_rdata_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_3 ready" *) output up_es_ready_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_cm:1.0 up_es_3 reset" *) input up_es_reset_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 pll_locked" *) output up_rx_pll_locked_3;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 up_rx_rst_3 RST, analog.com:interface:if_xcvr_ch:1.0 up_rx_3 rst" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME up_rx_rst_3, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input up_rx_rst_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 user_ready" *) input up_rx_user_ready_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 rst_done" *) output up_rx_rst_done_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 lpm_dfe_n" *) input up_rx_lpm_dfe_n_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 rate" *) input [2:0]up_rx_rate_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 sys_clk_sel" *) input [1:0]up_rx_sys_clk_sel_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 out_clk_sel" *) input [2:0]up_rx_out_clk_sel_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 enb" *) input up_rx_enb_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 addr" *) input [11:0]up_rx_addr_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 wr" *) input up_rx_wr_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 wdata" *) input [15:0]up_rx_wdata_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 rdata" *) output [15:0]up_rx_rdata_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 ready" *) output up_rx_ready_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 pll_locked" *) output up_tx_pll_locked_3;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 up_tx_rst_3 RST, analog.com:interface:if_xcvr_ch:1.0 up_tx_3 rst" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME up_tx_rst_3, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input up_tx_rst_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 user_ready" *) input up_tx_user_ready_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 rst_done" *) output up_tx_rst_done_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 lpm_dfe_n" *) input up_tx_lpm_dfe_n_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 rate" *) input [2:0]up_tx_rate_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 sys_clk_sel" *) input [1:0]up_tx_sys_clk_sel_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 out_clk_sel" *) input [2:0]up_tx_out_clk_sel_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 tx_diffctrl" *) input [4:0]up_tx_diffctrl_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 tx_postcursor" *) input [4:0]up_tx_postcursor_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 tx_precursor" *) input [4:0]up_tx_precursor_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 enb" *) input up_tx_enb_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 addr" *) input [11:0]up_tx_addr_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 wr" *) input up_tx_wr_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 wdata" *) input [15:0]up_tx_wdata_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 rdata" *) output [15:0]up_tx_rdata_3;
  (* X_INTERFACE_INFO = "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 ready" *) output up_tx_ready_3;

  wire cpll_ref_clk_0;
  wire cpll_ref_clk_1;
  wire cpll_ref_clk_2;
  wire cpll_ref_clk_3;
  wire qpll_ref_clk_0;
  wire rx_0_n;
  wire rx_0_p;
  wire rx_1_n;
  wire rx_1_p;
  wire rx_2_n;
  wire rx_2_p;
  wire rx_3_n;
  wire rx_3_p;
  wire rx_calign_0;
  wire rx_calign_1;
  wire rx_calign_2;
  wire rx_calign_3;
  wire [3:0]rx_charisk_0;
  wire [3:0]rx_charisk_1;
  wire [3:0]rx_charisk_2;
  wire [3:0]rx_charisk_3;
  wire rx_clk_0;
  wire rx_clk_1;
  wire rx_clk_2;
  wire rx_clk_3;
  wire [31:0]rx_data_0;
  wire [31:0]rx_data_1;
  wire [31:0]rx_data_2;
  wire [31:0]rx_data_3;
  wire [3:0]rx_disperr_0;
  wire [3:0]rx_disperr_1;
  wire [3:0]rx_disperr_2;
  wire [3:0]rx_disperr_3;
  wire [3:0]rx_notintable_0;
  wire [3:0]rx_notintable_1;
  wire [3:0]rx_notintable_2;
  wire [3:0]rx_notintable_3;
  wire rx_out_clk_0;
  wire rx_out_clk_1;
  wire rx_out_clk_2;
  wire rx_out_clk_3;
  wire tx_0_n;
  wire tx_0_p;
  wire tx_1_n;
  wire tx_1_p;
  wire tx_2_n;
  wire tx_2_p;
  wire tx_3_n;
  wire tx_3_p;
  wire [3:0]tx_charisk_0;
  wire [3:0]tx_charisk_1;
  wire [3:0]tx_charisk_2;
  wire [3:0]tx_charisk_3;
  wire tx_clk_0;
  wire tx_clk_1;
  wire tx_clk_2;
  wire tx_clk_3;
  wire [31:0]tx_data_0;
  wire [31:0]tx_data_1;
  wire [31:0]tx_data_2;
  wire [31:0]tx_data_3;
  wire tx_out_clk_0;
  wire tx_out_clk_1;
  wire tx_out_clk_2;
  wire tx_out_clk_3;
  wire up_clk;
  wire [11:0]up_cm_addr_0;
  wire up_cm_enb_0;
  wire [15:0]up_cm_rdata_0;
  wire up_cm_ready_0;
  wire [15:0]up_cm_wdata_0;
  wire up_cm_wr_0;
  wire up_cpll_rst_0;
  wire up_cpll_rst_1;
  wire up_cpll_rst_2;
  wire up_cpll_rst_3;
  wire [11:0]up_es_addr_0;
  wire [11:0]up_es_addr_1;
  wire [11:0]up_es_addr_2;
  wire [11:0]up_es_addr_3;
  wire up_es_enb_0;
  wire up_es_enb_1;
  wire up_es_enb_2;
  wire up_es_enb_3;
  wire [15:0]up_es_rdata_0;
  wire [15:0]up_es_rdata_1;
  wire [15:0]up_es_rdata_2;
  wire [15:0]up_es_rdata_3;
  wire up_es_ready_0;
  wire up_es_ready_1;
  wire up_es_ready_2;
  wire up_es_ready_3;
  wire up_es_reset_0;
  wire up_es_reset_1;
  wire up_es_reset_2;
  wire up_es_reset_3;
  wire [15:0]up_es_wdata_0;
  wire [15:0]up_es_wdata_1;
  wire [15:0]up_es_wdata_2;
  wire [15:0]up_es_wdata_3;
  wire up_es_wr_0;
  wire up_es_wr_1;
  wire up_es_wr_2;
  wire up_es_wr_3;
  wire up_qpll_rst_0;
  wire up_rstn;
  wire [11:0]up_rx_addr_0;
  wire [11:0]up_rx_addr_1;
  wire [11:0]up_rx_addr_2;
  wire [11:0]up_rx_addr_3;
  wire up_rx_enb_0;
  wire up_rx_enb_1;
  wire up_rx_enb_2;
  wire up_rx_enb_3;
  wire up_rx_lpm_dfe_n_0;
  wire up_rx_lpm_dfe_n_1;
  wire up_rx_lpm_dfe_n_2;
  wire up_rx_lpm_dfe_n_3;
  wire [2:0]up_rx_out_clk_sel_0;
  wire [2:0]up_rx_out_clk_sel_1;
  wire [2:0]up_rx_out_clk_sel_2;
  wire [2:0]up_rx_out_clk_sel_3;
  wire up_rx_pll_locked_0;
  wire up_rx_pll_locked_1;
  wire up_rx_pll_locked_2;
  wire up_rx_pll_locked_3;
  wire [2:0]up_rx_rate_0;
  wire [2:0]up_rx_rate_1;
  wire [2:0]up_rx_rate_2;
  wire [2:0]up_rx_rate_3;
  wire [15:0]up_rx_rdata_0;
  wire [15:0]up_rx_rdata_1;
  wire [15:0]up_rx_rdata_2;
  wire [15:0]up_rx_rdata_3;
  wire up_rx_ready_0;
  wire up_rx_ready_1;
  wire up_rx_ready_2;
  wire up_rx_ready_3;
  wire up_rx_rst_0;
  wire up_rx_rst_1;
  wire up_rx_rst_2;
  wire up_rx_rst_3;
  wire up_rx_rst_done_0;
  wire up_rx_rst_done_1;
  wire up_rx_rst_done_2;
  wire up_rx_rst_done_3;
  wire [1:0]up_rx_sys_clk_sel_0;
  wire [1:0]up_rx_sys_clk_sel_1;
  wire [1:0]up_rx_sys_clk_sel_2;
  wire [1:0]up_rx_sys_clk_sel_3;
  wire up_rx_user_ready_0;
  wire up_rx_user_ready_1;
  wire up_rx_user_ready_2;
  wire up_rx_user_ready_3;
  wire [15:0]up_rx_wdata_0;
  wire [15:0]up_rx_wdata_1;
  wire [15:0]up_rx_wdata_2;
  wire [15:0]up_rx_wdata_3;
  wire up_rx_wr_0;
  wire up_rx_wr_1;
  wire up_rx_wr_2;
  wire up_rx_wr_3;
  wire [11:0]up_tx_addr_0;
  wire [11:0]up_tx_addr_1;
  wire [11:0]up_tx_addr_2;
  wire [11:0]up_tx_addr_3;
  wire [4:0]up_tx_diffctrl_0;
  wire [4:0]up_tx_diffctrl_1;
  wire [4:0]up_tx_diffctrl_2;
  wire [4:0]up_tx_diffctrl_3;
  wire up_tx_enb_0;
  wire up_tx_enb_1;
  wire up_tx_enb_2;
  wire up_tx_enb_3;
  wire up_tx_lpm_dfe_n_0;
  wire up_tx_lpm_dfe_n_1;
  wire up_tx_lpm_dfe_n_2;
  wire up_tx_lpm_dfe_n_3;
  wire [2:0]up_tx_out_clk_sel_0;
  wire [2:0]up_tx_out_clk_sel_1;
  wire [2:0]up_tx_out_clk_sel_2;
  wire [2:0]up_tx_out_clk_sel_3;
  wire up_tx_pll_locked_0;
  wire up_tx_pll_locked_1;
  wire up_tx_pll_locked_2;
  wire up_tx_pll_locked_3;
  wire [4:0]up_tx_postcursor_0;
  wire [4:0]up_tx_postcursor_1;
  wire [4:0]up_tx_postcursor_2;
  wire [4:0]up_tx_postcursor_3;
  wire [4:0]up_tx_precursor_0;
  wire [4:0]up_tx_precursor_1;
  wire [4:0]up_tx_precursor_2;
  wire [4:0]up_tx_precursor_3;
  wire [2:0]up_tx_rate_0;
  wire [2:0]up_tx_rate_1;
  wire [2:0]up_tx_rate_2;
  wire [2:0]up_tx_rate_3;
  wire [15:0]up_tx_rdata_0;
  wire [15:0]up_tx_rdata_1;
  wire [15:0]up_tx_rdata_2;
  wire [15:0]up_tx_rdata_3;
  wire up_tx_ready_0;
  wire up_tx_ready_1;
  wire up_tx_ready_2;
  wire up_tx_ready_3;
  wire up_tx_rst_0;
  wire up_tx_rst_1;
  wire up_tx_rst_2;
  wire up_tx_rst_3;
  wire up_tx_rst_done_0;
  wire up_tx_rst_done_1;
  wire up_tx_rst_done_2;
  wire up_tx_rst_done_3;
  wire [1:0]up_tx_sys_clk_sel_0;
  wire [1:0]up_tx_sys_clk_sel_1;
  wire [1:0]up_tx_sys_clk_sel_2;
  wire [1:0]up_tx_sys_clk_sel_3;
  wire up_tx_user_ready_0;
  wire up_tx_user_ready_1;
  wire up_tx_user_ready_2;
  wire up_tx_user_ready_3;
  wire [15:0]up_tx_wdata_0;
  wire [15:0]up_tx_wdata_1;
  wire [15:0]up_tx_wdata_2;
  wire [15:0]up_tx_wdata_3;
  wire up_tx_wr_0;
  wire up_tx_wr_1;
  wire up_tx_wr_2;
  wire up_tx_wr_3;
  wire NLW_inst_rx_out_clk_10_UNCONNECTED;
  wire NLW_inst_rx_out_clk_11_UNCONNECTED;
  wire NLW_inst_rx_out_clk_12_UNCONNECTED;
  wire NLW_inst_rx_out_clk_13_UNCONNECTED;
  wire NLW_inst_rx_out_clk_14_UNCONNECTED;
  wire NLW_inst_rx_out_clk_15_UNCONNECTED;
  wire NLW_inst_rx_out_clk_4_UNCONNECTED;
  wire NLW_inst_rx_out_clk_5_UNCONNECTED;
  wire NLW_inst_rx_out_clk_6_UNCONNECTED;
  wire NLW_inst_rx_out_clk_7_UNCONNECTED;
  wire NLW_inst_rx_out_clk_8_UNCONNECTED;
  wire NLW_inst_rx_out_clk_9_UNCONNECTED;
  wire NLW_inst_tx_10_n_UNCONNECTED;
  wire NLW_inst_tx_10_p_UNCONNECTED;
  wire NLW_inst_tx_11_n_UNCONNECTED;
  wire NLW_inst_tx_11_p_UNCONNECTED;
  wire NLW_inst_tx_12_n_UNCONNECTED;
  wire NLW_inst_tx_12_p_UNCONNECTED;
  wire NLW_inst_tx_13_n_UNCONNECTED;
  wire NLW_inst_tx_13_p_UNCONNECTED;
  wire NLW_inst_tx_14_n_UNCONNECTED;
  wire NLW_inst_tx_14_p_UNCONNECTED;
  wire NLW_inst_tx_15_n_UNCONNECTED;
  wire NLW_inst_tx_15_p_UNCONNECTED;
  wire NLW_inst_tx_4_n_UNCONNECTED;
  wire NLW_inst_tx_4_p_UNCONNECTED;
  wire NLW_inst_tx_5_n_UNCONNECTED;
  wire NLW_inst_tx_5_p_UNCONNECTED;
  wire NLW_inst_tx_6_n_UNCONNECTED;
  wire NLW_inst_tx_6_p_UNCONNECTED;
  wire NLW_inst_tx_7_n_UNCONNECTED;
  wire NLW_inst_tx_7_p_UNCONNECTED;
  wire NLW_inst_tx_8_n_UNCONNECTED;
  wire NLW_inst_tx_8_p_UNCONNECTED;
  wire NLW_inst_tx_9_n_UNCONNECTED;
  wire NLW_inst_tx_9_p_UNCONNECTED;
  wire NLW_inst_tx_out_clk_10_UNCONNECTED;
  wire NLW_inst_tx_out_clk_11_UNCONNECTED;
  wire NLW_inst_tx_out_clk_12_UNCONNECTED;
  wire NLW_inst_tx_out_clk_13_UNCONNECTED;
  wire NLW_inst_tx_out_clk_14_UNCONNECTED;
  wire NLW_inst_tx_out_clk_15_UNCONNECTED;
  wire NLW_inst_tx_out_clk_4_UNCONNECTED;
  wire NLW_inst_tx_out_clk_5_UNCONNECTED;
  wire NLW_inst_tx_out_clk_6_UNCONNECTED;
  wire NLW_inst_tx_out_clk_7_UNCONNECTED;
  wire NLW_inst_tx_out_clk_8_UNCONNECTED;
  wire NLW_inst_tx_out_clk_9_UNCONNECTED;
  wire NLW_inst_up_cm_ready_12_UNCONNECTED;
  wire NLW_inst_up_cm_ready_4_UNCONNECTED;
  wire NLW_inst_up_cm_ready_8_UNCONNECTED;
  wire NLW_inst_up_es_ready_10_UNCONNECTED;
  wire NLW_inst_up_es_ready_11_UNCONNECTED;
  wire NLW_inst_up_es_ready_12_UNCONNECTED;
  wire NLW_inst_up_es_ready_13_UNCONNECTED;
  wire NLW_inst_up_es_ready_14_UNCONNECTED;
  wire NLW_inst_up_es_ready_15_UNCONNECTED;
  wire NLW_inst_up_es_ready_4_UNCONNECTED;
  wire NLW_inst_up_es_ready_5_UNCONNECTED;
  wire NLW_inst_up_es_ready_6_UNCONNECTED;
  wire NLW_inst_up_es_ready_7_UNCONNECTED;
  wire NLW_inst_up_es_ready_8_UNCONNECTED;
  wire NLW_inst_up_es_ready_9_UNCONNECTED;
  wire NLW_inst_up_rx_pll_locked_10_UNCONNECTED;
  wire NLW_inst_up_rx_pll_locked_11_UNCONNECTED;
  wire NLW_inst_up_rx_pll_locked_12_UNCONNECTED;
  wire NLW_inst_up_rx_pll_locked_13_UNCONNECTED;
  wire NLW_inst_up_rx_pll_locked_14_UNCONNECTED;
  wire NLW_inst_up_rx_pll_locked_15_UNCONNECTED;
  wire NLW_inst_up_rx_pll_locked_4_UNCONNECTED;
  wire NLW_inst_up_rx_pll_locked_5_UNCONNECTED;
  wire NLW_inst_up_rx_pll_locked_6_UNCONNECTED;
  wire NLW_inst_up_rx_pll_locked_7_UNCONNECTED;
  wire NLW_inst_up_rx_pll_locked_8_UNCONNECTED;
  wire NLW_inst_up_rx_pll_locked_9_UNCONNECTED;
  wire NLW_inst_up_rx_ready_10_UNCONNECTED;
  wire NLW_inst_up_rx_ready_11_UNCONNECTED;
  wire NLW_inst_up_rx_ready_12_UNCONNECTED;
  wire NLW_inst_up_rx_ready_13_UNCONNECTED;
  wire NLW_inst_up_rx_ready_14_UNCONNECTED;
  wire NLW_inst_up_rx_ready_15_UNCONNECTED;
  wire NLW_inst_up_rx_ready_4_UNCONNECTED;
  wire NLW_inst_up_rx_ready_5_UNCONNECTED;
  wire NLW_inst_up_rx_ready_6_UNCONNECTED;
  wire NLW_inst_up_rx_ready_7_UNCONNECTED;
  wire NLW_inst_up_rx_ready_8_UNCONNECTED;
  wire NLW_inst_up_rx_ready_9_UNCONNECTED;
  wire NLW_inst_up_rx_rst_done_10_UNCONNECTED;
  wire NLW_inst_up_rx_rst_done_11_UNCONNECTED;
  wire NLW_inst_up_rx_rst_done_12_UNCONNECTED;
  wire NLW_inst_up_rx_rst_done_13_UNCONNECTED;
  wire NLW_inst_up_rx_rst_done_14_UNCONNECTED;
  wire NLW_inst_up_rx_rst_done_15_UNCONNECTED;
  wire NLW_inst_up_rx_rst_done_4_UNCONNECTED;
  wire NLW_inst_up_rx_rst_done_5_UNCONNECTED;
  wire NLW_inst_up_rx_rst_done_6_UNCONNECTED;
  wire NLW_inst_up_rx_rst_done_7_UNCONNECTED;
  wire NLW_inst_up_rx_rst_done_8_UNCONNECTED;
  wire NLW_inst_up_rx_rst_done_9_UNCONNECTED;
  wire NLW_inst_up_tx_pll_locked_10_UNCONNECTED;
  wire NLW_inst_up_tx_pll_locked_11_UNCONNECTED;
  wire NLW_inst_up_tx_pll_locked_12_UNCONNECTED;
  wire NLW_inst_up_tx_pll_locked_13_UNCONNECTED;
  wire NLW_inst_up_tx_pll_locked_14_UNCONNECTED;
  wire NLW_inst_up_tx_pll_locked_15_UNCONNECTED;
  wire NLW_inst_up_tx_pll_locked_4_UNCONNECTED;
  wire NLW_inst_up_tx_pll_locked_5_UNCONNECTED;
  wire NLW_inst_up_tx_pll_locked_6_UNCONNECTED;
  wire NLW_inst_up_tx_pll_locked_7_UNCONNECTED;
  wire NLW_inst_up_tx_pll_locked_8_UNCONNECTED;
  wire NLW_inst_up_tx_pll_locked_9_UNCONNECTED;
  wire NLW_inst_up_tx_ready_10_UNCONNECTED;
  wire NLW_inst_up_tx_ready_11_UNCONNECTED;
  wire NLW_inst_up_tx_ready_12_UNCONNECTED;
  wire NLW_inst_up_tx_ready_13_UNCONNECTED;
  wire NLW_inst_up_tx_ready_14_UNCONNECTED;
  wire NLW_inst_up_tx_ready_15_UNCONNECTED;
  wire NLW_inst_up_tx_ready_4_UNCONNECTED;
  wire NLW_inst_up_tx_ready_5_UNCONNECTED;
  wire NLW_inst_up_tx_ready_6_UNCONNECTED;
  wire NLW_inst_up_tx_ready_7_UNCONNECTED;
  wire NLW_inst_up_tx_ready_8_UNCONNECTED;
  wire NLW_inst_up_tx_ready_9_UNCONNECTED;
  wire NLW_inst_up_tx_rst_done_10_UNCONNECTED;
  wire NLW_inst_up_tx_rst_done_11_UNCONNECTED;
  wire NLW_inst_up_tx_rst_done_12_UNCONNECTED;
  wire NLW_inst_up_tx_rst_done_13_UNCONNECTED;
  wire NLW_inst_up_tx_rst_done_14_UNCONNECTED;
  wire NLW_inst_up_tx_rst_done_15_UNCONNECTED;
  wire NLW_inst_up_tx_rst_done_4_UNCONNECTED;
  wire NLW_inst_up_tx_rst_done_5_UNCONNECTED;
  wire NLW_inst_up_tx_rst_done_6_UNCONNECTED;
  wire NLW_inst_up_tx_rst_done_7_UNCONNECTED;
  wire NLW_inst_up_tx_rst_done_8_UNCONNECTED;
  wire NLW_inst_up_tx_rst_done_9_UNCONNECTED;
  wire [3:0]NLW_inst_rx_charisk_10_UNCONNECTED;
  wire [3:0]NLW_inst_rx_charisk_11_UNCONNECTED;
  wire [3:0]NLW_inst_rx_charisk_12_UNCONNECTED;
  wire [3:0]NLW_inst_rx_charisk_13_UNCONNECTED;
  wire [3:0]NLW_inst_rx_charisk_14_UNCONNECTED;
  wire [3:0]NLW_inst_rx_charisk_15_UNCONNECTED;
  wire [3:0]NLW_inst_rx_charisk_4_UNCONNECTED;
  wire [3:0]NLW_inst_rx_charisk_5_UNCONNECTED;
  wire [3:0]NLW_inst_rx_charisk_6_UNCONNECTED;
  wire [3:0]NLW_inst_rx_charisk_7_UNCONNECTED;
  wire [3:0]NLW_inst_rx_charisk_8_UNCONNECTED;
  wire [3:0]NLW_inst_rx_charisk_9_UNCONNECTED;
  wire [31:0]NLW_inst_rx_data_10_UNCONNECTED;
  wire [31:0]NLW_inst_rx_data_11_UNCONNECTED;
  wire [31:0]NLW_inst_rx_data_12_UNCONNECTED;
  wire [31:0]NLW_inst_rx_data_13_UNCONNECTED;
  wire [31:0]NLW_inst_rx_data_14_UNCONNECTED;
  wire [31:0]NLW_inst_rx_data_15_UNCONNECTED;
  wire [31:0]NLW_inst_rx_data_4_UNCONNECTED;
  wire [31:0]NLW_inst_rx_data_5_UNCONNECTED;
  wire [31:0]NLW_inst_rx_data_6_UNCONNECTED;
  wire [31:0]NLW_inst_rx_data_7_UNCONNECTED;
  wire [31:0]NLW_inst_rx_data_8_UNCONNECTED;
  wire [31:0]NLW_inst_rx_data_9_UNCONNECTED;
  wire [3:0]NLW_inst_rx_disperr_10_UNCONNECTED;
  wire [3:0]NLW_inst_rx_disperr_11_UNCONNECTED;
  wire [3:0]NLW_inst_rx_disperr_12_UNCONNECTED;
  wire [3:0]NLW_inst_rx_disperr_13_UNCONNECTED;
  wire [3:0]NLW_inst_rx_disperr_14_UNCONNECTED;
  wire [3:0]NLW_inst_rx_disperr_15_UNCONNECTED;
  wire [3:0]NLW_inst_rx_disperr_4_UNCONNECTED;
  wire [3:0]NLW_inst_rx_disperr_5_UNCONNECTED;
  wire [3:0]NLW_inst_rx_disperr_6_UNCONNECTED;
  wire [3:0]NLW_inst_rx_disperr_7_UNCONNECTED;
  wire [3:0]NLW_inst_rx_disperr_8_UNCONNECTED;
  wire [3:0]NLW_inst_rx_disperr_9_UNCONNECTED;
  wire [3:0]NLW_inst_rx_notintable_10_UNCONNECTED;
  wire [3:0]NLW_inst_rx_notintable_11_UNCONNECTED;
  wire [3:0]NLW_inst_rx_notintable_12_UNCONNECTED;
  wire [3:0]NLW_inst_rx_notintable_13_UNCONNECTED;
  wire [3:0]NLW_inst_rx_notintable_14_UNCONNECTED;
  wire [3:0]NLW_inst_rx_notintable_15_UNCONNECTED;
  wire [3:0]NLW_inst_rx_notintable_4_UNCONNECTED;
  wire [3:0]NLW_inst_rx_notintable_5_UNCONNECTED;
  wire [3:0]NLW_inst_rx_notintable_6_UNCONNECTED;
  wire [3:0]NLW_inst_rx_notintable_7_UNCONNECTED;
  wire [3:0]NLW_inst_rx_notintable_8_UNCONNECTED;
  wire [3:0]NLW_inst_rx_notintable_9_UNCONNECTED;
  wire [15:0]NLW_inst_up_cm_rdata_12_UNCONNECTED;
  wire [15:0]NLW_inst_up_cm_rdata_4_UNCONNECTED;
  wire [15:0]NLW_inst_up_cm_rdata_8_UNCONNECTED;
  wire [15:0]NLW_inst_up_es_rdata_10_UNCONNECTED;
  wire [15:0]NLW_inst_up_es_rdata_11_UNCONNECTED;
  wire [15:0]NLW_inst_up_es_rdata_12_UNCONNECTED;
  wire [15:0]NLW_inst_up_es_rdata_13_UNCONNECTED;
  wire [15:0]NLW_inst_up_es_rdata_14_UNCONNECTED;
  wire [15:0]NLW_inst_up_es_rdata_15_UNCONNECTED;
  wire [15:0]NLW_inst_up_es_rdata_4_UNCONNECTED;
  wire [15:0]NLW_inst_up_es_rdata_5_UNCONNECTED;
  wire [15:0]NLW_inst_up_es_rdata_6_UNCONNECTED;
  wire [15:0]NLW_inst_up_es_rdata_7_UNCONNECTED;
  wire [15:0]NLW_inst_up_es_rdata_8_UNCONNECTED;
  wire [15:0]NLW_inst_up_es_rdata_9_UNCONNECTED;
  wire [15:0]NLW_inst_up_rx_rdata_10_UNCONNECTED;
  wire [15:0]NLW_inst_up_rx_rdata_11_UNCONNECTED;
  wire [15:0]NLW_inst_up_rx_rdata_12_UNCONNECTED;
  wire [15:0]NLW_inst_up_rx_rdata_13_UNCONNECTED;
  wire [15:0]NLW_inst_up_rx_rdata_14_UNCONNECTED;
  wire [15:0]NLW_inst_up_rx_rdata_15_UNCONNECTED;
  wire [15:0]NLW_inst_up_rx_rdata_4_UNCONNECTED;
  wire [15:0]NLW_inst_up_rx_rdata_5_UNCONNECTED;
  wire [15:0]NLW_inst_up_rx_rdata_6_UNCONNECTED;
  wire [15:0]NLW_inst_up_rx_rdata_7_UNCONNECTED;
  wire [15:0]NLW_inst_up_rx_rdata_8_UNCONNECTED;
  wire [15:0]NLW_inst_up_rx_rdata_9_UNCONNECTED;
  wire [15:0]NLW_inst_up_tx_rdata_10_UNCONNECTED;
  wire [15:0]NLW_inst_up_tx_rdata_11_UNCONNECTED;
  wire [15:0]NLW_inst_up_tx_rdata_12_UNCONNECTED;
  wire [15:0]NLW_inst_up_tx_rdata_13_UNCONNECTED;
  wire [15:0]NLW_inst_up_tx_rdata_14_UNCONNECTED;
  wire [15:0]NLW_inst_up_tx_rdata_15_UNCONNECTED;
  wire [15:0]NLW_inst_up_tx_rdata_4_UNCONNECTED;
  wire [15:0]NLW_inst_up_tx_rdata_5_UNCONNECTED;
  wire [15:0]NLW_inst_up_tx_rdata_6_UNCONNECTED;
  wire [15:0]NLW_inst_up_tx_rdata_7_UNCONNECTED;
  wire [15:0]NLW_inst_up_tx_rdata_8_UNCONNECTED;
  wire [15:0]NLW_inst_up_tx_rdata_9_UNCONNECTED;

  (* A_TXDIFFCTRL = "16'b0000000000010110" *) 
  (* CH_HSPMUX = "16'b0000000000000000" *) 
  (* CPLL_CFG0 = "16'b0000000111111010" *) 
  (* CPLL_CFG1 = "16'b0000000000100011" *) 
  (* CPLL_CFG2 = "16'b0000000000000010" *) 
  (* CPLL_CFG3 = "16'b0000000000000000" *) 
  (* CPLL_FBDIV = "2" *) 
  (* CPLL_FBDIV_4_5 = "5" *) 
  (* NUM_OF_LANES = "4" *) 
  (* POR_CFG = "16'b0000000000000110" *) 
  (* PPF0_CFG = "16'b0000011000000000" *) 
  (* PREIQ_FREQ_BST = "0" *) 
  (* QPLL_CFG = "27'b000011010000000000111000001" *) 
  (* QPLL_CFG0 = "16'b0011001100011100" *) 
  (* QPLL_CFG1 = "16'b1101000000111000" *) 
  (* QPLL_CFG1_G3 = "16'b1101000000111000" *) 
  (* QPLL_CFG2 = "16'b0000111111000000" *) 
  (* QPLL_CFG2_G3 = "16'b0000111111000000" *) 
  (* QPLL_CFG3 = "16'b0000000100100000" *) 
  (* QPLL_CFG4 = "16'b0000000000000011" *) 
  (* QPLL_CP = "16'b0000000001111111" *) 
  (* QPLL_CP_G3 = "16'b0000000000011111" *) 
  (* QPLL_FBDIV = "10'b0000110000" *) 
  (* QPLL_FBDIV_RATIO = "1" *) 
  (* QPLL_LPF = "16'b0000000100110111" *) 
  (* QPLL_REFCLK_DIV = "1" *) 
  (* RTX_BUF_CML_CTRL = "3'b000" *) 
  (* RXCDR_CFG0 = "16'b0000000000000010" *) 
  (* RXCDR_CFG2 = "16'b0000001001101001" *) 
  (* RXCDR_CFG2_GEN2 = "10'b1001100101" *) 
  (* RXCDR_CFG2_GEN4 = "16'b0000000010110100" *) 
  (* RXCDR_CFG3 = "16'b0000000000010010" *) 
  (* RXCDR_CFG3_GEN2 = "6'b011010" *) 
  (* RXCDR_CFG3_GEN3 = "16'b0000000000010010" *) 
  (* RXCDR_CFG3_GEN4 = "16'b0000000000100100" *) 
  (* RXPI_CFG0 = "16'b0000000000000000" *) 
  (* RXPI_CFG1 = "16'b0000000000000000" *) 
  (* RX_CDR_CFG = "73'b0000010110000000000000000001000111111111100010000010000000000000000100000" *) 
  (* RX_CLK25_DIV = "20" *) 
  (* RX_DFE_LPM_CFG = "16'b0000000100000100" *) 
  (* RX_LANE_INVERT = "0" *) 
  (* RX_NUM_OF_LANES = "4" *) 
  (* RX_OUT_DIV = "1" *) 
  (* RX_PMA_CFG = "1994880" *) 
  (* RX_WIDEMODE_CDR = "2'b00" *) 
  (* RX_XMODE_SEL = "1'b1" *) 
  (* TXDRV_FREQBAND = "0" *) 
  (* TXFE_CFG1 = "16'b0110110000000000" *) 
  (* TXFE_CFG2 = "16'b0110110000000000" *) 
  (* TXFE_CFG3 = "16'b0110110000000000" *) 
  (* TXPI_CFG = "16'b0000000001010100" *) 
  (* TXPI_CFG0 = "16'b0000001100000000" *) 
  (* TXPI_CFG1 = "16'b0001000000000000" *) 
  (* TX_CLK25_DIV = "20" *) 
  (* TX_LANE_INVERT = "0" *) 
  (* TX_NUM_OF_LANES = "4" *) 
  (* TX_OUT_DIV = "1" *) 
  (* TX_PI_BIASSET = "16'b0000000000000001" *) 
  (* XCVR_TYPE = "2" *) 
  util_adxcvr_0_util_adxcvr inst
       (.cpll_ref_clk_0(cpll_ref_clk_0),
        .cpll_ref_clk_1(cpll_ref_clk_1),
        .cpll_ref_clk_10(1'b0),
        .cpll_ref_clk_11(1'b0),
        .cpll_ref_clk_12(1'b0),
        .cpll_ref_clk_13(1'b0),
        .cpll_ref_clk_14(1'b0),
        .cpll_ref_clk_15(1'b0),
        .cpll_ref_clk_2(cpll_ref_clk_2),
        .cpll_ref_clk_3(cpll_ref_clk_3),
        .cpll_ref_clk_4(1'b0),
        .cpll_ref_clk_5(1'b0),
        .cpll_ref_clk_6(1'b0),
        .cpll_ref_clk_7(1'b0),
        .cpll_ref_clk_8(1'b0),
        .cpll_ref_clk_9(1'b0),
        .qpll_ref_clk_0(qpll_ref_clk_0),
        .qpll_ref_clk_12(1'b0),
        .qpll_ref_clk_4(1'b0),
        .qpll_ref_clk_8(1'b0),
        .rx_0_n(rx_0_n),
        .rx_0_p(rx_0_p),
        .rx_10_n(1'b0),
        .rx_10_p(1'b0),
        .rx_11_n(1'b0),
        .rx_11_p(1'b0),
        .rx_12_n(1'b0),
        .rx_12_p(1'b0),
        .rx_13_n(1'b0),
        .rx_13_p(1'b0),
        .rx_14_n(1'b0),
        .rx_14_p(1'b0),
        .rx_15_n(1'b0),
        .rx_15_p(1'b0),
        .rx_1_n(rx_1_n),
        .rx_1_p(rx_1_p),
        .rx_2_n(rx_2_n),
        .rx_2_p(rx_2_p),
        .rx_3_n(rx_3_n),
        .rx_3_p(rx_3_p),
        .rx_4_n(1'b0),
        .rx_4_p(1'b0),
        .rx_5_n(1'b0),
        .rx_5_p(1'b0),
        .rx_6_n(1'b0),
        .rx_6_p(1'b0),
        .rx_7_n(1'b0),
        .rx_7_p(1'b0),
        .rx_8_n(1'b0),
        .rx_8_p(1'b0),
        .rx_9_n(1'b0),
        .rx_9_p(1'b0),
        .rx_calign_0(rx_calign_0),
        .rx_calign_1(rx_calign_1),
        .rx_calign_10(1'b0),
        .rx_calign_11(1'b0),
        .rx_calign_12(1'b0),
        .rx_calign_13(1'b0),
        .rx_calign_14(1'b0),
        .rx_calign_15(1'b0),
        .rx_calign_2(rx_calign_2),
        .rx_calign_3(rx_calign_3),
        .rx_calign_4(1'b0),
        .rx_calign_5(1'b0),
        .rx_calign_6(1'b0),
        .rx_calign_7(1'b0),
        .rx_calign_8(1'b0),
        .rx_calign_9(1'b0),
        .rx_charisk_0(rx_charisk_0),
        .rx_charisk_1(rx_charisk_1),
        .rx_charisk_10(NLW_inst_rx_charisk_10_UNCONNECTED[3:0]),
        .rx_charisk_11(NLW_inst_rx_charisk_11_UNCONNECTED[3:0]),
        .rx_charisk_12(NLW_inst_rx_charisk_12_UNCONNECTED[3:0]),
        .rx_charisk_13(NLW_inst_rx_charisk_13_UNCONNECTED[3:0]),
        .rx_charisk_14(NLW_inst_rx_charisk_14_UNCONNECTED[3:0]),
        .rx_charisk_15(NLW_inst_rx_charisk_15_UNCONNECTED[3:0]),
        .rx_charisk_2(rx_charisk_2),
        .rx_charisk_3(rx_charisk_3),
        .rx_charisk_4(NLW_inst_rx_charisk_4_UNCONNECTED[3:0]),
        .rx_charisk_5(NLW_inst_rx_charisk_5_UNCONNECTED[3:0]),
        .rx_charisk_6(NLW_inst_rx_charisk_6_UNCONNECTED[3:0]),
        .rx_charisk_7(NLW_inst_rx_charisk_7_UNCONNECTED[3:0]),
        .rx_charisk_8(NLW_inst_rx_charisk_8_UNCONNECTED[3:0]),
        .rx_charisk_9(NLW_inst_rx_charisk_9_UNCONNECTED[3:0]),
        .rx_clk_0(rx_clk_0),
        .rx_clk_1(rx_clk_1),
        .rx_clk_10(1'b0),
        .rx_clk_11(1'b0),
        .rx_clk_12(1'b0),
        .rx_clk_13(1'b0),
        .rx_clk_14(1'b0),
        .rx_clk_15(1'b0),
        .rx_clk_2(rx_clk_2),
        .rx_clk_3(rx_clk_3),
        .rx_clk_4(1'b0),
        .rx_clk_5(1'b0),
        .rx_clk_6(1'b0),
        .rx_clk_7(1'b0),
        .rx_clk_8(1'b0),
        .rx_clk_9(1'b0),
        .rx_data_0(rx_data_0),
        .rx_data_1(rx_data_1),
        .rx_data_10(NLW_inst_rx_data_10_UNCONNECTED[31:0]),
        .rx_data_11(NLW_inst_rx_data_11_UNCONNECTED[31:0]),
        .rx_data_12(NLW_inst_rx_data_12_UNCONNECTED[31:0]),
        .rx_data_13(NLW_inst_rx_data_13_UNCONNECTED[31:0]),
        .rx_data_14(NLW_inst_rx_data_14_UNCONNECTED[31:0]),
        .rx_data_15(NLW_inst_rx_data_15_UNCONNECTED[31:0]),
        .rx_data_2(rx_data_2),
        .rx_data_3(rx_data_3),
        .rx_data_4(NLW_inst_rx_data_4_UNCONNECTED[31:0]),
        .rx_data_5(NLW_inst_rx_data_5_UNCONNECTED[31:0]),
        .rx_data_6(NLW_inst_rx_data_6_UNCONNECTED[31:0]),
        .rx_data_7(NLW_inst_rx_data_7_UNCONNECTED[31:0]),
        .rx_data_8(NLW_inst_rx_data_8_UNCONNECTED[31:0]),
        .rx_data_9(NLW_inst_rx_data_9_UNCONNECTED[31:0]),
        .rx_disperr_0(rx_disperr_0),
        .rx_disperr_1(rx_disperr_1),
        .rx_disperr_10(NLW_inst_rx_disperr_10_UNCONNECTED[3:0]),
        .rx_disperr_11(NLW_inst_rx_disperr_11_UNCONNECTED[3:0]),
        .rx_disperr_12(NLW_inst_rx_disperr_12_UNCONNECTED[3:0]),
        .rx_disperr_13(NLW_inst_rx_disperr_13_UNCONNECTED[3:0]),
        .rx_disperr_14(NLW_inst_rx_disperr_14_UNCONNECTED[3:0]),
        .rx_disperr_15(NLW_inst_rx_disperr_15_UNCONNECTED[3:0]),
        .rx_disperr_2(rx_disperr_2),
        .rx_disperr_3(rx_disperr_3),
        .rx_disperr_4(NLW_inst_rx_disperr_4_UNCONNECTED[3:0]),
        .rx_disperr_5(NLW_inst_rx_disperr_5_UNCONNECTED[3:0]),
        .rx_disperr_6(NLW_inst_rx_disperr_6_UNCONNECTED[3:0]),
        .rx_disperr_7(NLW_inst_rx_disperr_7_UNCONNECTED[3:0]),
        .rx_disperr_8(NLW_inst_rx_disperr_8_UNCONNECTED[3:0]),
        .rx_disperr_9(NLW_inst_rx_disperr_9_UNCONNECTED[3:0]),
        .rx_notintable_0(rx_notintable_0),
        .rx_notintable_1(rx_notintable_1),
        .rx_notintable_10(NLW_inst_rx_notintable_10_UNCONNECTED[3:0]),
        .rx_notintable_11(NLW_inst_rx_notintable_11_UNCONNECTED[3:0]),
        .rx_notintable_12(NLW_inst_rx_notintable_12_UNCONNECTED[3:0]),
        .rx_notintable_13(NLW_inst_rx_notintable_13_UNCONNECTED[3:0]),
        .rx_notintable_14(NLW_inst_rx_notintable_14_UNCONNECTED[3:0]),
        .rx_notintable_15(NLW_inst_rx_notintable_15_UNCONNECTED[3:0]),
        .rx_notintable_2(rx_notintable_2),
        .rx_notintable_3(rx_notintable_3),
        .rx_notintable_4(NLW_inst_rx_notintable_4_UNCONNECTED[3:0]),
        .rx_notintable_5(NLW_inst_rx_notintable_5_UNCONNECTED[3:0]),
        .rx_notintable_6(NLW_inst_rx_notintable_6_UNCONNECTED[3:0]),
        .rx_notintable_7(NLW_inst_rx_notintable_7_UNCONNECTED[3:0]),
        .rx_notintable_8(NLW_inst_rx_notintable_8_UNCONNECTED[3:0]),
        .rx_notintable_9(NLW_inst_rx_notintable_9_UNCONNECTED[3:0]),
        .rx_out_clk_0(rx_out_clk_0),
        .rx_out_clk_1(rx_out_clk_1),
        .rx_out_clk_10(NLW_inst_rx_out_clk_10_UNCONNECTED),
        .rx_out_clk_11(NLW_inst_rx_out_clk_11_UNCONNECTED),
        .rx_out_clk_12(NLW_inst_rx_out_clk_12_UNCONNECTED),
        .rx_out_clk_13(NLW_inst_rx_out_clk_13_UNCONNECTED),
        .rx_out_clk_14(NLW_inst_rx_out_clk_14_UNCONNECTED),
        .rx_out_clk_15(NLW_inst_rx_out_clk_15_UNCONNECTED),
        .rx_out_clk_2(rx_out_clk_2),
        .rx_out_clk_3(rx_out_clk_3),
        .rx_out_clk_4(NLW_inst_rx_out_clk_4_UNCONNECTED),
        .rx_out_clk_5(NLW_inst_rx_out_clk_5_UNCONNECTED),
        .rx_out_clk_6(NLW_inst_rx_out_clk_6_UNCONNECTED),
        .rx_out_clk_7(NLW_inst_rx_out_clk_7_UNCONNECTED),
        .rx_out_clk_8(NLW_inst_rx_out_clk_8_UNCONNECTED),
        .rx_out_clk_9(NLW_inst_rx_out_clk_9_UNCONNECTED),
        .tx_0_n(tx_0_n),
        .tx_0_p(tx_0_p),
        .tx_10_n(NLW_inst_tx_10_n_UNCONNECTED),
        .tx_10_p(NLW_inst_tx_10_p_UNCONNECTED),
        .tx_11_n(NLW_inst_tx_11_n_UNCONNECTED),
        .tx_11_p(NLW_inst_tx_11_p_UNCONNECTED),
        .tx_12_n(NLW_inst_tx_12_n_UNCONNECTED),
        .tx_12_p(NLW_inst_tx_12_p_UNCONNECTED),
        .tx_13_n(NLW_inst_tx_13_n_UNCONNECTED),
        .tx_13_p(NLW_inst_tx_13_p_UNCONNECTED),
        .tx_14_n(NLW_inst_tx_14_n_UNCONNECTED),
        .tx_14_p(NLW_inst_tx_14_p_UNCONNECTED),
        .tx_15_n(NLW_inst_tx_15_n_UNCONNECTED),
        .tx_15_p(NLW_inst_tx_15_p_UNCONNECTED),
        .tx_1_n(tx_1_n),
        .tx_1_p(tx_1_p),
        .tx_2_n(tx_2_n),
        .tx_2_p(tx_2_p),
        .tx_3_n(tx_3_n),
        .tx_3_p(tx_3_p),
        .tx_4_n(NLW_inst_tx_4_n_UNCONNECTED),
        .tx_4_p(NLW_inst_tx_4_p_UNCONNECTED),
        .tx_5_n(NLW_inst_tx_5_n_UNCONNECTED),
        .tx_5_p(NLW_inst_tx_5_p_UNCONNECTED),
        .tx_6_n(NLW_inst_tx_6_n_UNCONNECTED),
        .tx_6_p(NLW_inst_tx_6_p_UNCONNECTED),
        .tx_7_n(NLW_inst_tx_7_n_UNCONNECTED),
        .tx_7_p(NLW_inst_tx_7_p_UNCONNECTED),
        .tx_8_n(NLW_inst_tx_8_n_UNCONNECTED),
        .tx_8_p(NLW_inst_tx_8_p_UNCONNECTED),
        .tx_9_n(NLW_inst_tx_9_n_UNCONNECTED),
        .tx_9_p(NLW_inst_tx_9_p_UNCONNECTED),
        .tx_charisk_0(tx_charisk_0),
        .tx_charisk_1(tx_charisk_1),
        .tx_charisk_10({1'b0,1'b0,1'b0,1'b0}),
        .tx_charisk_11({1'b0,1'b0,1'b0,1'b0}),
        .tx_charisk_12({1'b0,1'b0,1'b0,1'b0}),
        .tx_charisk_13({1'b0,1'b0,1'b0,1'b0}),
        .tx_charisk_14({1'b0,1'b0,1'b0,1'b0}),
        .tx_charisk_15({1'b0,1'b0,1'b0,1'b0}),
        .tx_charisk_2(tx_charisk_2),
        .tx_charisk_3(tx_charisk_3),
        .tx_charisk_4({1'b0,1'b0,1'b0,1'b0}),
        .tx_charisk_5({1'b0,1'b0,1'b0,1'b0}),
        .tx_charisk_6({1'b0,1'b0,1'b0,1'b0}),
        .tx_charisk_7({1'b0,1'b0,1'b0,1'b0}),
        .tx_charisk_8({1'b0,1'b0,1'b0,1'b0}),
        .tx_charisk_9({1'b0,1'b0,1'b0,1'b0}),
        .tx_clk_0(tx_clk_0),
        .tx_clk_1(tx_clk_1),
        .tx_clk_10(1'b0),
        .tx_clk_11(1'b0),
        .tx_clk_12(1'b0),
        .tx_clk_13(1'b0),
        .tx_clk_14(1'b0),
        .tx_clk_15(1'b0),
        .tx_clk_2(tx_clk_2),
        .tx_clk_3(tx_clk_3),
        .tx_clk_4(1'b0),
        .tx_clk_5(1'b0),
        .tx_clk_6(1'b0),
        .tx_clk_7(1'b0),
        .tx_clk_8(1'b0),
        .tx_clk_9(1'b0),
        .tx_data_0(tx_data_0),
        .tx_data_1(tx_data_1),
        .tx_data_10({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .tx_data_11({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .tx_data_12({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .tx_data_13({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .tx_data_14({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .tx_data_15({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .tx_data_2(tx_data_2),
        .tx_data_3(tx_data_3),
        .tx_data_4({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .tx_data_5({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .tx_data_6({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .tx_data_7({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .tx_data_8({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .tx_data_9({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .tx_out_clk_0(tx_out_clk_0),
        .tx_out_clk_1(tx_out_clk_1),
        .tx_out_clk_10(NLW_inst_tx_out_clk_10_UNCONNECTED),
        .tx_out_clk_11(NLW_inst_tx_out_clk_11_UNCONNECTED),
        .tx_out_clk_12(NLW_inst_tx_out_clk_12_UNCONNECTED),
        .tx_out_clk_13(NLW_inst_tx_out_clk_13_UNCONNECTED),
        .tx_out_clk_14(NLW_inst_tx_out_clk_14_UNCONNECTED),
        .tx_out_clk_15(NLW_inst_tx_out_clk_15_UNCONNECTED),
        .tx_out_clk_2(tx_out_clk_2),
        .tx_out_clk_3(tx_out_clk_3),
        .tx_out_clk_4(NLW_inst_tx_out_clk_4_UNCONNECTED),
        .tx_out_clk_5(NLW_inst_tx_out_clk_5_UNCONNECTED),
        .tx_out_clk_6(NLW_inst_tx_out_clk_6_UNCONNECTED),
        .tx_out_clk_7(NLW_inst_tx_out_clk_7_UNCONNECTED),
        .tx_out_clk_8(NLW_inst_tx_out_clk_8_UNCONNECTED),
        .tx_out_clk_9(NLW_inst_tx_out_clk_9_UNCONNECTED),
        .up_clk(up_clk),
        .up_cm_addr_0(up_cm_addr_0),
        .up_cm_addr_12({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_cm_addr_4({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_cm_addr_8({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_cm_enb_0(up_cm_enb_0),
        .up_cm_enb_12(1'b0),
        .up_cm_enb_4(1'b0),
        .up_cm_enb_8(1'b0),
        .up_cm_rdata_0(up_cm_rdata_0),
        .up_cm_rdata_12(NLW_inst_up_cm_rdata_12_UNCONNECTED[15:0]),
        .up_cm_rdata_4(NLW_inst_up_cm_rdata_4_UNCONNECTED[15:0]),
        .up_cm_rdata_8(NLW_inst_up_cm_rdata_8_UNCONNECTED[15:0]),
        .up_cm_ready_0(up_cm_ready_0),
        .up_cm_ready_12(NLW_inst_up_cm_ready_12_UNCONNECTED),
        .up_cm_ready_4(NLW_inst_up_cm_ready_4_UNCONNECTED),
        .up_cm_ready_8(NLW_inst_up_cm_ready_8_UNCONNECTED),
        .up_cm_wdata_0(up_cm_wdata_0),
        .up_cm_wdata_12({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_cm_wdata_4({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_cm_wdata_8({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_cm_wr_0(up_cm_wr_0),
        .up_cm_wr_12(1'b0),
        .up_cm_wr_4(1'b0),
        .up_cm_wr_8(1'b0),
        .up_cpll_rst_0(up_cpll_rst_0),
        .up_cpll_rst_1(up_cpll_rst_1),
        .up_cpll_rst_10(1'b0),
        .up_cpll_rst_11(1'b0),
        .up_cpll_rst_12(1'b0),
        .up_cpll_rst_13(1'b0),
        .up_cpll_rst_14(1'b0),
        .up_cpll_rst_15(1'b0),
        .up_cpll_rst_2(up_cpll_rst_2),
        .up_cpll_rst_3(up_cpll_rst_3),
        .up_cpll_rst_4(1'b0),
        .up_cpll_rst_5(1'b0),
        .up_cpll_rst_6(1'b0),
        .up_cpll_rst_7(1'b0),
        .up_cpll_rst_8(1'b0),
        .up_cpll_rst_9(1'b0),
        .up_es_addr_0(up_es_addr_0),
        .up_es_addr_1(up_es_addr_1),
        .up_es_addr_10({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_addr_11({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_addr_12({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_addr_13({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_addr_14({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_addr_15({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_addr_2(up_es_addr_2),
        .up_es_addr_3(up_es_addr_3),
        .up_es_addr_4({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_addr_5({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_addr_6({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_addr_7({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_addr_8({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_addr_9({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_enb_0(up_es_enb_0),
        .up_es_enb_1(up_es_enb_1),
        .up_es_enb_10(1'b0),
        .up_es_enb_11(1'b0),
        .up_es_enb_12(1'b0),
        .up_es_enb_13(1'b0),
        .up_es_enb_14(1'b0),
        .up_es_enb_15(1'b0),
        .up_es_enb_2(up_es_enb_2),
        .up_es_enb_3(up_es_enb_3),
        .up_es_enb_4(1'b0),
        .up_es_enb_5(1'b0),
        .up_es_enb_6(1'b0),
        .up_es_enb_7(1'b0),
        .up_es_enb_8(1'b0),
        .up_es_enb_9(1'b0),
        .up_es_rdata_0(up_es_rdata_0),
        .up_es_rdata_1(up_es_rdata_1),
        .up_es_rdata_10(NLW_inst_up_es_rdata_10_UNCONNECTED[15:0]),
        .up_es_rdata_11(NLW_inst_up_es_rdata_11_UNCONNECTED[15:0]),
        .up_es_rdata_12(NLW_inst_up_es_rdata_12_UNCONNECTED[15:0]),
        .up_es_rdata_13(NLW_inst_up_es_rdata_13_UNCONNECTED[15:0]),
        .up_es_rdata_14(NLW_inst_up_es_rdata_14_UNCONNECTED[15:0]),
        .up_es_rdata_15(NLW_inst_up_es_rdata_15_UNCONNECTED[15:0]),
        .up_es_rdata_2(up_es_rdata_2),
        .up_es_rdata_3(up_es_rdata_3),
        .up_es_rdata_4(NLW_inst_up_es_rdata_4_UNCONNECTED[15:0]),
        .up_es_rdata_5(NLW_inst_up_es_rdata_5_UNCONNECTED[15:0]),
        .up_es_rdata_6(NLW_inst_up_es_rdata_6_UNCONNECTED[15:0]),
        .up_es_rdata_7(NLW_inst_up_es_rdata_7_UNCONNECTED[15:0]),
        .up_es_rdata_8(NLW_inst_up_es_rdata_8_UNCONNECTED[15:0]),
        .up_es_rdata_9(NLW_inst_up_es_rdata_9_UNCONNECTED[15:0]),
        .up_es_ready_0(up_es_ready_0),
        .up_es_ready_1(up_es_ready_1),
        .up_es_ready_10(NLW_inst_up_es_ready_10_UNCONNECTED),
        .up_es_ready_11(NLW_inst_up_es_ready_11_UNCONNECTED),
        .up_es_ready_12(NLW_inst_up_es_ready_12_UNCONNECTED),
        .up_es_ready_13(NLW_inst_up_es_ready_13_UNCONNECTED),
        .up_es_ready_14(NLW_inst_up_es_ready_14_UNCONNECTED),
        .up_es_ready_15(NLW_inst_up_es_ready_15_UNCONNECTED),
        .up_es_ready_2(up_es_ready_2),
        .up_es_ready_3(up_es_ready_3),
        .up_es_ready_4(NLW_inst_up_es_ready_4_UNCONNECTED),
        .up_es_ready_5(NLW_inst_up_es_ready_5_UNCONNECTED),
        .up_es_ready_6(NLW_inst_up_es_ready_6_UNCONNECTED),
        .up_es_ready_7(NLW_inst_up_es_ready_7_UNCONNECTED),
        .up_es_ready_8(NLW_inst_up_es_ready_8_UNCONNECTED),
        .up_es_ready_9(NLW_inst_up_es_ready_9_UNCONNECTED),
        .up_es_reset_0(up_es_reset_0),
        .up_es_reset_1(up_es_reset_1),
        .up_es_reset_10(1'b0),
        .up_es_reset_11(1'b0),
        .up_es_reset_12(1'b0),
        .up_es_reset_13(1'b0),
        .up_es_reset_14(1'b0),
        .up_es_reset_15(1'b0),
        .up_es_reset_2(up_es_reset_2),
        .up_es_reset_3(up_es_reset_3),
        .up_es_reset_4(1'b0),
        .up_es_reset_5(1'b0),
        .up_es_reset_6(1'b0),
        .up_es_reset_7(1'b0),
        .up_es_reset_8(1'b0),
        .up_es_reset_9(1'b0),
        .up_es_wdata_0(up_es_wdata_0),
        .up_es_wdata_1(up_es_wdata_1),
        .up_es_wdata_10({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_wdata_11({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_wdata_12({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_wdata_13({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_wdata_14({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_wdata_15({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_wdata_2(up_es_wdata_2),
        .up_es_wdata_3(up_es_wdata_3),
        .up_es_wdata_4({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_wdata_5({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_wdata_6({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_wdata_7({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_wdata_8({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_wdata_9({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_es_wr_0(up_es_wr_0),
        .up_es_wr_1(up_es_wr_1),
        .up_es_wr_10(1'b0),
        .up_es_wr_11(1'b0),
        .up_es_wr_12(1'b0),
        .up_es_wr_13(1'b0),
        .up_es_wr_14(1'b0),
        .up_es_wr_15(1'b0),
        .up_es_wr_2(up_es_wr_2),
        .up_es_wr_3(up_es_wr_3),
        .up_es_wr_4(1'b0),
        .up_es_wr_5(1'b0),
        .up_es_wr_6(1'b0),
        .up_es_wr_7(1'b0),
        .up_es_wr_8(1'b0),
        .up_es_wr_9(1'b0),
        .up_qpll_rst_0(up_qpll_rst_0),
        .up_qpll_rst_12(1'b0),
        .up_qpll_rst_4(1'b0),
        .up_qpll_rst_8(1'b0),
        .up_rstn(up_rstn),
        .up_rx_addr_0(up_rx_addr_0),
        .up_rx_addr_1(up_rx_addr_1),
        .up_rx_addr_10({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_addr_11({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_addr_12({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_addr_13({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_addr_14({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_addr_15({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_addr_2(up_rx_addr_2),
        .up_rx_addr_3(up_rx_addr_3),
        .up_rx_addr_4({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_addr_5({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_addr_6({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_addr_7({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_addr_8({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_addr_9({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_enb_0(up_rx_enb_0),
        .up_rx_enb_1(up_rx_enb_1),
        .up_rx_enb_10(1'b0),
        .up_rx_enb_11(1'b0),
        .up_rx_enb_12(1'b0),
        .up_rx_enb_13(1'b0),
        .up_rx_enb_14(1'b0),
        .up_rx_enb_15(1'b0),
        .up_rx_enb_2(up_rx_enb_2),
        .up_rx_enb_3(up_rx_enb_3),
        .up_rx_enb_4(1'b0),
        .up_rx_enb_5(1'b0),
        .up_rx_enb_6(1'b0),
        .up_rx_enb_7(1'b0),
        .up_rx_enb_8(1'b0),
        .up_rx_enb_9(1'b0),
        .up_rx_lpm_dfe_n_0(up_rx_lpm_dfe_n_0),
        .up_rx_lpm_dfe_n_1(up_rx_lpm_dfe_n_1),
        .up_rx_lpm_dfe_n_10(1'b0),
        .up_rx_lpm_dfe_n_11(1'b0),
        .up_rx_lpm_dfe_n_12(1'b0),
        .up_rx_lpm_dfe_n_13(1'b0),
        .up_rx_lpm_dfe_n_14(1'b0),
        .up_rx_lpm_dfe_n_15(1'b0),
        .up_rx_lpm_dfe_n_2(up_rx_lpm_dfe_n_2),
        .up_rx_lpm_dfe_n_3(up_rx_lpm_dfe_n_3),
        .up_rx_lpm_dfe_n_4(1'b0),
        .up_rx_lpm_dfe_n_5(1'b0),
        .up_rx_lpm_dfe_n_6(1'b0),
        .up_rx_lpm_dfe_n_7(1'b0),
        .up_rx_lpm_dfe_n_8(1'b0),
        .up_rx_lpm_dfe_n_9(1'b0),
        .up_rx_out_clk_sel_0(up_rx_out_clk_sel_0),
        .up_rx_out_clk_sel_1(up_rx_out_clk_sel_1),
        .up_rx_out_clk_sel_10({1'b0,1'b0,1'b0}),
        .up_rx_out_clk_sel_11({1'b0,1'b0,1'b0}),
        .up_rx_out_clk_sel_12({1'b0,1'b0,1'b0}),
        .up_rx_out_clk_sel_13({1'b0,1'b0,1'b0}),
        .up_rx_out_clk_sel_14({1'b0,1'b0,1'b0}),
        .up_rx_out_clk_sel_15({1'b0,1'b0,1'b0}),
        .up_rx_out_clk_sel_2(up_rx_out_clk_sel_2),
        .up_rx_out_clk_sel_3(up_rx_out_clk_sel_3),
        .up_rx_out_clk_sel_4({1'b0,1'b0,1'b0}),
        .up_rx_out_clk_sel_5({1'b0,1'b0,1'b0}),
        .up_rx_out_clk_sel_6({1'b0,1'b0,1'b0}),
        .up_rx_out_clk_sel_7({1'b0,1'b0,1'b0}),
        .up_rx_out_clk_sel_8({1'b0,1'b0,1'b0}),
        .up_rx_out_clk_sel_9({1'b0,1'b0,1'b0}),
        .up_rx_pll_locked_0(up_rx_pll_locked_0),
        .up_rx_pll_locked_1(up_rx_pll_locked_1),
        .up_rx_pll_locked_10(NLW_inst_up_rx_pll_locked_10_UNCONNECTED),
        .up_rx_pll_locked_11(NLW_inst_up_rx_pll_locked_11_UNCONNECTED),
        .up_rx_pll_locked_12(NLW_inst_up_rx_pll_locked_12_UNCONNECTED),
        .up_rx_pll_locked_13(NLW_inst_up_rx_pll_locked_13_UNCONNECTED),
        .up_rx_pll_locked_14(NLW_inst_up_rx_pll_locked_14_UNCONNECTED),
        .up_rx_pll_locked_15(NLW_inst_up_rx_pll_locked_15_UNCONNECTED),
        .up_rx_pll_locked_2(up_rx_pll_locked_2),
        .up_rx_pll_locked_3(up_rx_pll_locked_3),
        .up_rx_pll_locked_4(NLW_inst_up_rx_pll_locked_4_UNCONNECTED),
        .up_rx_pll_locked_5(NLW_inst_up_rx_pll_locked_5_UNCONNECTED),
        .up_rx_pll_locked_6(NLW_inst_up_rx_pll_locked_6_UNCONNECTED),
        .up_rx_pll_locked_7(NLW_inst_up_rx_pll_locked_7_UNCONNECTED),
        .up_rx_pll_locked_8(NLW_inst_up_rx_pll_locked_8_UNCONNECTED),
        .up_rx_pll_locked_9(NLW_inst_up_rx_pll_locked_9_UNCONNECTED),
        .up_rx_rate_0(up_rx_rate_0),
        .up_rx_rate_1(up_rx_rate_1),
        .up_rx_rate_10({1'b0,1'b0,1'b0}),
        .up_rx_rate_11({1'b0,1'b0,1'b0}),
        .up_rx_rate_12({1'b0,1'b0,1'b0}),
        .up_rx_rate_13({1'b0,1'b0,1'b0}),
        .up_rx_rate_14({1'b0,1'b0,1'b0}),
        .up_rx_rate_15({1'b0,1'b0,1'b0}),
        .up_rx_rate_2(up_rx_rate_2),
        .up_rx_rate_3(up_rx_rate_3),
        .up_rx_rate_4({1'b0,1'b0,1'b0}),
        .up_rx_rate_5({1'b0,1'b0,1'b0}),
        .up_rx_rate_6({1'b0,1'b0,1'b0}),
        .up_rx_rate_7({1'b0,1'b0,1'b0}),
        .up_rx_rate_8({1'b0,1'b0,1'b0}),
        .up_rx_rate_9({1'b0,1'b0,1'b0}),
        .up_rx_rdata_0(up_rx_rdata_0),
        .up_rx_rdata_1(up_rx_rdata_1),
        .up_rx_rdata_10(NLW_inst_up_rx_rdata_10_UNCONNECTED[15:0]),
        .up_rx_rdata_11(NLW_inst_up_rx_rdata_11_UNCONNECTED[15:0]),
        .up_rx_rdata_12(NLW_inst_up_rx_rdata_12_UNCONNECTED[15:0]),
        .up_rx_rdata_13(NLW_inst_up_rx_rdata_13_UNCONNECTED[15:0]),
        .up_rx_rdata_14(NLW_inst_up_rx_rdata_14_UNCONNECTED[15:0]),
        .up_rx_rdata_15(NLW_inst_up_rx_rdata_15_UNCONNECTED[15:0]),
        .up_rx_rdata_2(up_rx_rdata_2),
        .up_rx_rdata_3(up_rx_rdata_3),
        .up_rx_rdata_4(NLW_inst_up_rx_rdata_4_UNCONNECTED[15:0]),
        .up_rx_rdata_5(NLW_inst_up_rx_rdata_5_UNCONNECTED[15:0]),
        .up_rx_rdata_6(NLW_inst_up_rx_rdata_6_UNCONNECTED[15:0]),
        .up_rx_rdata_7(NLW_inst_up_rx_rdata_7_UNCONNECTED[15:0]),
        .up_rx_rdata_8(NLW_inst_up_rx_rdata_8_UNCONNECTED[15:0]),
        .up_rx_rdata_9(NLW_inst_up_rx_rdata_9_UNCONNECTED[15:0]),
        .up_rx_ready_0(up_rx_ready_0),
        .up_rx_ready_1(up_rx_ready_1),
        .up_rx_ready_10(NLW_inst_up_rx_ready_10_UNCONNECTED),
        .up_rx_ready_11(NLW_inst_up_rx_ready_11_UNCONNECTED),
        .up_rx_ready_12(NLW_inst_up_rx_ready_12_UNCONNECTED),
        .up_rx_ready_13(NLW_inst_up_rx_ready_13_UNCONNECTED),
        .up_rx_ready_14(NLW_inst_up_rx_ready_14_UNCONNECTED),
        .up_rx_ready_15(NLW_inst_up_rx_ready_15_UNCONNECTED),
        .up_rx_ready_2(up_rx_ready_2),
        .up_rx_ready_3(up_rx_ready_3),
        .up_rx_ready_4(NLW_inst_up_rx_ready_4_UNCONNECTED),
        .up_rx_ready_5(NLW_inst_up_rx_ready_5_UNCONNECTED),
        .up_rx_ready_6(NLW_inst_up_rx_ready_6_UNCONNECTED),
        .up_rx_ready_7(NLW_inst_up_rx_ready_7_UNCONNECTED),
        .up_rx_ready_8(NLW_inst_up_rx_ready_8_UNCONNECTED),
        .up_rx_ready_9(NLW_inst_up_rx_ready_9_UNCONNECTED),
        .up_rx_rst_0(up_rx_rst_0),
        .up_rx_rst_1(up_rx_rst_1),
        .up_rx_rst_10(1'b0),
        .up_rx_rst_11(1'b0),
        .up_rx_rst_12(1'b0),
        .up_rx_rst_13(1'b0),
        .up_rx_rst_14(1'b0),
        .up_rx_rst_15(1'b0),
        .up_rx_rst_2(up_rx_rst_2),
        .up_rx_rst_3(up_rx_rst_3),
        .up_rx_rst_4(1'b0),
        .up_rx_rst_5(1'b0),
        .up_rx_rst_6(1'b0),
        .up_rx_rst_7(1'b0),
        .up_rx_rst_8(1'b0),
        .up_rx_rst_9(1'b0),
        .up_rx_rst_done_0(up_rx_rst_done_0),
        .up_rx_rst_done_1(up_rx_rst_done_1),
        .up_rx_rst_done_10(NLW_inst_up_rx_rst_done_10_UNCONNECTED),
        .up_rx_rst_done_11(NLW_inst_up_rx_rst_done_11_UNCONNECTED),
        .up_rx_rst_done_12(NLW_inst_up_rx_rst_done_12_UNCONNECTED),
        .up_rx_rst_done_13(NLW_inst_up_rx_rst_done_13_UNCONNECTED),
        .up_rx_rst_done_14(NLW_inst_up_rx_rst_done_14_UNCONNECTED),
        .up_rx_rst_done_15(NLW_inst_up_rx_rst_done_15_UNCONNECTED),
        .up_rx_rst_done_2(up_rx_rst_done_2),
        .up_rx_rst_done_3(up_rx_rst_done_3),
        .up_rx_rst_done_4(NLW_inst_up_rx_rst_done_4_UNCONNECTED),
        .up_rx_rst_done_5(NLW_inst_up_rx_rst_done_5_UNCONNECTED),
        .up_rx_rst_done_6(NLW_inst_up_rx_rst_done_6_UNCONNECTED),
        .up_rx_rst_done_7(NLW_inst_up_rx_rst_done_7_UNCONNECTED),
        .up_rx_rst_done_8(NLW_inst_up_rx_rst_done_8_UNCONNECTED),
        .up_rx_rst_done_9(NLW_inst_up_rx_rst_done_9_UNCONNECTED),
        .up_rx_sys_clk_sel_0(up_rx_sys_clk_sel_0),
        .up_rx_sys_clk_sel_1(up_rx_sys_clk_sel_1),
        .up_rx_sys_clk_sel_10({1'b0,1'b0}),
        .up_rx_sys_clk_sel_11({1'b0,1'b0}),
        .up_rx_sys_clk_sel_12({1'b0,1'b0}),
        .up_rx_sys_clk_sel_13({1'b0,1'b0}),
        .up_rx_sys_clk_sel_14({1'b0,1'b0}),
        .up_rx_sys_clk_sel_15({1'b0,1'b0}),
        .up_rx_sys_clk_sel_2(up_rx_sys_clk_sel_2),
        .up_rx_sys_clk_sel_3(up_rx_sys_clk_sel_3),
        .up_rx_sys_clk_sel_4({1'b0,1'b0}),
        .up_rx_sys_clk_sel_5({1'b0,1'b0}),
        .up_rx_sys_clk_sel_6({1'b0,1'b0}),
        .up_rx_sys_clk_sel_7({1'b0,1'b0}),
        .up_rx_sys_clk_sel_8({1'b0,1'b0}),
        .up_rx_sys_clk_sel_9({1'b0,1'b0}),
        .up_rx_user_ready_0(up_rx_user_ready_0),
        .up_rx_user_ready_1(up_rx_user_ready_1),
        .up_rx_user_ready_10(1'b0),
        .up_rx_user_ready_11(1'b0),
        .up_rx_user_ready_12(1'b0),
        .up_rx_user_ready_13(1'b0),
        .up_rx_user_ready_14(1'b0),
        .up_rx_user_ready_15(1'b0),
        .up_rx_user_ready_2(up_rx_user_ready_2),
        .up_rx_user_ready_3(up_rx_user_ready_3),
        .up_rx_user_ready_4(1'b0),
        .up_rx_user_ready_5(1'b0),
        .up_rx_user_ready_6(1'b0),
        .up_rx_user_ready_7(1'b0),
        .up_rx_user_ready_8(1'b0),
        .up_rx_user_ready_9(1'b0),
        .up_rx_wdata_0(up_rx_wdata_0),
        .up_rx_wdata_1(up_rx_wdata_1),
        .up_rx_wdata_10({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_wdata_11({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_wdata_12({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_wdata_13({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_wdata_14({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_wdata_15({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_wdata_2(up_rx_wdata_2),
        .up_rx_wdata_3(up_rx_wdata_3),
        .up_rx_wdata_4({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_wdata_5({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_wdata_6({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_wdata_7({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_wdata_8({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_wdata_9({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_rx_wr_0(up_rx_wr_0),
        .up_rx_wr_1(up_rx_wr_1),
        .up_rx_wr_10(1'b0),
        .up_rx_wr_11(1'b0),
        .up_rx_wr_12(1'b0),
        .up_rx_wr_13(1'b0),
        .up_rx_wr_14(1'b0),
        .up_rx_wr_15(1'b0),
        .up_rx_wr_2(up_rx_wr_2),
        .up_rx_wr_3(up_rx_wr_3),
        .up_rx_wr_4(1'b0),
        .up_rx_wr_5(1'b0),
        .up_rx_wr_6(1'b0),
        .up_rx_wr_7(1'b0),
        .up_rx_wr_8(1'b0),
        .up_rx_wr_9(1'b0),
        .up_tx_addr_0(up_tx_addr_0),
        .up_tx_addr_1(up_tx_addr_1),
        .up_tx_addr_10({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_addr_11({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_addr_12({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_addr_13({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_addr_14({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_addr_15({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_addr_2(up_tx_addr_2),
        .up_tx_addr_3(up_tx_addr_3),
        .up_tx_addr_4({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_addr_5({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_addr_6({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_addr_7({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_addr_8({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_addr_9({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_diffctrl_0(up_tx_diffctrl_0),
        .up_tx_diffctrl_1(up_tx_diffctrl_1),
        .up_tx_diffctrl_10({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_diffctrl_11({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_diffctrl_12({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_diffctrl_13({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_diffctrl_14({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_diffctrl_15({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_diffctrl_2(up_tx_diffctrl_2),
        .up_tx_diffctrl_3(up_tx_diffctrl_3),
        .up_tx_diffctrl_4({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_diffctrl_5({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_diffctrl_6({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_diffctrl_7({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_diffctrl_8({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_diffctrl_9({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_enb_0(up_tx_enb_0),
        .up_tx_enb_1(up_tx_enb_1),
        .up_tx_enb_10(1'b0),
        .up_tx_enb_11(1'b0),
        .up_tx_enb_12(1'b0),
        .up_tx_enb_13(1'b0),
        .up_tx_enb_14(1'b0),
        .up_tx_enb_15(1'b0),
        .up_tx_enb_2(up_tx_enb_2),
        .up_tx_enb_3(up_tx_enb_3),
        .up_tx_enb_4(1'b0),
        .up_tx_enb_5(1'b0),
        .up_tx_enb_6(1'b0),
        .up_tx_enb_7(1'b0),
        .up_tx_enb_8(1'b0),
        .up_tx_enb_9(1'b0),
        .up_tx_lpm_dfe_n_0(up_tx_lpm_dfe_n_0),
        .up_tx_lpm_dfe_n_1(up_tx_lpm_dfe_n_1),
        .up_tx_lpm_dfe_n_10(1'b0),
        .up_tx_lpm_dfe_n_11(1'b0),
        .up_tx_lpm_dfe_n_12(1'b0),
        .up_tx_lpm_dfe_n_13(1'b0),
        .up_tx_lpm_dfe_n_14(1'b0),
        .up_tx_lpm_dfe_n_15(1'b0),
        .up_tx_lpm_dfe_n_2(up_tx_lpm_dfe_n_2),
        .up_tx_lpm_dfe_n_3(up_tx_lpm_dfe_n_3),
        .up_tx_lpm_dfe_n_4(1'b0),
        .up_tx_lpm_dfe_n_5(1'b0),
        .up_tx_lpm_dfe_n_6(1'b0),
        .up_tx_lpm_dfe_n_7(1'b0),
        .up_tx_lpm_dfe_n_8(1'b0),
        .up_tx_lpm_dfe_n_9(1'b0),
        .up_tx_out_clk_sel_0(up_tx_out_clk_sel_0),
        .up_tx_out_clk_sel_1(up_tx_out_clk_sel_1),
        .up_tx_out_clk_sel_10({1'b0,1'b0,1'b0}),
        .up_tx_out_clk_sel_11({1'b0,1'b0,1'b0}),
        .up_tx_out_clk_sel_12({1'b0,1'b0,1'b0}),
        .up_tx_out_clk_sel_13({1'b0,1'b0,1'b0}),
        .up_tx_out_clk_sel_14({1'b0,1'b0,1'b0}),
        .up_tx_out_clk_sel_15({1'b0,1'b0,1'b0}),
        .up_tx_out_clk_sel_2(up_tx_out_clk_sel_2),
        .up_tx_out_clk_sel_3(up_tx_out_clk_sel_3),
        .up_tx_out_clk_sel_4({1'b0,1'b0,1'b0}),
        .up_tx_out_clk_sel_5({1'b0,1'b0,1'b0}),
        .up_tx_out_clk_sel_6({1'b0,1'b0,1'b0}),
        .up_tx_out_clk_sel_7({1'b0,1'b0,1'b0}),
        .up_tx_out_clk_sel_8({1'b0,1'b0,1'b0}),
        .up_tx_out_clk_sel_9({1'b0,1'b0,1'b0}),
        .up_tx_pll_locked_0(up_tx_pll_locked_0),
        .up_tx_pll_locked_1(up_tx_pll_locked_1),
        .up_tx_pll_locked_10(NLW_inst_up_tx_pll_locked_10_UNCONNECTED),
        .up_tx_pll_locked_11(NLW_inst_up_tx_pll_locked_11_UNCONNECTED),
        .up_tx_pll_locked_12(NLW_inst_up_tx_pll_locked_12_UNCONNECTED),
        .up_tx_pll_locked_13(NLW_inst_up_tx_pll_locked_13_UNCONNECTED),
        .up_tx_pll_locked_14(NLW_inst_up_tx_pll_locked_14_UNCONNECTED),
        .up_tx_pll_locked_15(NLW_inst_up_tx_pll_locked_15_UNCONNECTED),
        .up_tx_pll_locked_2(up_tx_pll_locked_2),
        .up_tx_pll_locked_3(up_tx_pll_locked_3),
        .up_tx_pll_locked_4(NLW_inst_up_tx_pll_locked_4_UNCONNECTED),
        .up_tx_pll_locked_5(NLW_inst_up_tx_pll_locked_5_UNCONNECTED),
        .up_tx_pll_locked_6(NLW_inst_up_tx_pll_locked_6_UNCONNECTED),
        .up_tx_pll_locked_7(NLW_inst_up_tx_pll_locked_7_UNCONNECTED),
        .up_tx_pll_locked_8(NLW_inst_up_tx_pll_locked_8_UNCONNECTED),
        .up_tx_pll_locked_9(NLW_inst_up_tx_pll_locked_9_UNCONNECTED),
        .up_tx_postcursor_0(up_tx_postcursor_0),
        .up_tx_postcursor_1(up_tx_postcursor_1),
        .up_tx_postcursor_10({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_postcursor_11({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_postcursor_12({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_postcursor_13({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_postcursor_14({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_postcursor_15({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_postcursor_2(up_tx_postcursor_2),
        .up_tx_postcursor_3(up_tx_postcursor_3),
        .up_tx_postcursor_4({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_postcursor_5({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_postcursor_6({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_postcursor_7({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_postcursor_8({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_postcursor_9({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_precursor_0(up_tx_precursor_0),
        .up_tx_precursor_1(up_tx_precursor_1),
        .up_tx_precursor_10({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_precursor_11({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_precursor_12({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_precursor_13({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_precursor_14({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_precursor_15({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_precursor_2(up_tx_precursor_2),
        .up_tx_precursor_3(up_tx_precursor_3),
        .up_tx_precursor_4({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_precursor_5({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_precursor_6({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_precursor_7({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_precursor_8({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_precursor_9({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_rate_0(up_tx_rate_0),
        .up_tx_rate_1(up_tx_rate_1),
        .up_tx_rate_10({1'b0,1'b0,1'b0}),
        .up_tx_rate_11({1'b0,1'b0,1'b0}),
        .up_tx_rate_12({1'b0,1'b0,1'b0}),
        .up_tx_rate_13({1'b0,1'b0,1'b0}),
        .up_tx_rate_14({1'b0,1'b0,1'b0}),
        .up_tx_rate_15({1'b0,1'b0,1'b0}),
        .up_tx_rate_2(up_tx_rate_2),
        .up_tx_rate_3(up_tx_rate_3),
        .up_tx_rate_4({1'b0,1'b0,1'b0}),
        .up_tx_rate_5({1'b0,1'b0,1'b0}),
        .up_tx_rate_6({1'b0,1'b0,1'b0}),
        .up_tx_rate_7({1'b0,1'b0,1'b0}),
        .up_tx_rate_8({1'b0,1'b0,1'b0}),
        .up_tx_rate_9({1'b0,1'b0,1'b0}),
        .up_tx_rdata_0(up_tx_rdata_0),
        .up_tx_rdata_1(up_tx_rdata_1),
        .up_tx_rdata_10(NLW_inst_up_tx_rdata_10_UNCONNECTED[15:0]),
        .up_tx_rdata_11(NLW_inst_up_tx_rdata_11_UNCONNECTED[15:0]),
        .up_tx_rdata_12(NLW_inst_up_tx_rdata_12_UNCONNECTED[15:0]),
        .up_tx_rdata_13(NLW_inst_up_tx_rdata_13_UNCONNECTED[15:0]),
        .up_tx_rdata_14(NLW_inst_up_tx_rdata_14_UNCONNECTED[15:0]),
        .up_tx_rdata_15(NLW_inst_up_tx_rdata_15_UNCONNECTED[15:0]),
        .up_tx_rdata_2(up_tx_rdata_2),
        .up_tx_rdata_3(up_tx_rdata_3),
        .up_tx_rdata_4(NLW_inst_up_tx_rdata_4_UNCONNECTED[15:0]),
        .up_tx_rdata_5(NLW_inst_up_tx_rdata_5_UNCONNECTED[15:0]),
        .up_tx_rdata_6(NLW_inst_up_tx_rdata_6_UNCONNECTED[15:0]),
        .up_tx_rdata_7(NLW_inst_up_tx_rdata_7_UNCONNECTED[15:0]),
        .up_tx_rdata_8(NLW_inst_up_tx_rdata_8_UNCONNECTED[15:0]),
        .up_tx_rdata_9(NLW_inst_up_tx_rdata_9_UNCONNECTED[15:0]),
        .up_tx_ready_0(up_tx_ready_0),
        .up_tx_ready_1(up_tx_ready_1),
        .up_tx_ready_10(NLW_inst_up_tx_ready_10_UNCONNECTED),
        .up_tx_ready_11(NLW_inst_up_tx_ready_11_UNCONNECTED),
        .up_tx_ready_12(NLW_inst_up_tx_ready_12_UNCONNECTED),
        .up_tx_ready_13(NLW_inst_up_tx_ready_13_UNCONNECTED),
        .up_tx_ready_14(NLW_inst_up_tx_ready_14_UNCONNECTED),
        .up_tx_ready_15(NLW_inst_up_tx_ready_15_UNCONNECTED),
        .up_tx_ready_2(up_tx_ready_2),
        .up_tx_ready_3(up_tx_ready_3),
        .up_tx_ready_4(NLW_inst_up_tx_ready_4_UNCONNECTED),
        .up_tx_ready_5(NLW_inst_up_tx_ready_5_UNCONNECTED),
        .up_tx_ready_6(NLW_inst_up_tx_ready_6_UNCONNECTED),
        .up_tx_ready_7(NLW_inst_up_tx_ready_7_UNCONNECTED),
        .up_tx_ready_8(NLW_inst_up_tx_ready_8_UNCONNECTED),
        .up_tx_ready_9(NLW_inst_up_tx_ready_9_UNCONNECTED),
        .up_tx_rst_0(up_tx_rst_0),
        .up_tx_rst_1(up_tx_rst_1),
        .up_tx_rst_10(1'b0),
        .up_tx_rst_11(1'b0),
        .up_tx_rst_12(1'b0),
        .up_tx_rst_13(1'b0),
        .up_tx_rst_14(1'b0),
        .up_tx_rst_15(1'b0),
        .up_tx_rst_2(up_tx_rst_2),
        .up_tx_rst_3(up_tx_rst_3),
        .up_tx_rst_4(1'b0),
        .up_tx_rst_5(1'b0),
        .up_tx_rst_6(1'b0),
        .up_tx_rst_7(1'b0),
        .up_tx_rst_8(1'b0),
        .up_tx_rst_9(1'b0),
        .up_tx_rst_done_0(up_tx_rst_done_0),
        .up_tx_rst_done_1(up_tx_rst_done_1),
        .up_tx_rst_done_10(NLW_inst_up_tx_rst_done_10_UNCONNECTED),
        .up_tx_rst_done_11(NLW_inst_up_tx_rst_done_11_UNCONNECTED),
        .up_tx_rst_done_12(NLW_inst_up_tx_rst_done_12_UNCONNECTED),
        .up_tx_rst_done_13(NLW_inst_up_tx_rst_done_13_UNCONNECTED),
        .up_tx_rst_done_14(NLW_inst_up_tx_rst_done_14_UNCONNECTED),
        .up_tx_rst_done_15(NLW_inst_up_tx_rst_done_15_UNCONNECTED),
        .up_tx_rst_done_2(up_tx_rst_done_2),
        .up_tx_rst_done_3(up_tx_rst_done_3),
        .up_tx_rst_done_4(NLW_inst_up_tx_rst_done_4_UNCONNECTED),
        .up_tx_rst_done_5(NLW_inst_up_tx_rst_done_5_UNCONNECTED),
        .up_tx_rst_done_6(NLW_inst_up_tx_rst_done_6_UNCONNECTED),
        .up_tx_rst_done_7(NLW_inst_up_tx_rst_done_7_UNCONNECTED),
        .up_tx_rst_done_8(NLW_inst_up_tx_rst_done_8_UNCONNECTED),
        .up_tx_rst_done_9(NLW_inst_up_tx_rst_done_9_UNCONNECTED),
        .up_tx_sys_clk_sel_0(up_tx_sys_clk_sel_0),
        .up_tx_sys_clk_sel_1(up_tx_sys_clk_sel_1),
        .up_tx_sys_clk_sel_10({1'b0,1'b0}),
        .up_tx_sys_clk_sel_11({1'b0,1'b0}),
        .up_tx_sys_clk_sel_12({1'b0,1'b0}),
        .up_tx_sys_clk_sel_13({1'b0,1'b0}),
        .up_tx_sys_clk_sel_14({1'b0,1'b0}),
        .up_tx_sys_clk_sel_15({1'b0,1'b0}),
        .up_tx_sys_clk_sel_2(up_tx_sys_clk_sel_2),
        .up_tx_sys_clk_sel_3(up_tx_sys_clk_sel_3),
        .up_tx_sys_clk_sel_4({1'b0,1'b0}),
        .up_tx_sys_clk_sel_5({1'b0,1'b0}),
        .up_tx_sys_clk_sel_6({1'b0,1'b0}),
        .up_tx_sys_clk_sel_7({1'b0,1'b0}),
        .up_tx_sys_clk_sel_8({1'b0,1'b0}),
        .up_tx_sys_clk_sel_9({1'b0,1'b0}),
        .up_tx_user_ready_0(up_tx_user_ready_0),
        .up_tx_user_ready_1(up_tx_user_ready_1),
        .up_tx_user_ready_10(1'b0),
        .up_tx_user_ready_11(1'b0),
        .up_tx_user_ready_12(1'b0),
        .up_tx_user_ready_13(1'b0),
        .up_tx_user_ready_14(1'b0),
        .up_tx_user_ready_15(1'b0),
        .up_tx_user_ready_2(up_tx_user_ready_2),
        .up_tx_user_ready_3(up_tx_user_ready_3),
        .up_tx_user_ready_4(1'b0),
        .up_tx_user_ready_5(1'b0),
        .up_tx_user_ready_6(1'b0),
        .up_tx_user_ready_7(1'b0),
        .up_tx_user_ready_8(1'b0),
        .up_tx_user_ready_9(1'b0),
        .up_tx_wdata_0(up_tx_wdata_0),
        .up_tx_wdata_1(up_tx_wdata_1),
        .up_tx_wdata_10({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_wdata_11({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_wdata_12({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_wdata_13({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_wdata_14({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_wdata_15({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_wdata_2(up_tx_wdata_2),
        .up_tx_wdata_3(up_tx_wdata_3),
        .up_tx_wdata_4({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_wdata_5({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_wdata_6({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_wdata_7({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_wdata_8({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_wdata_9({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .up_tx_wr_0(up_tx_wr_0),
        .up_tx_wr_1(up_tx_wr_1),
        .up_tx_wr_10(1'b0),
        .up_tx_wr_11(1'b0),
        .up_tx_wr_12(1'b0),
        .up_tx_wr_13(1'b0),
        .up_tx_wr_14(1'b0),
        .up_tx_wr_15(1'b0),
        .up_tx_wr_2(up_tx_wr_2),
        .up_tx_wr_3(up_tx_wr_3),
        .up_tx_wr_4(1'b0),
        .up_tx_wr_5(1'b0),
        .up_tx_wr_6(1'b0),
        .up_tx_wr_7(1'b0),
        .up_tx_wr_8(1'b0),
        .up_tx_wr_9(1'b0));
endmodule

module util_adxcvr_0_util_adxcvr_xch
   (rx_out_clk_3,
    tx_out_clk_3,
    tx_3_n,
    tx_3_p,
    rx_data_3,
    rx_charisk_3,
    rx_disperr_3,
    rx_notintable_3,
    up_es_ready_3,
    up_rstn_0,
    up_rx_rst_done_3,
    up_rx_ready_3,
    up_tx_rst_done_3,
    up_tx_ready_3,
    up_rx_pll_locked_3,
    up_tx_pll_locked_3,
    up_es_rdata_3,
    up_rx_rdata_3,
    up_tx_rdata_3,
    up_clk,
    up_cpll_rst_3,
    cpll_ref_clk_3,
    up_rx_rst_3,
    up_tx_rst_3,
    rx_3_n,
    rx_3_p,
    qpll2ch_clk,
    qpll2ch_ref_clk,
    up_rx_lpm_dfe_n_3,
    rx_calign_3,
    up_rx_user_ready_3,
    rx_clk_3,
    up_tx_user_ready_3,
    tx_clk_3,
    up_rx_sys_clk_sel_3,
    up_tx_sys_clk_sel_3,
    up_rx_out_clk_sel_3,
    up_tx_out_clk_sel_3,
    up_tx_diffctrl_3,
    up_tx_postcursor_3,
    up_tx_precursor_3,
    tx_data_3,
    tx_charisk_3,
    qpll2ch_locked,
    up_rstn,
    up_tx_enb_3,
    up_rx_enb_3,
    up_es_enb_3,
    up_rx_rate_3,
    up_tx_rate_3,
    up_tx_wdata_3,
    up_rx_wdata_3,
    up_es_wdata_3,
    up_tx_addr_3,
    up_rx_addr_3,
    up_es_addr_3,
    up_tx_wr_3,
    up_rx_wr_3,
    up_es_wr_3);
  output rx_out_clk_3;
  output tx_out_clk_3;
  output tx_3_n;
  output tx_3_p;
  output [31:0]rx_data_3;
  output [3:0]rx_charisk_3;
  output [3:0]rx_disperr_3;
  output [3:0]rx_notintable_3;
  output up_es_ready_3;
  output up_rstn_0;
  output up_rx_rst_done_3;
  output up_rx_ready_3;
  output up_tx_rst_done_3;
  output up_tx_ready_3;
  output up_rx_pll_locked_3;
  output up_tx_pll_locked_3;
  output [15:0]up_es_rdata_3;
  output [15:0]up_rx_rdata_3;
  output [15:0]up_tx_rdata_3;
  input up_clk;
  input up_cpll_rst_3;
  input cpll_ref_clk_3;
  input up_rx_rst_3;
  input up_tx_rst_3;
  input rx_3_n;
  input rx_3_p;
  input qpll2ch_clk;
  input qpll2ch_ref_clk;
  input up_rx_lpm_dfe_n_3;
  input rx_calign_3;
  input up_rx_user_ready_3;
  input rx_clk_3;
  input up_tx_user_ready_3;
  input tx_clk_3;
  input [1:0]up_rx_sys_clk_sel_3;
  input [1:0]up_tx_sys_clk_sel_3;
  input [2:0]up_rx_out_clk_sel_3;
  input [2:0]up_tx_out_clk_sel_3;
  input [3:0]up_tx_diffctrl_3;
  input [4:0]up_tx_postcursor_3;
  input [4:0]up_tx_precursor_3;
  input [31:0]tx_data_3;
  input [3:0]tx_charisk_3;
  input qpll2ch_locked;
  input up_rstn;
  input up_tx_enb_3;
  input up_rx_enb_3;
  input up_es_enb_3;
  input [2:0]up_rx_rate_3;
  input [2:0]up_tx_rate_3;
  input [15:0]up_tx_wdata_3;
  input [15:0]up_rx_wdata_3;
  input [15:0]up_es_wdata_3;
  input [8:0]up_tx_addr_3;
  input [8:0]up_rx_addr_3;
  input [8:0]up_es_addr_3;
  input up_tx_wr_3;
  input up_rx_wr_3;
  input up_es_wr_3;

  wire cpll_locked_s;
  wire cpll_ref_clk_3;
  wire p_0_in;
  wire [15:0]p_0_in__0;
  wire qpll2ch_clk;
  wire qpll2ch_locked;
  wire qpll2ch_ref_clk;
  wire rx_3_n;
  wire rx_3_p;
  wire rx_calign_3;
  wire [3:0]rx_charisk_3;
  wire rx_clk_3;
  wire [31:0]rx_data_3;
  wire [3:0]rx_disperr_3;
  wire [3:0]rx_notintable_3;
  wire rx_out_clk_3;
  wire rx_out_clk_s;
  wire [2:0]rx_rate_m1;
  wire [2:0]rx_rate_m2;
  wire rx_rst_done_s;
  wire tx_3_n;
  wire tx_3_p;
  wire [3:0]tx_charisk_3;
  wire tx_clk_3;
  wire [31:0]tx_data_3;
  wire tx_out_clk_3;
  wire tx_out_clk_s;
  wire [2:0]tx_rate_m1;
  wire [2:0]tx_rate_m2;
  wire tx_rst_done_s;
  wire [8:0]up_addr_int;
  wire \up_addr_int[0]_i_1__2_n_0 ;
  wire \up_addr_int[1]_i_1__2_n_0 ;
  wire \up_addr_int[2]_i_1__2_n_0 ;
  wire \up_addr_int[3]_i_1__2_n_0 ;
  wire \up_addr_int[4]_i_1__2_n_0 ;
  wire \up_addr_int[5]_i_1__2_n_0 ;
  wire \up_addr_int[6]_i_1__2_n_0 ;
  wire \up_addr_int[7]_i_1__2_n_0 ;
  wire \up_addr_int[8]_i_1__2_n_0 ;
  wire \up_addr_int[8]_i_4__2_n_0 ;
  wire up_clk;
  wire up_cpll_rst_3;
  wire up_enb_int;
  wire up_enb_int1_out;
  wire [8:0]up_es_addr_3;
  wire up_es_enb_3;
  wire [15:0]up_es_rdata_3;
  wire up_es_ready_3;
  wire up_es_ready_int_i_1__2_n_0;
  wire [15:0]up_es_wdata_3;
  wire up_es_wr_3;
  wire [15:0]up_rdata_s;
  wire up_ready_s;
  wire up_rstn;
  wire up_rstn_0;
  wire [8:0]up_rx_addr_3;
  wire up_rx_enb_3;
  wire up_rx_lpm_dfe_n_3;
  wire [2:0]up_rx_out_clk_sel_3;
  wire up_rx_pll_locked_3;
  wire [2:0]up_rx_rate_3;
  wire [15:0]up_rx_rdata_3;
  wire \up_rx_rdata_int[0]_i_1__2_n_0 ;
  wire \up_rx_rdata_int[10]_i_1__2_n_0 ;
  wire \up_rx_rdata_int[11]_i_1__2_n_0 ;
  wire \up_rx_rdata_int[12]_i_1__2_n_0 ;
  wire \up_rx_rdata_int[13]_i_1__2_n_0 ;
  wire \up_rx_rdata_int[14]_i_1__2_n_0 ;
  wire \up_rx_rdata_int[15]_i_1__2_n_0 ;
  wire \up_rx_rdata_int[1]_i_1__2_n_0 ;
  wire \up_rx_rdata_int[2]_i_1__2_n_0 ;
  wire \up_rx_rdata_int[3]_i_1__2_n_0 ;
  wire \up_rx_rdata_int[4]_i_1__2_n_0 ;
  wire \up_rx_rdata_int[5]_i_1__2_n_0 ;
  wire \up_rx_rdata_int[6]_i_1__2_n_0 ;
  wire \up_rx_rdata_int[7]_i_1__2_n_0 ;
  wire \up_rx_rdata_int[8]_i_1__2_n_0 ;
  wire \up_rx_rdata_int[9]_i_1__2_n_0 ;
  wire up_rx_ready_3;
  wire up_rx_ready_int_i_1__2_n_0;
  wire up_rx_rst_3;
  wire up_rx_rst_done_3;
  wire up_rx_rst_done_m1;
  wire [1:0]up_rx_sys_clk_sel_3;
  wire up_rx_user_ready_3;
  wire [15:0]up_rx_wdata_3;
  wire up_rx_wr_3;
  wire [1:0]up_sel_int;
  wire \up_sel_int[0]_i_1__2_n_0 ;
  wire \up_sel_int[1]_i_1__2_n_0 ;
  wire \up_sel_int[2]_i_1__2_n_0 ;
  wire \up_sel_int_reg_n_0_[0] ;
  wire \up_sel_int_reg_n_0_[1] ;
  wire [8:0]up_tx_addr_3;
  wire [3:0]up_tx_diffctrl_3;
  wire up_tx_enb_3;
  wire [2:0]up_tx_out_clk_sel_3;
  wire up_tx_pll_locked_3;
  wire [4:0]up_tx_postcursor_3;
  wire [4:0]up_tx_precursor_3;
  wire [2:0]up_tx_rate_3;
  wire [15:0]up_tx_rdata_3;
  wire \up_tx_rdata_int[0]_i_1__2_n_0 ;
  wire \up_tx_rdata_int[10]_i_1__2_n_0 ;
  wire \up_tx_rdata_int[11]_i_1__2_n_0 ;
  wire \up_tx_rdata_int[12]_i_1__2_n_0 ;
  wire \up_tx_rdata_int[13]_i_1__2_n_0 ;
  wire \up_tx_rdata_int[14]_i_1__2_n_0 ;
  wire \up_tx_rdata_int[15]_i_1__2_n_0 ;
  wire \up_tx_rdata_int[1]_i_1__2_n_0 ;
  wire \up_tx_rdata_int[2]_i_1__2_n_0 ;
  wire \up_tx_rdata_int[3]_i_1__2_n_0 ;
  wire \up_tx_rdata_int[4]_i_1__2_n_0 ;
  wire \up_tx_rdata_int[5]_i_1__2_n_0 ;
  wire \up_tx_rdata_int[6]_i_1__2_n_0 ;
  wire \up_tx_rdata_int[7]_i_1__2_n_0 ;
  wire \up_tx_rdata_int[8]_i_1__2_n_0 ;
  wire \up_tx_rdata_int[9]_i_1__2_n_0 ;
  wire up_tx_ready_3;
  wire up_tx_ready_int_i_1__2_n_0;
  wire up_tx_rst_3;
  wire up_tx_rst_done_3;
  wire up_tx_rst_done_m1;
  wire [1:0]up_tx_sys_clk_sel_3;
  wire up_tx_user_ready_3;
  wire [15:0]up_tx_wdata_3;
  wire up_tx_wr_3;
  wire [15:0]up_wdata_int;
  wire \up_wdata_int[0]_i_1__2_n_0 ;
  wire \up_wdata_int[10]_i_1__2_n_0 ;
  wire \up_wdata_int[11]_i_1__2_n_0 ;
  wire \up_wdata_int[12]_i_1__2_n_0 ;
  wire \up_wdata_int[13]_i_1__2_n_0 ;
  wire \up_wdata_int[14]_i_1__2_n_0 ;
  wire \up_wdata_int[15]_i_1__2_n_0 ;
  wire \up_wdata_int[1]_i_1__2_n_0 ;
  wire \up_wdata_int[2]_i_1__2_n_0 ;
  wire \up_wdata_int[3]_i_1__2_n_0 ;
  wire \up_wdata_int[4]_i_1__2_n_0 ;
  wire \up_wdata_int[5]_i_1__2_n_0 ;
  wire \up_wdata_int[6]_i_1__2_n_0 ;
  wire \up_wdata_int[7]_i_1__2_n_0 ;
  wire \up_wdata_int[8]_i_1__2_n_0 ;
  wire \up_wdata_int[9]_i_1__2_n_0 ;
  wire up_wr_int;
  wire up_wr_int2_out;
  wire NLW_i_gtxe2_channel_CPLLFBCLKLOST_UNCONNECTED;
  wire NLW_i_gtxe2_channel_CPLLREFCLKLOST_UNCONNECTED;
  wire NLW_i_gtxe2_channel_EYESCANDATAERROR_UNCONNECTED;
  wire NLW_i_gtxe2_channel_GTREFCLKMONITOR_UNCONNECTED;
  wire NLW_i_gtxe2_channel_PHYSTATUS_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXBYTEISALIGNED_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXBYTEREALIGN_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCDRLOCK_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCHANBONDSEQ_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCHANISALIGNED_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCHANREALIGN_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCOMINITDET_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCOMMADET_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCOMSASDET_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCOMWAKEDET_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXDATAVALID_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXDLYSRESETDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXELECIDLE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXHEADERVALID_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXOUTCLKFABRIC_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXOUTCLKPCS_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXPHALIGNDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXPRBSERR_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXQPISENN_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXQPISENP_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXRATEDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXSTARTOFSEQ_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXVALID_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXCOMFINISH_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXDLYSRESETDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXGEARBOXREADY_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXOUTCLKFABRIC_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXOUTCLKPCS_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXPHALIGNDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXPHINITDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXQPISENN_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXQPISENP_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXRATEDONE_UNCONNECTED;
  wire [7:0]NLW_i_gtxe2_channel_DMONITOROUT_UNCONNECTED;
  wire [15:0]NLW_i_gtxe2_channel_PCSRSVDOUT_UNCONNECTED;
  wire [2:0]NLW_i_gtxe2_channel_RXBUFSTATUS_UNCONNECTED;
  wire [7:0]NLW_i_gtxe2_channel_RXCHARISCOMMA_UNCONNECTED;
  wire [7:4]NLW_i_gtxe2_channel_RXCHARISK_UNCONNECTED;
  wire [4:0]NLW_i_gtxe2_channel_RXCHBONDO_UNCONNECTED;
  wire [1:0]NLW_i_gtxe2_channel_RXCLKCORCNT_UNCONNECTED;
  wire [63:32]NLW_i_gtxe2_channel_RXDATA_UNCONNECTED;
  wire [7:4]NLW_i_gtxe2_channel_RXDISPERR_UNCONNECTED;
  wire [2:0]NLW_i_gtxe2_channel_RXHEADER_UNCONNECTED;
  wire [6:0]NLW_i_gtxe2_channel_RXMONITOROUT_UNCONNECTED;
  wire [7:4]NLW_i_gtxe2_channel_RXNOTINTABLE_UNCONNECTED;
  wire [4:0]NLW_i_gtxe2_channel_RXPHMONITOR_UNCONNECTED;
  wire [4:0]NLW_i_gtxe2_channel_RXPHSLIPMONITOR_UNCONNECTED;
  wire [2:0]NLW_i_gtxe2_channel_RXSTATUS_UNCONNECTED;
  wire [9:0]NLW_i_gtxe2_channel_TSTOUT_UNCONNECTED;
  wire [1:0]NLW_i_gtxe2_channel_TXBUFSTATUS_UNCONNECTED;

  LUT4 #(
    .INIT(16'h8F80)) 
    \/i_ 
       (.I0(up_rx_sys_clk_sel_3[0]),
        .I1(qpll2ch_locked),
        .I2(up_rx_sys_clk_sel_3[1]),
        .I3(cpll_locked_s),
        .O(up_rx_pll_locked_3));
  LUT4 #(
    .INIT(16'h8F80)) 
    \/i___0 
       (.I0(up_tx_sys_clk_sel_3[0]),
        .I1(qpll2ch_locked),
        .I2(up_tx_sys_clk_sel_3[1]),
        .I3(cpll_locked_s),
        .O(up_tx_pll_locked_3));
  (* BOX_TYPE = "PRIMITIVE" *) 
  GTXE2_CHANNEL #(
    .ALIGN_COMMA_DOUBLE("FALSE"),
    .ALIGN_COMMA_ENABLE(10'b1111111111),
    .ALIGN_COMMA_WORD(4),
    .ALIGN_MCOMMA_DET("TRUE"),
    .ALIGN_MCOMMA_VALUE(10'b1010000011),
    .ALIGN_PCOMMA_DET("TRUE"),
    .ALIGN_PCOMMA_VALUE(10'b0101111100),
    .CBCC_DATA_SOURCE_SEL("DECODED"),
    .CHAN_BOND_KEEP_ALIGN("FALSE"),
    .CHAN_BOND_MAX_SKEW(1),
    .CHAN_BOND_SEQ_1_1(10'b0000000000),
    .CHAN_BOND_SEQ_1_2(10'b0000000000),
    .CHAN_BOND_SEQ_1_3(10'b0000000000),
    .CHAN_BOND_SEQ_1_4(10'b0000000000),
    .CHAN_BOND_SEQ_1_ENABLE(4'b1111),
    .CHAN_BOND_SEQ_2_1(10'b0000000000),
    .CHAN_BOND_SEQ_2_2(10'b0000000000),
    .CHAN_BOND_SEQ_2_3(10'b0000000000),
    .CHAN_BOND_SEQ_2_4(10'b0000000000),
    .CHAN_BOND_SEQ_2_ENABLE(4'b1111),
    .CHAN_BOND_SEQ_2_USE("FALSE"),
    .CHAN_BOND_SEQ_LEN(1),
    .CLK_CORRECT_USE("FALSE"),
    .CLK_COR_KEEP_IDLE("FALSE"),
    .CLK_COR_MAX_LAT(12),
    .CLK_COR_MIN_LAT(8),
    .CLK_COR_PRECEDENCE("TRUE"),
    .CLK_COR_REPEAT_WAIT(0),
    .CLK_COR_SEQ_1_1(10'b0100000000),
    .CLK_COR_SEQ_1_2(10'b0000000000),
    .CLK_COR_SEQ_1_3(10'b0000000000),
    .CLK_COR_SEQ_1_4(10'b0000000000),
    .CLK_COR_SEQ_1_ENABLE(4'b1111),
    .CLK_COR_SEQ_2_1(10'b0100000000),
    .CLK_COR_SEQ_2_2(10'b0000000000),
    .CLK_COR_SEQ_2_3(10'b0000000000),
    .CLK_COR_SEQ_2_4(10'b0000000000),
    .CLK_COR_SEQ_2_ENABLE(4'b1111),
    .CLK_COR_SEQ_2_USE("FALSE"),
    .CLK_COR_SEQ_LEN(1),
    .CPLL_CFG(24'hBC07DC),
    .CPLL_FBDIV(2),
    .CPLL_FBDIV_45(5),
    .CPLL_INIT_CFG(24'h00001E),
    .CPLL_LOCK_CFG(16'h01E8),
    .CPLL_REFCLK_DIV(1),
    .DEC_MCOMMA_DETECT("TRUE"),
    .DEC_PCOMMA_DETECT("TRUE"),
    .DEC_VALID_COMMA_ONLY("FALSE"),
    .DMONITOR_CFG(24'h000A00),
    .ES_CONTROL(6'b000000),
    .ES_ERRDET_EN("TRUE"),
    .ES_EYE_SCAN_EN("TRUE"),
    .ES_HORZ_OFFSET(12'h000),
    .ES_PMA_CFG(10'b0000000000),
    .ES_PRESCALE(5'b00000),
    .ES_QUALIFIER(80'h00000000000000000000),
    .ES_QUAL_MASK(80'hFFFFFFFFFFFFFFFFFFFF),
    .ES_SDATA_MASK(80'hFFFFFFFFFF0000000000),
    .ES_VERT_OFFSET(9'b000000000),
    .FTS_DESKEW_SEQ_ENABLE(4'b1111),
    .FTS_LANE_DESKEW_CFG(4'b1111),
    .FTS_LANE_DESKEW_EN("FALSE"),
    .GEARBOX_MODE(3'b000),
    .IS_CPLLLOCKDETCLK_INVERTED(1'b0),
    .IS_DRPCLK_INVERTED(1'b0),
    .IS_GTGREFCLK_INVERTED(1'b0),
    .IS_RXUSRCLK2_INVERTED(1'b0),
    .IS_RXUSRCLK_INVERTED(1'b0),
    .IS_TXPHDLYTSTCLK_INVERTED(1'b0),
    .IS_TXUSRCLK2_INVERTED(1'b0),
    .IS_TXUSRCLK_INVERTED(1'b0),
    .OUTREFCLK_SEL_INV(2'b11),
    .PCS_PCIE_EN("FALSE"),
    .PCS_RSVD_ATTR(48'h000000000000),
    .PD_TRANS_TIME_FROM_P2(12'h03C),
    .PD_TRANS_TIME_NONE_P2(8'h3C),
    .PD_TRANS_TIME_TO_P2(8'h64),
    .PMA_RSV(32'h001E7080),
    .PMA_RSV2(16'h2070),
    .PMA_RSV3(2'b00),
    .PMA_RSV4(32'h00000000),
    .RXBUFRESET_TIME(5'b00001),
    .RXBUF_ADDR_MODE("FAST"),
    .RXBUF_EIDLE_HI_CNT(4'b1000),
    .RXBUF_EIDLE_LO_CNT(4'b0000),
    .RXBUF_EN("TRUE"),
    .RXBUF_RESET_ON_CB_CHANGE("TRUE"),
    .RXBUF_RESET_ON_COMMAALIGN("FALSE"),
    .RXBUF_RESET_ON_EIDLE("FALSE"),
    .RXBUF_RESET_ON_RATE_CHANGE("TRUE"),
    .RXBUF_THRESH_OVFLW(57),
    .RXBUF_THRESH_OVRD("TRUE"),
    .RXBUF_THRESH_UNDFLW(3),
    .RXCDRFREQRESET_TIME(5'b00001),
    .RXCDRPHRESET_TIME(5'b00001),
    .RXCDR_CFG(72'h0B000023FF10400020),
    .RXCDR_FR_RESET_ON_EIDLE(1'b0),
    .RXCDR_HOLD_DURING_EIDLE(1'b0),
    .RXCDR_LOCK_CFG(6'b010101),
    .RXCDR_PH_RESET_ON_EIDLE(1'b0),
    .RXDFELPMRESET_TIME(7'b0001111),
    .RXDLY_CFG(16'h001F),
    .RXDLY_LCFG(9'h030),
    .RXDLY_TAP_CFG(16'h0000),
    .RXGEARBOX_EN("FALSE"),
    .RXISCANRESET_TIME(5'b00001),
    .RXLPM_HF_CFG(14'b00000011110000),
    .RXLPM_LF_CFG(14'b00000011110000),
    .RXOOB_CFG(7'b0000110),
    .RXOUT_DIV(1),
    .RXPCSRESET_TIME(5'b00001),
    .RXPHDLY_CFG(24'h084020),
    .RXPH_CFG(24'h000000),
    .RXPH_MONITOR_SEL(5'b00000),
    .RXPMARESET_TIME(5'b00011),
    .RXPRBS_ERR_LOOPBACK(1'b0),
    .RXSLIDE_AUTO_WAIT(7),
    .RXSLIDE_MODE("OFF"),
    .RX_BIAS_CFG(12'b000000000100),
    .RX_BUFFER_CFG(6'b000000),
    .RX_CLK25_DIV(20),
    .RX_CLKMUX_PD(1'b1),
    .RX_CM_SEL(2'b11),
    .RX_CM_TRIM(3'b010),
    .RX_DATA_WIDTH(40),
    .RX_DDI_SEL(6'b000000),
    .RX_DEBUG_CFG(12'b000000000000),
    .RX_DEFER_RESET_BUF_EN("TRUE"),
    .RX_DFE_GAIN_CFG(23'h020FEA),
    .RX_DFE_H2_CFG(12'b000000000000),
    .RX_DFE_H3_CFG(12'b000001000000),
    .RX_DFE_H4_CFG(11'b00011110000),
    .RX_DFE_H5_CFG(11'b00011100000),
    .RX_DFE_KL_CFG(13'b0000011111110),
    .RX_DFE_KL_CFG2(32'h301148AC),
    .RX_DFE_LPM_CFG(16'h0104),
    .RX_DFE_LPM_HOLD_DURING_EIDLE(1'b0),
    .RX_DFE_UT_CFG(17'b10001111000000000),
    .RX_DFE_VP_CFG(17'b00011111100000011),
    .RX_DFE_XYD_CFG(13'b0000000000000),
    .RX_DISPERR_SEQ_MATCH("TRUE"),
    .RX_INT_DATAWIDTH(1),
    .RX_OS_CFG(13'b0000010000000),
    .RX_SIG_VALID_DLY(10),
    .RX_XCLK_SEL("RXREC"),
    .SAS_MAX_COM(64),
    .SAS_MIN_COM(36),
    .SATA_BURST_SEQ_LEN(4'b0101),
    .SATA_BURST_VAL(3'b111),
    .SATA_CPLL_CFG("VCO_3000MHZ"),
    .SATA_EIDLE_VAL(3'b111),
    .SATA_MAX_BURST(8),
    .SATA_MAX_INIT(21),
    .SATA_MAX_WAKE(7),
    .SATA_MIN_BURST(4),
    .SATA_MIN_INIT(12),
    .SATA_MIN_WAKE(4),
    .SHOW_REALIGN_COMMA("TRUE"),
    .SIM_CPLLREFCLK_SEL(3'b001),
    .SIM_RECEIVER_DETECT_PASS("TRUE"),
    .SIM_RESET_SPEEDUP("TRUE"),
    .SIM_TX_EIDLE_DRIVE_LEVEL("X"),
    .SIM_VERSION("4.0"),
    .TERM_RCAL_CFG(5'b10000),
    .TERM_RCAL_OVRD(1'b0),
    .TRANS_TIME_RATE(8'h0E),
    .TST_RSV(32'h00000000),
    .TXBUF_EN("TRUE"),
    .TXBUF_RESET_ON_RATE_CHANGE("TRUE"),
    .TXDLY_CFG(16'h001F),
    .TXDLY_LCFG(9'h030),
    .TXDLY_TAP_CFG(16'h0000),
    .TXGEARBOX_EN("FALSE"),
    .TXOUT_DIV(1),
    .TXPCSRESET_TIME(5'b00001),
    .TXPHDLY_CFG(24'h084020),
    .TXPH_CFG(16'h0780),
    .TXPH_MONITOR_SEL(5'b00000),
    .TXPMARESET_TIME(5'b00001),
    .TX_CLK25_DIV(20),
    .TX_CLKMUX_PD(1'b1),
    .TX_DATA_WIDTH(40),
    .TX_DEEMPH0(5'b00000),
    .TX_DEEMPH1(5'b00000),
    .TX_DRIVE_MODE("DIRECT"),
    .TX_EIDLE_ASSERT_DELAY(3'b110),
    .TX_EIDLE_DEASSERT_DELAY(3'b100),
    .TX_INT_DATAWIDTH(1),
    .TX_LOOPBACK_DRIVE_HIZ("FALSE"),
    .TX_MAINCURSOR_SEL(1'b0),
    .TX_MARGIN_FULL_0(7'b1001110),
    .TX_MARGIN_FULL_1(7'b1001001),
    .TX_MARGIN_FULL_2(7'b1000101),
    .TX_MARGIN_FULL_3(7'b1000010),
    .TX_MARGIN_FULL_4(7'b1000000),
    .TX_MARGIN_LOW_0(7'b1000110),
    .TX_MARGIN_LOW_1(7'b1000100),
    .TX_MARGIN_LOW_2(7'b1000010),
    .TX_MARGIN_LOW_3(7'b1000000),
    .TX_MARGIN_LOW_4(7'b1000000),
    .TX_PREDRIVER_MODE(1'b0),
    .TX_QPI_STATUS_EN(1'b0),
    .TX_RXDETECT_CFG(14'h1832),
    .TX_RXDETECT_REF(3'b100),
    .TX_XCLK_SEL("TXOUT"),
    .UCODEER_CLR(1'b0)) 
    i_gtxe2_channel
       (.CFGRESET(1'b0),
        .CLKRSVD({1'b0,1'b0,1'b0,1'b0}),
        .CPLLFBCLKLOST(NLW_i_gtxe2_channel_CPLLFBCLKLOST_UNCONNECTED),
        .CPLLLOCK(cpll_locked_s),
        .CPLLLOCKDETCLK(up_clk),
        .CPLLLOCKEN(1'b1),
        .CPLLPD(1'b0),
        .CPLLREFCLKLOST(NLW_i_gtxe2_channel_CPLLREFCLKLOST_UNCONNECTED),
        .CPLLREFCLKSEL({1'b0,1'b0,1'b1}),
        .CPLLRESET(up_cpll_rst_3),
        .DMONITOROUT(NLW_i_gtxe2_channel_DMONITOROUT_UNCONNECTED[7:0]),
        .DRPADDR(up_addr_int),
        .DRPCLK(up_clk),
        .DRPDI(up_wdata_int),
        .DRPDO(up_rdata_s),
        .DRPEN(up_enb_int),
        .DRPRDY(up_ready_s),
        .DRPWE(up_wr_int),
        .EYESCANDATAERROR(NLW_i_gtxe2_channel_EYESCANDATAERROR_UNCONNECTED),
        .EYESCANMODE(1'b0),
        .EYESCANRESET(1'b0),
        .EYESCANTRIGGER(1'b0),
        .GTGREFCLK(1'b0),
        .GTNORTHREFCLK0(1'b0),
        .GTNORTHREFCLK1(1'b0),
        .GTREFCLK0(cpll_ref_clk_3),
        .GTREFCLK1(1'b0),
        .GTREFCLKMONITOR(NLW_i_gtxe2_channel_GTREFCLKMONITOR_UNCONNECTED),
        .GTRESETSEL(1'b0),
        .GTRSVD({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .GTRXRESET(up_rx_rst_3),
        .GTSOUTHREFCLK0(1'b0),
        .GTSOUTHREFCLK1(1'b0),
        .GTTXRESET(up_tx_rst_3),
        .GTXRXN(rx_3_n),
        .GTXRXP(rx_3_p),
        .GTXTXN(tx_3_n),
        .GTXTXP(tx_3_p),
        .LOOPBACK({1'b0,1'b0,1'b0}),
        .PCSRSVDIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCSRSVDIN2({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCSRSVDOUT(NLW_i_gtxe2_channel_PCSRSVDOUT_UNCONNECTED[15:0]),
        .PHYSTATUS(NLW_i_gtxe2_channel_PHYSTATUS_UNCONNECTED),
        .PMARSVDIN({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PMARSVDIN2({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .QPLLCLK(qpll2ch_clk),
        .QPLLREFCLK(qpll2ch_ref_clk),
        .RESETOVRD(1'b0),
        .RX8B10BEN(1'b1),
        .RXBUFRESET(1'b0),
        .RXBUFSTATUS(NLW_i_gtxe2_channel_RXBUFSTATUS_UNCONNECTED[2:0]),
        .RXBYTEISALIGNED(NLW_i_gtxe2_channel_RXBYTEISALIGNED_UNCONNECTED),
        .RXBYTEREALIGN(NLW_i_gtxe2_channel_RXBYTEREALIGN_UNCONNECTED),
        .RXCDRFREQRESET(1'b0),
        .RXCDRHOLD(1'b0),
        .RXCDRLOCK(NLW_i_gtxe2_channel_RXCDRLOCK_UNCONNECTED),
        .RXCDROVRDEN(1'b0),
        .RXCDRRESET(1'b0),
        .RXCDRRESETRSV(1'b0),
        .RXCHANBONDSEQ(NLW_i_gtxe2_channel_RXCHANBONDSEQ_UNCONNECTED),
        .RXCHANISALIGNED(NLW_i_gtxe2_channel_RXCHANISALIGNED_UNCONNECTED),
        .RXCHANREALIGN(NLW_i_gtxe2_channel_RXCHANREALIGN_UNCONNECTED),
        .RXCHARISCOMMA(NLW_i_gtxe2_channel_RXCHARISCOMMA_UNCONNECTED[7:0]),
        .RXCHARISK({NLW_i_gtxe2_channel_RXCHARISK_UNCONNECTED[7:4],rx_charisk_3}),
        .RXCHBONDEN(1'b0),
        .RXCHBONDI({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .RXCHBONDLEVEL({1'b0,1'b0,1'b0}),
        .RXCHBONDMASTER(1'b1),
        .RXCHBONDO(NLW_i_gtxe2_channel_RXCHBONDO_UNCONNECTED[4:0]),
        .RXCHBONDSLAVE(1'b0),
        .RXCLKCORCNT(NLW_i_gtxe2_channel_RXCLKCORCNT_UNCONNECTED[1:0]),
        .RXCOMINITDET(NLW_i_gtxe2_channel_RXCOMINITDET_UNCONNECTED),
        .RXCOMMADET(NLW_i_gtxe2_channel_RXCOMMADET_UNCONNECTED),
        .RXCOMMADETEN(1'b1),
        .RXCOMSASDET(NLW_i_gtxe2_channel_RXCOMSASDET_UNCONNECTED),
        .RXCOMWAKEDET(NLW_i_gtxe2_channel_RXCOMWAKEDET_UNCONNECTED),
        .RXDATA({NLW_i_gtxe2_channel_RXDATA_UNCONNECTED[63:32],rx_data_3}),
        .RXDATAVALID(NLW_i_gtxe2_channel_RXDATAVALID_UNCONNECTED),
        .RXDDIEN(1'b0),
        .RXDFEAGCHOLD(1'b0),
        .RXDFEAGCOVRDEN(1'b0),
        .RXDFECM1EN(1'b0),
        .RXDFELFHOLD(1'b0),
        .RXDFELFOVRDEN(1'b0),
        .RXDFELPMRESET(1'b0),
        .RXDFETAP2HOLD(1'b0),
        .RXDFETAP2OVRDEN(1'b0),
        .RXDFETAP3HOLD(1'b0),
        .RXDFETAP3OVRDEN(1'b0),
        .RXDFETAP4HOLD(1'b0),
        .RXDFETAP4OVRDEN(1'b0),
        .RXDFETAP5HOLD(1'b0),
        .RXDFETAP5OVRDEN(1'b0),
        .RXDFEUTHOLD(1'b0),
        .RXDFEUTOVRDEN(1'b0),
        .RXDFEVPHOLD(1'b0),
        .RXDFEVPOVRDEN(1'b0),
        .RXDFEVSEN(1'b0),
        .RXDFEXYDEN(1'b1),
        .RXDFEXYDHOLD(1'b0),
        .RXDFEXYDOVRDEN(1'b0),
        .RXDISPERR({NLW_i_gtxe2_channel_RXDISPERR_UNCONNECTED[7:4],rx_disperr_3}),
        .RXDLYBYPASS(1'b1),
        .RXDLYEN(1'b0),
        .RXDLYOVRDEN(1'b0),
        .RXDLYSRESET(1'b0),
        .RXDLYSRESETDONE(NLW_i_gtxe2_channel_RXDLYSRESETDONE_UNCONNECTED),
        .RXELECIDLE(NLW_i_gtxe2_channel_RXELECIDLE_UNCONNECTED),
        .RXELECIDLEMODE({1'b1,1'b1}),
        .RXGEARBOXSLIP(1'b0),
        .RXHEADER(NLW_i_gtxe2_channel_RXHEADER_UNCONNECTED[2:0]),
        .RXHEADERVALID(NLW_i_gtxe2_channel_RXHEADERVALID_UNCONNECTED),
        .RXLPMEN(up_rx_lpm_dfe_n_3),
        .RXLPMHFHOLD(1'b0),
        .RXLPMHFOVRDEN(1'b0),
        .RXLPMLFHOLD(1'b0),
        .RXLPMLFKLOVRDEN(1'b0),
        .RXMCOMMAALIGNEN(rx_calign_3),
        .RXMONITOROUT(NLW_i_gtxe2_channel_RXMONITOROUT_UNCONNECTED[6:0]),
        .RXMONITORSEL({1'b0,1'b0}),
        .RXNOTINTABLE({NLW_i_gtxe2_channel_RXNOTINTABLE_UNCONNECTED[7:4],rx_notintable_3}),
        .RXOOBRESET(1'b0),
        .RXOSHOLD(1'b0),
        .RXOSOVRDEN(1'b0),
        .RXOUTCLK(rx_out_clk_s),
        .RXOUTCLKFABRIC(NLW_i_gtxe2_channel_RXOUTCLKFABRIC_UNCONNECTED),
        .RXOUTCLKPCS(NLW_i_gtxe2_channel_RXOUTCLKPCS_UNCONNECTED),
        .RXOUTCLKSEL(up_rx_out_clk_sel_3),
        .RXPCOMMAALIGNEN(rx_calign_3),
        .RXPCSRESET(1'b0),
        .RXPD({1'b0,1'b0}),
        .RXPHALIGN(1'b0),
        .RXPHALIGNDONE(NLW_i_gtxe2_channel_RXPHALIGNDONE_UNCONNECTED),
        .RXPHALIGNEN(1'b0),
        .RXPHDLYPD(1'b0),
        .RXPHDLYRESET(1'b0),
        .RXPHMONITOR(NLW_i_gtxe2_channel_RXPHMONITOR_UNCONNECTED[4:0]),
        .RXPHOVRDEN(1'b0),
        .RXPHSLIPMONITOR(NLW_i_gtxe2_channel_RXPHSLIPMONITOR_UNCONNECTED[4:0]),
        .RXPMARESET(1'b0),
        .RXPOLARITY(1'b0),
        .RXPRBSCNTRESET(1'b0),
        .RXPRBSERR(NLW_i_gtxe2_channel_RXPRBSERR_UNCONNECTED),
        .RXPRBSSEL({1'b0,1'b0,1'b0}),
        .RXQPIEN(1'b0),
        .RXQPISENN(NLW_i_gtxe2_channel_RXQPISENN_UNCONNECTED),
        .RXQPISENP(NLW_i_gtxe2_channel_RXQPISENP_UNCONNECTED),
        .RXRATE(rx_rate_m2),
        .RXRATEDONE(NLW_i_gtxe2_channel_RXRATEDONE_UNCONNECTED),
        .RXRESETDONE(rx_rst_done_s),
        .RXSLIDE(1'b0),
        .RXSTARTOFSEQ(NLW_i_gtxe2_channel_RXSTARTOFSEQ_UNCONNECTED),
        .RXSTATUS(NLW_i_gtxe2_channel_RXSTATUS_UNCONNECTED[2:0]),
        .RXSYSCLKSEL(up_rx_sys_clk_sel_3),
        .RXUSERRDY(up_rx_user_ready_3),
        .RXUSRCLK(rx_clk_3),
        .RXUSRCLK2(rx_clk_3),
        .RXVALID(NLW_i_gtxe2_channel_RXVALID_UNCONNECTED),
        .SETERRSTATUS(1'b0),
        .TSTIN({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .TSTOUT(NLW_i_gtxe2_channel_TSTOUT_UNCONNECTED[9:0]),
        .TX8B10BBYPASS({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .TX8B10BEN(1'b1),
        .TXBUFDIFFCTRL({1'b1,1'b0,1'b0}),
        .TXBUFSTATUS(NLW_i_gtxe2_channel_TXBUFSTATUS_UNCONNECTED[1:0]),
        .TXCHARDISPMODE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .TXCHARDISPVAL({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .TXCHARISK({1'b0,1'b0,1'b0,1'b0,tx_charisk_3}),
        .TXCOMFINISH(NLW_i_gtxe2_channel_TXCOMFINISH_UNCONNECTED),
        .TXCOMINIT(1'b0),
        .TXCOMSAS(1'b0),
        .TXCOMWAKE(1'b0),
        .TXDATA({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,tx_data_3}),
        .TXDEEMPH(1'b0),
        .TXDETECTRX(1'b0),
        .TXDIFFCTRL(up_tx_diffctrl_3),
        .TXDIFFPD(1'b0),
        .TXDLYBYPASS(1'b1),
        .TXDLYEN(1'b0),
        .TXDLYHOLD(1'b0),
        .TXDLYOVRDEN(1'b0),
        .TXDLYSRESET(1'b0),
        .TXDLYSRESETDONE(NLW_i_gtxe2_channel_TXDLYSRESETDONE_UNCONNECTED),
        .TXDLYUPDOWN(1'b0),
        .TXELECIDLE(1'b0),
        .TXGEARBOXREADY(NLW_i_gtxe2_channel_TXGEARBOXREADY_UNCONNECTED),
        .TXHEADER({1'b0,1'b0,1'b0}),
        .TXINHIBIT(1'b0),
        .TXMAINCURSOR({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .TXMARGIN({1'b0,1'b0,1'b0}),
        .TXOUTCLK(tx_out_clk_s),
        .TXOUTCLKFABRIC(NLW_i_gtxe2_channel_TXOUTCLKFABRIC_UNCONNECTED),
        .TXOUTCLKPCS(NLW_i_gtxe2_channel_TXOUTCLKPCS_UNCONNECTED),
        .TXOUTCLKSEL(up_tx_out_clk_sel_3),
        .TXPCSRESET(1'b0),
        .TXPD({1'b0,1'b0}),
        .TXPDELECIDLEMODE(1'b0),
        .TXPHALIGN(1'b0),
        .TXPHALIGNDONE(NLW_i_gtxe2_channel_TXPHALIGNDONE_UNCONNECTED),
        .TXPHALIGNEN(1'b0),
        .TXPHDLYPD(1'b0),
        .TXPHDLYRESET(1'b0),
        .TXPHDLYTSTCLK(1'b0),
        .TXPHINIT(1'b0),
        .TXPHINITDONE(NLW_i_gtxe2_channel_TXPHINITDONE_UNCONNECTED),
        .TXPHOVRDEN(1'b0),
        .TXPISOPD(1'b0),
        .TXPMARESET(1'b0),
        .TXPOLARITY(1'b0),
        .TXPOSTCURSOR(up_tx_postcursor_3),
        .TXPOSTCURSORINV(1'b0),
        .TXPRBSFORCEERR(1'b0),
        .TXPRBSSEL({1'b0,1'b0,1'b0}),
        .TXPRECURSOR(up_tx_precursor_3),
        .TXPRECURSORINV(1'b0),
        .TXQPIBIASEN(1'b0),
        .TXQPISENN(NLW_i_gtxe2_channel_TXQPISENN_UNCONNECTED),
        .TXQPISENP(NLW_i_gtxe2_channel_TXQPISENP_UNCONNECTED),
        .TXQPISTRONGPDOWN(1'b0),
        .TXQPIWEAKPUP(1'b0),
        .TXRATE(tx_rate_m2),
        .TXRATEDONE(NLW_i_gtxe2_channel_TXRATEDONE_UNCONNECTED),
        .TXRESETDONE(tx_rst_done_s),
        .TXSEQUENCE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .TXSTARTSEQ(1'b0),
        .TXSWING(1'b0),
        .TXSYSCLKSEL(up_tx_sys_clk_sel_3),
        .TXUSERRDY(up_tx_user_ready_3),
        .TXUSRCLK(tx_clk_3),
        .TXUSRCLK2(tx_clk_3));
  (* BOX_TYPE = "PRIMITIVE" *) 
  BUFG i_rx_bufg
       (.I(rx_out_clk_s),
        .O(rx_out_clk_3));
  (* BOX_TYPE = "PRIMITIVE" *) 
  BUFG i_tx_bufg
       (.I(tx_out_clk_s),
        .O(tx_out_clk_3));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m1_reg[0] 
       (.C(rx_clk_3),
        .CE(1'b1),
        .D(up_rx_rate_3[0]),
        .Q(rx_rate_m1[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m1_reg[1] 
       (.C(rx_clk_3),
        .CE(1'b1),
        .D(up_rx_rate_3[1]),
        .Q(rx_rate_m1[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m1_reg[2] 
       (.C(rx_clk_3),
        .CE(1'b1),
        .D(up_rx_rate_3[2]),
        .Q(rx_rate_m1[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m2_reg[0] 
       (.C(rx_clk_3),
        .CE(1'b1),
        .D(rx_rate_m1[0]),
        .Q(rx_rate_m2[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m2_reg[1] 
       (.C(rx_clk_3),
        .CE(1'b1),
        .D(rx_rate_m1[1]),
        .Q(rx_rate_m2[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m2_reg[2] 
       (.C(rx_clk_3),
        .CE(1'b1),
        .D(rx_rate_m1[2]),
        .Q(rx_rate_m2[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m1_reg[0] 
       (.C(tx_clk_3),
        .CE(1'b1),
        .D(up_tx_rate_3[0]),
        .Q(tx_rate_m1[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m1_reg[1] 
       (.C(tx_clk_3),
        .CE(1'b1),
        .D(up_tx_rate_3[1]),
        .Q(tx_rate_m1[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m1_reg[2] 
       (.C(tx_clk_3),
        .CE(1'b1),
        .D(up_tx_rate_3[2]),
        .Q(tx_rate_m1[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m2_reg[0] 
       (.C(tx_clk_3),
        .CE(1'b1),
        .D(tx_rate_m1[0]),
        .Q(tx_rate_m2[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m2_reg[1] 
       (.C(tx_clk_3),
        .CE(1'b1),
        .D(tx_rate_m1[1]),
        .Q(tx_rate_m2[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m2_reg[2] 
       (.C(tx_clk_3),
        .CE(1'b1),
        .D(tx_rate_m1[2]),
        .Q(tx_rate_m2[2]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[0]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_3[0]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_3[0]),
        .I4(up_es_addr_3[0]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_addr_int[0]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[1]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_3[1]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_3[1]),
        .I4(up_es_addr_3[1]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_addr_int[1]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[2]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_3[2]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_3[2]),
        .I4(up_es_addr_3[2]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_addr_int[2]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[3]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_3[3]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_3[3]),
        .I4(up_es_addr_3[3]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_addr_int[3]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[4]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_3[4]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_3[4]),
        .I4(up_es_addr_3[4]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_addr_int[4]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[5]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_3[5]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_3[5]),
        .I4(up_es_addr_3[5]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_addr_int[5]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[6]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_3[6]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_3[6]),
        .I4(up_es_addr_3[6]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_addr_int[6]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[7]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_3[7]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_3[7]),
        .I4(up_es_addr_3[7]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_addr_int[7]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[8]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_3[8]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_3[8]),
        .I4(up_es_addr_3[8]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_addr_int[8]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    \up_addr_int[8]_i_2__2 
       (.I0(up_rx_enb_3),
        .I1(up_tx_enb_3),
        .I2(up_es_enb_3),
        .I3(p_0_in),
        .O(up_sel_int[1]));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \up_addr_int[8]_i_3__2 
       (.I0(up_es_enb_3),
        .I1(p_0_in),
        .I2(up_rx_enb_3),
        .O(up_sel_int[0]));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \up_addr_int[8]_i_4__2 
       (.I0(up_es_enb_3),
        .I1(p_0_in),
        .O(\up_addr_int[8]_i_4__2_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_addr_int[0]_i_1__2_n_0 ),
        .Q(up_addr_int[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_addr_int[1]_i_1__2_n_0 ),
        .Q(up_addr_int[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_addr_int[2]_i_1__2_n_0 ),
        .Q(up_addr_int[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_addr_int[3]_i_1__2_n_0 ),
        .Q(up_addr_int[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_addr_int[4]_i_1__2_n_0 ),
        .Q(up_addr_int[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_addr_int[5]_i_1__2_n_0 ),
        .Q(up_addr_int[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_addr_int[6]_i_1__2_n_0 ),
        .Q(up_addr_int[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_addr_int[7]_i_1__2_n_0 ),
        .Q(up_addr_int[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_addr_int[8]_i_1__2_n_0 ),
        .Q(up_addr_int[8]));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT4 #(
    .INIT(16'h0F0E)) 
    up_enb_int_i_1__2
       (.I0(up_tx_enb_3),
        .I1(up_rx_enb_3),
        .I2(p_0_in),
        .I3(up_es_enb_3),
        .O(up_enb_int1_out));
  FDCE #(
    .INIT(1'b0)) 
    up_enb_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(up_enb_int1_out),
        .Q(up_enb_int));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[0]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[0]),
        .O(p_0_in__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[10]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[10]),
        .O(p_0_in__0[10]));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[11]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[11]),
        .O(p_0_in__0[11]));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[12]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[12]),
        .O(p_0_in__0[12]));
  (* SOFT_HLUTNM = "soft_lutpair100" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[13]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[13]),
        .O(p_0_in__0[13]));
  (* SOFT_HLUTNM = "soft_lutpair101" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[14]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[14]),
        .O(p_0_in__0[14]));
  (* SOFT_HLUTNM = "soft_lutpair102" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[15]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[15]),
        .O(p_0_in__0[15]));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[1]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[1]),
        .O(p_0_in__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[2]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[2]),
        .O(p_0_in__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[3]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[3]),
        .O(p_0_in__0[3]));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[4]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[4]),
        .O(p_0_in__0[4]));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[5]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[5]),
        .O(p_0_in__0[5]));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[6]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[6]),
        .O(p_0_in__0[6]));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[7]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[7]),
        .O(p_0_in__0[7]));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[8]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[8]),
        .O(p_0_in__0[8]));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[9]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[9]),
        .O(p_0_in__0[9]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(p_0_in__0[0]),
        .Q(up_es_rdata_3[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[10] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(p_0_in__0[10]),
        .Q(up_es_rdata_3[10]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[11] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(p_0_in__0[11]),
        .Q(up_es_rdata_3[11]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[12] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(p_0_in__0[12]),
        .Q(up_es_rdata_3[12]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[13] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(p_0_in__0[13]),
        .Q(up_es_rdata_3[13]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[14] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(p_0_in__0[14]),
        .Q(up_es_rdata_3[14]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[15] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(p_0_in__0[15]),
        .Q(up_es_rdata_3[15]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(p_0_in__0[1]),
        .Q(up_es_rdata_3[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(p_0_in__0[2]),
        .Q(up_es_rdata_3[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(p_0_in__0[3]),
        .Q(up_es_rdata_3[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(p_0_in__0[4]),
        .Q(up_es_rdata_3[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(p_0_in__0[5]),
        .Q(up_es_rdata_3[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(p_0_in__0[6]),
        .Q(up_es_rdata_3[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(p_0_in__0[7]),
        .Q(up_es_rdata_3[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(p_0_in__0[8]),
        .Q(up_es_rdata_3[8]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[9] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(p_0_in__0[9]),
        .Q(up_es_rdata_3[9]));
  (* SOFT_HLUTNM = "soft_lutpair103" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    up_es_ready_int_i_1__2
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_ready_s),
        .O(up_es_ready_int_i_1__2_n_0));
  FDCE #(
    .INIT(1'b0)) 
    up_es_ready_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(up_es_ready_int_i_1__2_n_0),
        .Q(up_es_ready_3));
  LUT1 #(
    .INIT(2'h1)) 
    \up_rdata_int[15]_i_2 
       (.I0(up_rstn),
        .O(up_rstn_0));
  (* SOFT_HLUTNM = "soft_lutpair104" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[0]_i_1__2 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[0]),
        .O(\up_rx_rdata_int[0]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair110" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[10]_i_1__2 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[10]),
        .O(\up_rx_rdata_int[10]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair108" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[11]_i_1__2 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[11]),
        .O(\up_rx_rdata_int[11]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair109" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[12]_i_1__2 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[12]),
        .O(\up_rx_rdata_int[12]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair110" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[13]_i_1__2 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[13]),
        .O(\up_rx_rdata_int[13]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair111" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[14]_i_1__2 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[14]),
        .O(\up_rx_rdata_int[14]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair111" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[15]_i_1__2 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[15]),
        .O(\up_rx_rdata_int[15]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair105" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[1]_i_1__2 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[1]),
        .O(\up_rx_rdata_int[1]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair106" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[2]_i_1__2 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[2]),
        .O(\up_rx_rdata_int[2]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair106" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[3]_i_1__2 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[3]),
        .O(\up_rx_rdata_int[3]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair104" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[4]_i_1__2 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[4]),
        .O(\up_rx_rdata_int[4]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair105" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[5]_i_1__2 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[5]),
        .O(\up_rx_rdata_int[5]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair107" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[6]_i_1__2 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[6]),
        .O(\up_rx_rdata_int[6]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair107" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[7]_i_1__2 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[7]),
        .O(\up_rx_rdata_int[7]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair108" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[8]_i_1__2 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[8]),
        .O(\up_rx_rdata_int[8]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair109" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[9]_i_1__2 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[9]),
        .O(\up_rx_rdata_int[9]_i_1__2_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_rx_rdata_int[0]_i_1__2_n_0 ),
        .Q(up_rx_rdata_3[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[10] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_rx_rdata_int[10]_i_1__2_n_0 ),
        .Q(up_rx_rdata_3[10]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[11] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_rx_rdata_int[11]_i_1__2_n_0 ),
        .Q(up_rx_rdata_3[11]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[12] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_rx_rdata_int[12]_i_1__2_n_0 ),
        .Q(up_rx_rdata_3[12]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[13] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_rx_rdata_int[13]_i_1__2_n_0 ),
        .Q(up_rx_rdata_3[13]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[14] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_rx_rdata_int[14]_i_1__2_n_0 ),
        .Q(up_rx_rdata_3[14]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[15] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_rx_rdata_int[15]_i_1__2_n_0 ),
        .Q(up_rx_rdata_3[15]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_rx_rdata_int[1]_i_1__2_n_0 ),
        .Q(up_rx_rdata_3[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_rx_rdata_int[2]_i_1__2_n_0 ),
        .Q(up_rx_rdata_3[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_rx_rdata_int[3]_i_1__2_n_0 ),
        .Q(up_rx_rdata_3[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_rx_rdata_int[4]_i_1__2_n_0 ),
        .Q(up_rx_rdata_3[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_rx_rdata_int[5]_i_1__2_n_0 ),
        .Q(up_rx_rdata_3[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_rx_rdata_int[6]_i_1__2_n_0 ),
        .Q(up_rx_rdata_3[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_rx_rdata_int[7]_i_1__2_n_0 ),
        .Q(up_rx_rdata_3[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_rx_rdata_int[8]_i_1__2_n_0 ),
        .Q(up_rx_rdata_3[8]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[9] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_rx_rdata_int[9]_i_1__2_n_0 ),
        .Q(up_rx_rdata_3[9]));
  LUT4 #(
    .INIT(16'h0800)) 
    up_rx_ready_int_i_1__2
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_ready_s),
        .O(up_rx_ready_int_i_1__2_n_0));
  FDCE #(
    .INIT(1'b0)) 
    up_rx_ready_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(up_rx_ready_int_i_1__2_n_0),
        .Q(up_rx_ready_3));
  (* ASYNC_REG *) 
  FDCE #(
    .INIT(1'b0)) 
    up_rx_rst_done_m1_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(rx_rst_done_s),
        .Q(up_rx_rst_done_m1));
  (* ASYNC_REG *) 
  FDCE #(
    .INIT(1'b0)) 
    up_rx_rst_done_m2_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(up_rx_rst_done_m1),
        .Q(up_rx_rst_done_3));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT5 #(
    .INIT(32'h0F440044)) 
    \up_sel_int[0]_i_1__2 
       (.I0(up_es_enb_3),
        .I1(up_rx_enb_3),
        .I2(up_ready_s),
        .I3(p_0_in),
        .I4(\up_sel_int_reg_n_0_[0] ),
        .O(\up_sel_int[0]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'h00FF040400000404)) 
    \up_sel_int[1]_i_1__2 
       (.I0(up_rx_enb_3),
        .I1(up_tx_enb_3),
        .I2(up_es_enb_3),
        .I3(up_ready_s),
        .I4(p_0_in),
        .I5(\up_sel_int_reg_n_0_[1] ),
        .O(\up_sel_int[1]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT5 #(
    .INIT(32'h00FFFEFE)) 
    \up_sel_int[2]_i_1__2 
       (.I0(up_tx_enb_3),
        .I1(up_rx_enb_3),
        .I2(up_es_enb_3),
        .I3(up_ready_s),
        .I4(p_0_in),
        .O(\up_sel_int[2]_i_1__2_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_sel_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_sel_int[0]_i_1__2_n_0 ),
        .Q(\up_sel_int_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \up_sel_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_sel_int[1]_i_1__2_n_0 ),
        .Q(\up_sel_int_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \up_sel_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_sel_int[2]_i_1__2_n_0 ),
        .Q(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[0]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[0]),
        .O(\up_tx_rdata_int[0]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[10]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[10]),
        .O(\up_tx_rdata_int[10]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[11]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[11]),
        .O(\up_tx_rdata_int[11]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[12]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[12]),
        .O(\up_tx_rdata_int[12]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair100" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[13]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[13]),
        .O(\up_tx_rdata_int[13]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair101" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[14]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[14]),
        .O(\up_tx_rdata_int[14]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair102" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[15]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[15]),
        .O(\up_tx_rdata_int[15]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[1]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[1]),
        .O(\up_tx_rdata_int[1]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[2]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[2]),
        .O(\up_tx_rdata_int[2]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[3]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[3]),
        .O(\up_tx_rdata_int[3]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[4]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[4]),
        .O(\up_tx_rdata_int[4]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[5]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[5]),
        .O(\up_tx_rdata_int[5]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[6]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[6]),
        .O(\up_tx_rdata_int[6]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[7]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[7]),
        .O(\up_tx_rdata_int[7]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[8]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[8]),
        .O(\up_tx_rdata_int[8]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[9]_i_1__2 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[9]),
        .O(\up_tx_rdata_int[9]_i_1__2_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_tx_rdata_int[0]_i_1__2_n_0 ),
        .Q(up_tx_rdata_3[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[10] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_tx_rdata_int[10]_i_1__2_n_0 ),
        .Q(up_tx_rdata_3[10]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[11] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_tx_rdata_int[11]_i_1__2_n_0 ),
        .Q(up_tx_rdata_3[11]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[12] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_tx_rdata_int[12]_i_1__2_n_0 ),
        .Q(up_tx_rdata_3[12]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[13] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_tx_rdata_int[13]_i_1__2_n_0 ),
        .Q(up_tx_rdata_3[13]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[14] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_tx_rdata_int[14]_i_1__2_n_0 ),
        .Q(up_tx_rdata_3[14]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[15] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_tx_rdata_int[15]_i_1__2_n_0 ),
        .Q(up_tx_rdata_3[15]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_tx_rdata_int[1]_i_1__2_n_0 ),
        .Q(up_tx_rdata_3[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_tx_rdata_int[2]_i_1__2_n_0 ),
        .Q(up_tx_rdata_3[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_tx_rdata_int[3]_i_1__2_n_0 ),
        .Q(up_tx_rdata_3[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_tx_rdata_int[4]_i_1__2_n_0 ),
        .Q(up_tx_rdata_3[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_tx_rdata_int[5]_i_1__2_n_0 ),
        .Q(up_tx_rdata_3[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_tx_rdata_int[6]_i_1__2_n_0 ),
        .Q(up_tx_rdata_3[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_tx_rdata_int[7]_i_1__2_n_0 ),
        .Q(up_tx_rdata_3[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_tx_rdata_int[8]_i_1__2_n_0 ),
        .Q(up_tx_rdata_3[8]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[9] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_tx_rdata_int[9]_i_1__2_n_0 ),
        .Q(up_tx_rdata_3[9]));
  (* SOFT_HLUTNM = "soft_lutpair103" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    up_tx_ready_int_i_1__2
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_ready_s),
        .O(up_tx_ready_int_i_1__2_n_0));
  FDCE #(
    .INIT(1'b0)) 
    up_tx_ready_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(up_tx_ready_int_i_1__2_n_0),
        .Q(up_tx_ready_3));
  (* ASYNC_REG *) 
  FDCE #(
    .INIT(1'b0)) 
    up_tx_rst_done_m1_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(tx_rst_done_s),
        .Q(up_tx_rst_done_m1));
  (* ASYNC_REG *) 
  FDCE #(
    .INIT(1'b0)) 
    up_tx_rst_done_m2_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(up_tx_rst_done_m1),
        .Q(up_tx_rst_done_3));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[0]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_3[0]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_3[0]),
        .I4(up_es_wdata_3[0]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_wdata_int[0]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[10]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_3[10]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_3[10]),
        .I4(up_es_wdata_3[10]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_wdata_int[10]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[11]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_3[11]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_3[11]),
        .I4(up_es_wdata_3[11]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_wdata_int[11]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[12]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_3[12]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_3[12]),
        .I4(up_es_wdata_3[12]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_wdata_int[12]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[13]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_3[13]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_3[13]),
        .I4(up_es_wdata_3[13]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_wdata_int[13]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[14]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_3[14]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_3[14]),
        .I4(up_es_wdata_3[14]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_wdata_int[14]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[15]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_3[15]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_3[15]),
        .I4(up_es_wdata_3[15]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_wdata_int[15]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[1]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_3[1]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_3[1]),
        .I4(up_es_wdata_3[1]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_wdata_int[1]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[2]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_3[2]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_3[2]),
        .I4(up_es_wdata_3[2]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_wdata_int[2]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[3]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_3[3]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_3[3]),
        .I4(up_es_wdata_3[3]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_wdata_int[3]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[4]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_3[4]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_3[4]),
        .I4(up_es_wdata_3[4]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_wdata_int[4]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[5]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_3[5]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_3[5]),
        .I4(up_es_wdata_3[5]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_wdata_int[5]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[6]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_3[6]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_3[6]),
        .I4(up_es_wdata_3[6]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_wdata_int[6]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[7]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_3[7]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_3[7]),
        .I4(up_es_wdata_3[7]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_wdata_int[7]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[8]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_3[8]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_3[8]),
        .I4(up_es_wdata_3[8]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_wdata_int[8]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[9]_i_1__2 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_3[9]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_3[9]),
        .I4(up_es_wdata_3[9]),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(\up_wdata_int[9]_i_1__2_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_wdata_int[0]_i_1__2_n_0 ),
        .Q(up_wdata_int[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[10] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_wdata_int[10]_i_1__2_n_0 ),
        .Q(up_wdata_int[10]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[11] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_wdata_int[11]_i_1__2_n_0 ),
        .Q(up_wdata_int[11]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[12] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_wdata_int[12]_i_1__2_n_0 ),
        .Q(up_wdata_int[12]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[13] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_wdata_int[13]_i_1__2_n_0 ),
        .Q(up_wdata_int[13]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[14] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_wdata_int[14]_i_1__2_n_0 ),
        .Q(up_wdata_int[14]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[15] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_wdata_int[15]_i_1__2_n_0 ),
        .Q(up_wdata_int[15]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_wdata_int[1]_i_1__2_n_0 ),
        .Q(up_wdata_int[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_wdata_int[2]_i_1__2_n_0 ),
        .Q(up_wdata_int[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_wdata_int[3]_i_1__2_n_0 ),
        .Q(up_wdata_int[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_wdata_int[4]_i_1__2_n_0 ),
        .Q(up_wdata_int[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_wdata_int[5]_i_1__2_n_0 ),
        .Q(up_wdata_int[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_wdata_int[6]_i_1__2_n_0 ),
        .Q(up_wdata_int[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_wdata_int[7]_i_1__2_n_0 ),
        .Q(up_wdata_int[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_wdata_int[8]_i_1__2_n_0 ),
        .Q(up_wdata_int[8]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[9] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(\up_wdata_int[9]_i_1__2_n_0 ),
        .Q(up_wdata_int[9]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    up_wr_int_i_1__3
       (.I0(up_sel_int[1]),
        .I1(up_tx_wr_3),
        .I2(up_sel_int[0]),
        .I3(up_rx_wr_3),
        .I4(up_es_wr_3),
        .I5(\up_addr_int[8]_i_4__2_n_0 ),
        .O(up_wr_int2_out));
  FDCE #(
    .INIT(1'b0)) 
    up_wr_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_rstn_0),
        .D(up_wr_int2_out),
        .Q(up_wr_int));
endmodule

(* ORIG_REF_NAME = "util_adxcvr_xch" *) 
module util_adxcvr_0_util_adxcvr_xch__xdcDup__1
   (rx_out_clk_0,
    tx_out_clk_0,
    tx_0_n,
    tx_0_p,
    rx_data_0,
    rx_charisk_0,
    rx_disperr_0,
    rx_notintable_0,
    up_es_ready_0,
    up_rx_rst_done_0,
    up_rx_ready_0,
    up_tx_rst_done_0,
    up_tx_ready_0,
    up_rx_pll_locked_0,
    up_tx_pll_locked_0,
    up_es_rdata_0,
    up_rx_rdata_0,
    up_tx_rdata_0,
    up_clk,
    up_cpll_rst_0,
    cpll_ref_clk_0,
    up_rx_rst_0,
    up_tx_rst_0,
    rx_0_n,
    rx_0_p,
    qpll2ch_clk,
    qpll2ch_ref_clk,
    up_rx_lpm_dfe_n_0,
    rx_calign_0,
    up_rx_user_ready_0,
    rx_clk_0,
    up_tx_user_ready_0,
    tx_clk_0,
    up_rx_sys_clk_sel_0,
    up_tx_sys_clk_sel_0,
    up_rx_out_clk_sel_0,
    up_tx_out_clk_sel_0,
    up_tx_diffctrl_0,
    up_tx_postcursor_0,
    up_tx_precursor_0,
    tx_data_0,
    tx_charisk_0,
    up_wr_int_reg_0,
    qpll2ch_locked,
    up_tx_enb_0,
    up_rx_enb_0,
    up_es_enb_0,
    up_rx_rate_0,
    up_tx_rate_0,
    up_tx_wdata_0,
    up_rx_wdata_0,
    up_es_wdata_0,
    up_tx_addr_0,
    up_rx_addr_0,
    up_es_addr_0,
    up_tx_wr_0,
    up_rx_wr_0,
    up_es_wr_0);
  output rx_out_clk_0;
  output tx_out_clk_0;
  output tx_0_n;
  output tx_0_p;
  output [31:0]rx_data_0;
  output [3:0]rx_charisk_0;
  output [3:0]rx_disperr_0;
  output [3:0]rx_notintable_0;
  output up_es_ready_0;
  output up_rx_rst_done_0;
  output up_rx_ready_0;
  output up_tx_rst_done_0;
  output up_tx_ready_0;
  output up_rx_pll_locked_0;
  output up_tx_pll_locked_0;
  output [15:0]up_es_rdata_0;
  output [15:0]up_rx_rdata_0;
  output [15:0]up_tx_rdata_0;
  input up_clk;
  input up_cpll_rst_0;
  input cpll_ref_clk_0;
  input up_rx_rst_0;
  input up_tx_rst_0;
  input rx_0_n;
  input rx_0_p;
  input qpll2ch_clk;
  input qpll2ch_ref_clk;
  input up_rx_lpm_dfe_n_0;
  input rx_calign_0;
  input up_rx_user_ready_0;
  input rx_clk_0;
  input up_tx_user_ready_0;
  input tx_clk_0;
  input [1:0]up_rx_sys_clk_sel_0;
  input [1:0]up_tx_sys_clk_sel_0;
  input [2:0]up_rx_out_clk_sel_0;
  input [2:0]up_tx_out_clk_sel_0;
  input [3:0]up_tx_diffctrl_0;
  input [4:0]up_tx_postcursor_0;
  input [4:0]up_tx_precursor_0;
  input [31:0]tx_data_0;
  input [3:0]tx_charisk_0;
  input up_wr_int_reg_0;
  input qpll2ch_locked;
  input up_tx_enb_0;
  input up_rx_enb_0;
  input up_es_enb_0;
  input [2:0]up_rx_rate_0;
  input [2:0]up_tx_rate_0;
  input [15:0]up_tx_wdata_0;
  input [15:0]up_rx_wdata_0;
  input [15:0]up_es_wdata_0;
  input [8:0]up_tx_addr_0;
  input [8:0]up_rx_addr_0;
  input [8:0]up_es_addr_0;
  input up_tx_wr_0;
  input up_rx_wr_0;
  input up_es_wr_0;

  wire cpll_locked_s;
  wire cpll_ref_clk_0;
  wire p_0_in;
  wire [15:0]p_0_in__0;
  wire qpll2ch_clk;
  wire qpll2ch_locked;
  wire qpll2ch_ref_clk;
  wire rx_0_n;
  wire rx_0_p;
  wire rx_calign_0;
  wire [3:0]rx_charisk_0;
  wire rx_clk_0;
  wire [31:0]rx_data_0;
  wire [3:0]rx_disperr_0;
  wire [3:0]rx_notintable_0;
  wire rx_out_clk_0;
  wire rx_out_clk_s;
  wire [2:0]rx_rate_m1;
  wire [2:0]rx_rate_m2;
  wire rx_rst_done_s;
  wire tx_0_n;
  wire tx_0_p;
  wire [3:0]tx_charisk_0;
  wire tx_clk_0;
  wire [31:0]tx_data_0;
  wire tx_out_clk_0;
  wire tx_out_clk_s;
  wire [2:0]tx_rate_m1;
  wire [2:0]tx_rate_m2;
  wire tx_rst_done_s;
  wire [8:0]up_addr_int;
  wire \up_addr_int[0]_i_1_n_0 ;
  wire \up_addr_int[1]_i_1_n_0 ;
  wire \up_addr_int[2]_i_1_n_0 ;
  wire \up_addr_int[3]_i_1_n_0 ;
  wire \up_addr_int[4]_i_1_n_0 ;
  wire \up_addr_int[5]_i_1_n_0 ;
  wire \up_addr_int[6]_i_1_n_0 ;
  wire \up_addr_int[7]_i_1_n_0 ;
  wire \up_addr_int[8]_i_1_n_0 ;
  wire \up_addr_int[8]_i_4_n_0 ;
  wire up_clk;
  wire up_cpll_rst_0;
  wire up_enb_int;
  wire up_enb_int1_out;
  wire [8:0]up_es_addr_0;
  wire up_es_enb_0;
  wire [15:0]up_es_rdata_0;
  wire up_es_ready_0;
  wire up_es_ready_int_i_1_n_0;
  wire [15:0]up_es_wdata_0;
  wire up_es_wr_0;
  wire [15:0]up_rdata_s;
  wire up_ready_s;
  wire [8:0]up_rx_addr_0;
  wire up_rx_enb_0;
  wire up_rx_lpm_dfe_n_0;
  wire [2:0]up_rx_out_clk_sel_0;
  wire up_rx_pll_locked_0;
  wire [2:0]up_rx_rate_0;
  wire [15:0]up_rx_rdata_0;
  wire \up_rx_rdata_int[0]_i_1_n_0 ;
  wire \up_rx_rdata_int[10]_i_1_n_0 ;
  wire \up_rx_rdata_int[11]_i_1_n_0 ;
  wire \up_rx_rdata_int[12]_i_1_n_0 ;
  wire \up_rx_rdata_int[13]_i_1_n_0 ;
  wire \up_rx_rdata_int[14]_i_1_n_0 ;
  wire \up_rx_rdata_int[15]_i_1_n_0 ;
  wire \up_rx_rdata_int[1]_i_1_n_0 ;
  wire \up_rx_rdata_int[2]_i_1_n_0 ;
  wire \up_rx_rdata_int[3]_i_1_n_0 ;
  wire \up_rx_rdata_int[4]_i_1_n_0 ;
  wire \up_rx_rdata_int[5]_i_1_n_0 ;
  wire \up_rx_rdata_int[6]_i_1_n_0 ;
  wire \up_rx_rdata_int[7]_i_1_n_0 ;
  wire \up_rx_rdata_int[8]_i_1_n_0 ;
  wire \up_rx_rdata_int[9]_i_1_n_0 ;
  wire up_rx_ready_0;
  wire up_rx_ready_int_i_1_n_0;
  wire up_rx_rst_0;
  wire up_rx_rst_done_0;
  wire up_rx_rst_done_m1;
  wire [1:0]up_rx_sys_clk_sel_0;
  wire up_rx_user_ready_0;
  wire [15:0]up_rx_wdata_0;
  wire up_rx_wr_0;
  wire [1:0]up_sel_int;
  wire \up_sel_int[0]_i_1_n_0 ;
  wire \up_sel_int[1]_i_1_n_0 ;
  wire \up_sel_int[2]_i_1_n_0 ;
  wire \up_sel_int_reg_n_0_[0] ;
  wire \up_sel_int_reg_n_0_[1] ;
  wire [8:0]up_tx_addr_0;
  wire [3:0]up_tx_diffctrl_0;
  wire up_tx_enb_0;
  wire [2:0]up_tx_out_clk_sel_0;
  wire up_tx_pll_locked_0;
  wire [4:0]up_tx_postcursor_0;
  wire [4:0]up_tx_precursor_0;
  wire [2:0]up_tx_rate_0;
  wire [15:0]up_tx_rdata_0;
  wire \up_tx_rdata_int[0]_i_1_n_0 ;
  wire \up_tx_rdata_int[10]_i_1_n_0 ;
  wire \up_tx_rdata_int[11]_i_1_n_0 ;
  wire \up_tx_rdata_int[12]_i_1_n_0 ;
  wire \up_tx_rdata_int[13]_i_1_n_0 ;
  wire \up_tx_rdata_int[14]_i_1_n_0 ;
  wire \up_tx_rdata_int[15]_i_1_n_0 ;
  wire \up_tx_rdata_int[1]_i_1_n_0 ;
  wire \up_tx_rdata_int[2]_i_1_n_0 ;
  wire \up_tx_rdata_int[3]_i_1_n_0 ;
  wire \up_tx_rdata_int[4]_i_1_n_0 ;
  wire \up_tx_rdata_int[5]_i_1_n_0 ;
  wire \up_tx_rdata_int[6]_i_1_n_0 ;
  wire \up_tx_rdata_int[7]_i_1_n_0 ;
  wire \up_tx_rdata_int[8]_i_1_n_0 ;
  wire \up_tx_rdata_int[9]_i_1_n_0 ;
  wire up_tx_ready_0;
  wire up_tx_ready_int_i_1_n_0;
  wire up_tx_rst_0;
  wire up_tx_rst_done_0;
  wire up_tx_rst_done_m1;
  wire [1:0]up_tx_sys_clk_sel_0;
  wire up_tx_user_ready_0;
  wire [15:0]up_tx_wdata_0;
  wire up_tx_wr_0;
  wire [15:0]up_wdata_int;
  wire \up_wdata_int[0]_i_1_n_0 ;
  wire \up_wdata_int[10]_i_1_n_0 ;
  wire \up_wdata_int[11]_i_1_n_0 ;
  wire \up_wdata_int[12]_i_1_n_0 ;
  wire \up_wdata_int[13]_i_1_n_0 ;
  wire \up_wdata_int[14]_i_1_n_0 ;
  wire \up_wdata_int[15]_i_1_n_0 ;
  wire \up_wdata_int[1]_i_1_n_0 ;
  wire \up_wdata_int[2]_i_1_n_0 ;
  wire \up_wdata_int[3]_i_1_n_0 ;
  wire \up_wdata_int[4]_i_1_n_0 ;
  wire \up_wdata_int[5]_i_1_n_0 ;
  wire \up_wdata_int[6]_i_1_n_0 ;
  wire \up_wdata_int[7]_i_1_n_0 ;
  wire \up_wdata_int[8]_i_1_n_0 ;
  wire \up_wdata_int[9]_i_1_n_0 ;
  wire up_wr_int;
  wire up_wr_int2_out;
  wire up_wr_int_reg_0;
  wire NLW_i_gtxe2_channel_CPLLFBCLKLOST_UNCONNECTED;
  wire NLW_i_gtxe2_channel_CPLLREFCLKLOST_UNCONNECTED;
  wire NLW_i_gtxe2_channel_EYESCANDATAERROR_UNCONNECTED;
  wire NLW_i_gtxe2_channel_GTREFCLKMONITOR_UNCONNECTED;
  wire NLW_i_gtxe2_channel_PHYSTATUS_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXBYTEISALIGNED_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXBYTEREALIGN_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCDRLOCK_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCHANBONDSEQ_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCHANISALIGNED_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCHANREALIGN_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCOMINITDET_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCOMMADET_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCOMSASDET_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCOMWAKEDET_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXDATAVALID_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXDLYSRESETDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXELECIDLE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXHEADERVALID_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXOUTCLKFABRIC_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXOUTCLKPCS_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXPHALIGNDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXPRBSERR_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXQPISENN_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXQPISENP_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXRATEDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXSTARTOFSEQ_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXVALID_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXCOMFINISH_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXDLYSRESETDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXGEARBOXREADY_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXOUTCLKFABRIC_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXOUTCLKPCS_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXPHALIGNDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXPHINITDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXQPISENN_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXQPISENP_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXRATEDONE_UNCONNECTED;
  wire [7:0]NLW_i_gtxe2_channel_DMONITOROUT_UNCONNECTED;
  wire [15:0]NLW_i_gtxe2_channel_PCSRSVDOUT_UNCONNECTED;
  wire [2:0]NLW_i_gtxe2_channel_RXBUFSTATUS_UNCONNECTED;
  wire [7:0]NLW_i_gtxe2_channel_RXCHARISCOMMA_UNCONNECTED;
  wire [7:4]NLW_i_gtxe2_channel_RXCHARISK_UNCONNECTED;
  wire [4:0]NLW_i_gtxe2_channel_RXCHBONDO_UNCONNECTED;
  wire [1:0]NLW_i_gtxe2_channel_RXCLKCORCNT_UNCONNECTED;
  wire [63:32]NLW_i_gtxe2_channel_RXDATA_UNCONNECTED;
  wire [7:4]NLW_i_gtxe2_channel_RXDISPERR_UNCONNECTED;
  wire [2:0]NLW_i_gtxe2_channel_RXHEADER_UNCONNECTED;
  wire [6:0]NLW_i_gtxe2_channel_RXMONITOROUT_UNCONNECTED;
  wire [7:4]NLW_i_gtxe2_channel_RXNOTINTABLE_UNCONNECTED;
  wire [4:0]NLW_i_gtxe2_channel_RXPHMONITOR_UNCONNECTED;
  wire [4:0]NLW_i_gtxe2_channel_RXPHSLIPMONITOR_UNCONNECTED;
  wire [2:0]NLW_i_gtxe2_channel_RXSTATUS_UNCONNECTED;
  wire [9:0]NLW_i_gtxe2_channel_TSTOUT_UNCONNECTED;
  wire [1:0]NLW_i_gtxe2_channel_TXBUFSTATUS_UNCONNECTED;

  LUT4 #(
    .INIT(16'h8F80)) 
    \/i_ 
       (.I0(up_rx_sys_clk_sel_0[0]),
        .I1(qpll2ch_locked),
        .I2(up_rx_sys_clk_sel_0[1]),
        .I3(cpll_locked_s),
        .O(up_rx_pll_locked_0));
  LUT4 #(
    .INIT(16'h8F80)) 
    \/i___0 
       (.I0(up_tx_sys_clk_sel_0[0]),
        .I1(qpll2ch_locked),
        .I2(up_tx_sys_clk_sel_0[1]),
        .I3(cpll_locked_s),
        .O(up_tx_pll_locked_0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  GTXE2_CHANNEL #(
    .ALIGN_COMMA_DOUBLE("FALSE"),
    .ALIGN_COMMA_ENABLE(10'b1111111111),
    .ALIGN_COMMA_WORD(4),
    .ALIGN_MCOMMA_DET("TRUE"),
    .ALIGN_MCOMMA_VALUE(10'b1010000011),
    .ALIGN_PCOMMA_DET("TRUE"),
    .ALIGN_PCOMMA_VALUE(10'b0101111100),
    .CBCC_DATA_SOURCE_SEL("DECODED"),
    .CHAN_BOND_KEEP_ALIGN("FALSE"),
    .CHAN_BOND_MAX_SKEW(1),
    .CHAN_BOND_SEQ_1_1(10'b0000000000),
    .CHAN_BOND_SEQ_1_2(10'b0000000000),
    .CHAN_BOND_SEQ_1_3(10'b0000000000),
    .CHAN_BOND_SEQ_1_4(10'b0000000000),
    .CHAN_BOND_SEQ_1_ENABLE(4'b1111),
    .CHAN_BOND_SEQ_2_1(10'b0000000000),
    .CHAN_BOND_SEQ_2_2(10'b0000000000),
    .CHAN_BOND_SEQ_2_3(10'b0000000000),
    .CHAN_BOND_SEQ_2_4(10'b0000000000),
    .CHAN_BOND_SEQ_2_ENABLE(4'b1111),
    .CHAN_BOND_SEQ_2_USE("FALSE"),
    .CHAN_BOND_SEQ_LEN(1),
    .CLK_CORRECT_USE("FALSE"),
    .CLK_COR_KEEP_IDLE("FALSE"),
    .CLK_COR_MAX_LAT(12),
    .CLK_COR_MIN_LAT(8),
    .CLK_COR_PRECEDENCE("TRUE"),
    .CLK_COR_REPEAT_WAIT(0),
    .CLK_COR_SEQ_1_1(10'b0100000000),
    .CLK_COR_SEQ_1_2(10'b0000000000),
    .CLK_COR_SEQ_1_3(10'b0000000000),
    .CLK_COR_SEQ_1_4(10'b0000000000),
    .CLK_COR_SEQ_1_ENABLE(4'b1111),
    .CLK_COR_SEQ_2_1(10'b0100000000),
    .CLK_COR_SEQ_2_2(10'b0000000000),
    .CLK_COR_SEQ_2_3(10'b0000000000),
    .CLK_COR_SEQ_2_4(10'b0000000000),
    .CLK_COR_SEQ_2_ENABLE(4'b1111),
    .CLK_COR_SEQ_2_USE("FALSE"),
    .CLK_COR_SEQ_LEN(1),
    .CPLL_CFG(24'hBC07DC),
    .CPLL_FBDIV(2),
    .CPLL_FBDIV_45(5),
    .CPLL_INIT_CFG(24'h00001E),
    .CPLL_LOCK_CFG(16'h01E8),
    .CPLL_REFCLK_DIV(1),
    .DEC_MCOMMA_DETECT("TRUE"),
    .DEC_PCOMMA_DETECT("TRUE"),
    .DEC_VALID_COMMA_ONLY("FALSE"),
    .DMONITOR_CFG(24'h000A00),
    .ES_CONTROL(6'b000000),
    .ES_ERRDET_EN("TRUE"),
    .ES_EYE_SCAN_EN("TRUE"),
    .ES_HORZ_OFFSET(12'h000),
    .ES_PMA_CFG(10'b0000000000),
    .ES_PRESCALE(5'b00000),
    .ES_QUALIFIER(80'h00000000000000000000),
    .ES_QUAL_MASK(80'hFFFFFFFFFFFFFFFFFFFF),
    .ES_SDATA_MASK(80'hFFFFFFFFFF0000000000),
    .ES_VERT_OFFSET(9'b000000000),
    .FTS_DESKEW_SEQ_ENABLE(4'b1111),
    .FTS_LANE_DESKEW_CFG(4'b1111),
    .FTS_LANE_DESKEW_EN("FALSE"),
    .GEARBOX_MODE(3'b000),
    .IS_CPLLLOCKDETCLK_INVERTED(1'b0),
    .IS_DRPCLK_INVERTED(1'b0),
    .IS_GTGREFCLK_INVERTED(1'b0),
    .IS_RXUSRCLK2_INVERTED(1'b0),
    .IS_RXUSRCLK_INVERTED(1'b0),
    .IS_TXPHDLYTSTCLK_INVERTED(1'b0),
    .IS_TXUSRCLK2_INVERTED(1'b0),
    .IS_TXUSRCLK_INVERTED(1'b0),
    .OUTREFCLK_SEL_INV(2'b11),
    .PCS_PCIE_EN("FALSE"),
    .PCS_RSVD_ATTR(48'h000000000000),
    .PD_TRANS_TIME_FROM_P2(12'h03C),
    .PD_TRANS_TIME_NONE_P2(8'h3C),
    .PD_TRANS_TIME_TO_P2(8'h64),
    .PMA_RSV(32'h001E7080),
    .PMA_RSV2(16'h2070),
    .PMA_RSV3(2'b00),
    .PMA_RSV4(32'h00000000),
    .RXBUFRESET_TIME(5'b00001),
    .RXBUF_ADDR_MODE("FAST"),
    .RXBUF_EIDLE_HI_CNT(4'b1000),
    .RXBUF_EIDLE_LO_CNT(4'b0000),
    .RXBUF_EN("TRUE"),
    .RXBUF_RESET_ON_CB_CHANGE("TRUE"),
    .RXBUF_RESET_ON_COMMAALIGN("FALSE"),
    .RXBUF_RESET_ON_EIDLE("FALSE"),
    .RXBUF_RESET_ON_RATE_CHANGE("TRUE"),
    .RXBUF_THRESH_OVFLW(57),
    .RXBUF_THRESH_OVRD("TRUE"),
    .RXBUF_THRESH_UNDFLW(3),
    .RXCDRFREQRESET_TIME(5'b00001),
    .RXCDRPHRESET_TIME(5'b00001),
    .RXCDR_CFG(72'h0B000023FF10400020),
    .RXCDR_FR_RESET_ON_EIDLE(1'b0),
    .RXCDR_HOLD_DURING_EIDLE(1'b0),
    .RXCDR_LOCK_CFG(6'b010101),
    .RXCDR_PH_RESET_ON_EIDLE(1'b0),
    .RXDFELPMRESET_TIME(7'b0001111),
    .RXDLY_CFG(16'h001F),
    .RXDLY_LCFG(9'h030),
    .RXDLY_TAP_CFG(16'h0000),
    .RXGEARBOX_EN("FALSE"),
    .RXISCANRESET_TIME(5'b00001),
    .RXLPM_HF_CFG(14'b00000011110000),
    .RXLPM_LF_CFG(14'b00000011110000),
    .RXOOB_CFG(7'b0000110),
    .RXOUT_DIV(1),
    .RXPCSRESET_TIME(5'b00001),
    .RXPHDLY_CFG(24'h084020),
    .RXPH_CFG(24'h000000),
    .RXPH_MONITOR_SEL(5'b00000),
    .RXPMARESET_TIME(5'b00011),
    .RXPRBS_ERR_LOOPBACK(1'b0),
    .RXSLIDE_AUTO_WAIT(7),
    .RXSLIDE_MODE("OFF"),
    .RX_BIAS_CFG(12'b000000000100),
    .RX_BUFFER_CFG(6'b000000),
    .RX_CLK25_DIV(20),
    .RX_CLKMUX_PD(1'b1),
    .RX_CM_SEL(2'b11),
    .RX_CM_TRIM(3'b010),
    .RX_DATA_WIDTH(40),
    .RX_DDI_SEL(6'b000000),
    .RX_DEBUG_CFG(12'b000000000000),
    .RX_DEFER_RESET_BUF_EN("TRUE"),
    .RX_DFE_GAIN_CFG(23'h020FEA),
    .RX_DFE_H2_CFG(12'b000000000000),
    .RX_DFE_H3_CFG(12'b000001000000),
    .RX_DFE_H4_CFG(11'b00011110000),
    .RX_DFE_H5_CFG(11'b00011100000),
    .RX_DFE_KL_CFG(13'b0000011111110),
    .RX_DFE_KL_CFG2(32'h301148AC),
    .RX_DFE_LPM_CFG(16'h0104),
    .RX_DFE_LPM_HOLD_DURING_EIDLE(1'b0),
    .RX_DFE_UT_CFG(17'b10001111000000000),
    .RX_DFE_VP_CFG(17'b00011111100000011),
    .RX_DFE_XYD_CFG(13'b0000000000000),
    .RX_DISPERR_SEQ_MATCH("TRUE"),
    .RX_INT_DATAWIDTH(1),
    .RX_OS_CFG(13'b0000010000000),
    .RX_SIG_VALID_DLY(10),
    .RX_XCLK_SEL("RXREC"),
    .SAS_MAX_COM(64),
    .SAS_MIN_COM(36),
    .SATA_BURST_SEQ_LEN(4'b0101),
    .SATA_BURST_VAL(3'b111),
    .SATA_CPLL_CFG("VCO_3000MHZ"),
    .SATA_EIDLE_VAL(3'b111),
    .SATA_MAX_BURST(8),
    .SATA_MAX_INIT(21),
    .SATA_MAX_WAKE(7),
    .SATA_MIN_BURST(4),
    .SATA_MIN_INIT(12),
    .SATA_MIN_WAKE(4),
    .SHOW_REALIGN_COMMA("TRUE"),
    .SIM_CPLLREFCLK_SEL(3'b001),
    .SIM_RECEIVER_DETECT_PASS("TRUE"),
    .SIM_RESET_SPEEDUP("TRUE"),
    .SIM_TX_EIDLE_DRIVE_LEVEL("X"),
    .SIM_VERSION("4.0"),
    .TERM_RCAL_CFG(5'b10000),
    .TERM_RCAL_OVRD(1'b0),
    .TRANS_TIME_RATE(8'h0E),
    .TST_RSV(32'h00000000),
    .TXBUF_EN("TRUE"),
    .TXBUF_RESET_ON_RATE_CHANGE("TRUE"),
    .TXDLY_CFG(16'h001F),
    .TXDLY_LCFG(9'h030),
    .TXDLY_TAP_CFG(16'h0000),
    .TXGEARBOX_EN("FALSE"),
    .TXOUT_DIV(1),
    .TXPCSRESET_TIME(5'b00001),
    .TXPHDLY_CFG(24'h084020),
    .TXPH_CFG(16'h0780),
    .TXPH_MONITOR_SEL(5'b00000),
    .TXPMARESET_TIME(5'b00001),
    .TX_CLK25_DIV(20),
    .TX_CLKMUX_PD(1'b1),
    .TX_DATA_WIDTH(40),
    .TX_DEEMPH0(5'b00000),
    .TX_DEEMPH1(5'b00000),
    .TX_DRIVE_MODE("DIRECT"),
    .TX_EIDLE_ASSERT_DELAY(3'b110),
    .TX_EIDLE_DEASSERT_DELAY(3'b100),
    .TX_INT_DATAWIDTH(1),
    .TX_LOOPBACK_DRIVE_HIZ("FALSE"),
    .TX_MAINCURSOR_SEL(1'b0),
    .TX_MARGIN_FULL_0(7'b1001110),
    .TX_MARGIN_FULL_1(7'b1001001),
    .TX_MARGIN_FULL_2(7'b1000101),
    .TX_MARGIN_FULL_3(7'b1000010),
    .TX_MARGIN_FULL_4(7'b1000000),
    .TX_MARGIN_LOW_0(7'b1000110),
    .TX_MARGIN_LOW_1(7'b1000100),
    .TX_MARGIN_LOW_2(7'b1000010),
    .TX_MARGIN_LOW_3(7'b1000000),
    .TX_MARGIN_LOW_4(7'b1000000),
    .TX_PREDRIVER_MODE(1'b0),
    .TX_QPI_STATUS_EN(1'b0),
    .TX_RXDETECT_CFG(14'h1832),
    .TX_RXDETECT_REF(3'b100),
    .TX_XCLK_SEL("TXOUT"),
    .UCODEER_CLR(1'b0)) 
    i_gtxe2_channel
       (.CFGRESET(1'b0),
        .CLKRSVD({1'b0,1'b0,1'b0,1'b0}),
        .CPLLFBCLKLOST(NLW_i_gtxe2_channel_CPLLFBCLKLOST_UNCONNECTED),
        .CPLLLOCK(cpll_locked_s),
        .CPLLLOCKDETCLK(up_clk),
        .CPLLLOCKEN(1'b1),
        .CPLLPD(1'b0),
        .CPLLREFCLKLOST(NLW_i_gtxe2_channel_CPLLREFCLKLOST_UNCONNECTED),
        .CPLLREFCLKSEL({1'b0,1'b0,1'b1}),
        .CPLLRESET(up_cpll_rst_0),
        .DMONITOROUT(NLW_i_gtxe2_channel_DMONITOROUT_UNCONNECTED[7:0]),
        .DRPADDR(up_addr_int),
        .DRPCLK(up_clk),
        .DRPDI(up_wdata_int),
        .DRPDO(up_rdata_s),
        .DRPEN(up_enb_int),
        .DRPRDY(up_ready_s),
        .DRPWE(up_wr_int),
        .EYESCANDATAERROR(NLW_i_gtxe2_channel_EYESCANDATAERROR_UNCONNECTED),
        .EYESCANMODE(1'b0),
        .EYESCANRESET(1'b0),
        .EYESCANTRIGGER(1'b0),
        .GTGREFCLK(1'b0),
        .GTNORTHREFCLK0(1'b0),
        .GTNORTHREFCLK1(1'b0),
        .GTREFCLK0(cpll_ref_clk_0),
        .GTREFCLK1(1'b0),
        .GTREFCLKMONITOR(NLW_i_gtxe2_channel_GTREFCLKMONITOR_UNCONNECTED),
        .GTRESETSEL(1'b0),
        .GTRSVD({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .GTRXRESET(up_rx_rst_0),
        .GTSOUTHREFCLK0(1'b0),
        .GTSOUTHREFCLK1(1'b0),
        .GTTXRESET(up_tx_rst_0),
        .GTXRXN(rx_0_n),
        .GTXRXP(rx_0_p),
        .GTXTXN(tx_0_n),
        .GTXTXP(tx_0_p),
        .LOOPBACK({1'b0,1'b0,1'b0}),
        .PCSRSVDIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCSRSVDIN2({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCSRSVDOUT(NLW_i_gtxe2_channel_PCSRSVDOUT_UNCONNECTED[15:0]),
        .PHYSTATUS(NLW_i_gtxe2_channel_PHYSTATUS_UNCONNECTED),
        .PMARSVDIN({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PMARSVDIN2({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .QPLLCLK(qpll2ch_clk),
        .QPLLREFCLK(qpll2ch_ref_clk),
        .RESETOVRD(1'b0),
        .RX8B10BEN(1'b1),
        .RXBUFRESET(1'b0),
        .RXBUFSTATUS(NLW_i_gtxe2_channel_RXBUFSTATUS_UNCONNECTED[2:0]),
        .RXBYTEISALIGNED(NLW_i_gtxe2_channel_RXBYTEISALIGNED_UNCONNECTED),
        .RXBYTEREALIGN(NLW_i_gtxe2_channel_RXBYTEREALIGN_UNCONNECTED),
        .RXCDRFREQRESET(1'b0),
        .RXCDRHOLD(1'b0),
        .RXCDRLOCK(NLW_i_gtxe2_channel_RXCDRLOCK_UNCONNECTED),
        .RXCDROVRDEN(1'b0),
        .RXCDRRESET(1'b0),
        .RXCDRRESETRSV(1'b0),
        .RXCHANBONDSEQ(NLW_i_gtxe2_channel_RXCHANBONDSEQ_UNCONNECTED),
        .RXCHANISALIGNED(NLW_i_gtxe2_channel_RXCHANISALIGNED_UNCONNECTED),
        .RXCHANREALIGN(NLW_i_gtxe2_channel_RXCHANREALIGN_UNCONNECTED),
        .RXCHARISCOMMA(NLW_i_gtxe2_channel_RXCHARISCOMMA_UNCONNECTED[7:0]),
        .RXCHARISK({NLW_i_gtxe2_channel_RXCHARISK_UNCONNECTED[7:4],rx_charisk_0}),
        .RXCHBONDEN(1'b0),
        .RXCHBONDI({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .RXCHBONDLEVEL({1'b0,1'b0,1'b0}),
        .RXCHBONDMASTER(1'b1),
        .RXCHBONDO(NLW_i_gtxe2_channel_RXCHBONDO_UNCONNECTED[4:0]),
        .RXCHBONDSLAVE(1'b0),
        .RXCLKCORCNT(NLW_i_gtxe2_channel_RXCLKCORCNT_UNCONNECTED[1:0]),
        .RXCOMINITDET(NLW_i_gtxe2_channel_RXCOMINITDET_UNCONNECTED),
        .RXCOMMADET(NLW_i_gtxe2_channel_RXCOMMADET_UNCONNECTED),
        .RXCOMMADETEN(1'b1),
        .RXCOMSASDET(NLW_i_gtxe2_channel_RXCOMSASDET_UNCONNECTED),
        .RXCOMWAKEDET(NLW_i_gtxe2_channel_RXCOMWAKEDET_UNCONNECTED),
        .RXDATA({NLW_i_gtxe2_channel_RXDATA_UNCONNECTED[63:32],rx_data_0}),
        .RXDATAVALID(NLW_i_gtxe2_channel_RXDATAVALID_UNCONNECTED),
        .RXDDIEN(1'b0),
        .RXDFEAGCHOLD(1'b0),
        .RXDFEAGCOVRDEN(1'b0),
        .RXDFECM1EN(1'b0),
        .RXDFELFHOLD(1'b0),
        .RXDFELFOVRDEN(1'b0),
        .RXDFELPMRESET(1'b0),
        .RXDFETAP2HOLD(1'b0),
        .RXDFETAP2OVRDEN(1'b0),
        .RXDFETAP3HOLD(1'b0),
        .RXDFETAP3OVRDEN(1'b0),
        .RXDFETAP4HOLD(1'b0),
        .RXDFETAP4OVRDEN(1'b0),
        .RXDFETAP5HOLD(1'b0),
        .RXDFETAP5OVRDEN(1'b0),
        .RXDFEUTHOLD(1'b0),
        .RXDFEUTOVRDEN(1'b0),
        .RXDFEVPHOLD(1'b0),
        .RXDFEVPOVRDEN(1'b0),
        .RXDFEVSEN(1'b0),
        .RXDFEXYDEN(1'b1),
        .RXDFEXYDHOLD(1'b0),
        .RXDFEXYDOVRDEN(1'b0),
        .RXDISPERR({NLW_i_gtxe2_channel_RXDISPERR_UNCONNECTED[7:4],rx_disperr_0}),
        .RXDLYBYPASS(1'b1),
        .RXDLYEN(1'b0),
        .RXDLYOVRDEN(1'b0),
        .RXDLYSRESET(1'b0),
        .RXDLYSRESETDONE(NLW_i_gtxe2_channel_RXDLYSRESETDONE_UNCONNECTED),
        .RXELECIDLE(NLW_i_gtxe2_channel_RXELECIDLE_UNCONNECTED),
        .RXELECIDLEMODE({1'b1,1'b1}),
        .RXGEARBOXSLIP(1'b0),
        .RXHEADER(NLW_i_gtxe2_channel_RXHEADER_UNCONNECTED[2:0]),
        .RXHEADERVALID(NLW_i_gtxe2_channel_RXHEADERVALID_UNCONNECTED),
        .RXLPMEN(up_rx_lpm_dfe_n_0),
        .RXLPMHFHOLD(1'b0),
        .RXLPMHFOVRDEN(1'b0),
        .RXLPMLFHOLD(1'b0),
        .RXLPMLFKLOVRDEN(1'b0),
        .RXMCOMMAALIGNEN(rx_calign_0),
        .RXMONITOROUT(NLW_i_gtxe2_channel_RXMONITOROUT_UNCONNECTED[6:0]),
        .RXMONITORSEL({1'b0,1'b0}),
        .RXNOTINTABLE({NLW_i_gtxe2_channel_RXNOTINTABLE_UNCONNECTED[7:4],rx_notintable_0}),
        .RXOOBRESET(1'b0),
        .RXOSHOLD(1'b0),
        .RXOSOVRDEN(1'b0),
        .RXOUTCLK(rx_out_clk_s),
        .RXOUTCLKFABRIC(NLW_i_gtxe2_channel_RXOUTCLKFABRIC_UNCONNECTED),
        .RXOUTCLKPCS(NLW_i_gtxe2_channel_RXOUTCLKPCS_UNCONNECTED),
        .RXOUTCLKSEL(up_rx_out_clk_sel_0),
        .RXPCOMMAALIGNEN(rx_calign_0),
        .RXPCSRESET(1'b0),
        .RXPD({1'b0,1'b0}),
        .RXPHALIGN(1'b0),
        .RXPHALIGNDONE(NLW_i_gtxe2_channel_RXPHALIGNDONE_UNCONNECTED),
        .RXPHALIGNEN(1'b0),
        .RXPHDLYPD(1'b0),
        .RXPHDLYRESET(1'b0),
        .RXPHMONITOR(NLW_i_gtxe2_channel_RXPHMONITOR_UNCONNECTED[4:0]),
        .RXPHOVRDEN(1'b0),
        .RXPHSLIPMONITOR(NLW_i_gtxe2_channel_RXPHSLIPMONITOR_UNCONNECTED[4:0]),
        .RXPMARESET(1'b0),
        .RXPOLARITY(1'b0),
        .RXPRBSCNTRESET(1'b0),
        .RXPRBSERR(NLW_i_gtxe2_channel_RXPRBSERR_UNCONNECTED),
        .RXPRBSSEL({1'b0,1'b0,1'b0}),
        .RXQPIEN(1'b0),
        .RXQPISENN(NLW_i_gtxe2_channel_RXQPISENN_UNCONNECTED),
        .RXQPISENP(NLW_i_gtxe2_channel_RXQPISENP_UNCONNECTED),
        .RXRATE(rx_rate_m2),
        .RXRATEDONE(NLW_i_gtxe2_channel_RXRATEDONE_UNCONNECTED),
        .RXRESETDONE(rx_rst_done_s),
        .RXSLIDE(1'b0),
        .RXSTARTOFSEQ(NLW_i_gtxe2_channel_RXSTARTOFSEQ_UNCONNECTED),
        .RXSTATUS(NLW_i_gtxe2_channel_RXSTATUS_UNCONNECTED[2:0]),
        .RXSYSCLKSEL(up_rx_sys_clk_sel_0),
        .RXUSERRDY(up_rx_user_ready_0),
        .RXUSRCLK(rx_clk_0),
        .RXUSRCLK2(rx_clk_0),
        .RXVALID(NLW_i_gtxe2_channel_RXVALID_UNCONNECTED),
        .SETERRSTATUS(1'b0),
        .TSTIN({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .TSTOUT(NLW_i_gtxe2_channel_TSTOUT_UNCONNECTED[9:0]),
        .TX8B10BBYPASS({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .TX8B10BEN(1'b1),
        .TXBUFDIFFCTRL({1'b1,1'b0,1'b0}),
        .TXBUFSTATUS(NLW_i_gtxe2_channel_TXBUFSTATUS_UNCONNECTED[1:0]),
        .TXCHARDISPMODE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .TXCHARDISPVAL({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .TXCHARISK({1'b0,1'b0,1'b0,1'b0,tx_charisk_0}),
        .TXCOMFINISH(NLW_i_gtxe2_channel_TXCOMFINISH_UNCONNECTED),
        .TXCOMINIT(1'b0),
        .TXCOMSAS(1'b0),
        .TXCOMWAKE(1'b0),
        .TXDATA({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,tx_data_0}),
        .TXDEEMPH(1'b0),
        .TXDETECTRX(1'b0),
        .TXDIFFCTRL(up_tx_diffctrl_0),
        .TXDIFFPD(1'b0),
        .TXDLYBYPASS(1'b1),
        .TXDLYEN(1'b0),
        .TXDLYHOLD(1'b0),
        .TXDLYOVRDEN(1'b0),
        .TXDLYSRESET(1'b0),
        .TXDLYSRESETDONE(NLW_i_gtxe2_channel_TXDLYSRESETDONE_UNCONNECTED),
        .TXDLYUPDOWN(1'b0),
        .TXELECIDLE(1'b0),
        .TXGEARBOXREADY(NLW_i_gtxe2_channel_TXGEARBOXREADY_UNCONNECTED),
        .TXHEADER({1'b0,1'b0,1'b0}),
        .TXINHIBIT(1'b0),
        .TXMAINCURSOR({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .TXMARGIN({1'b0,1'b0,1'b0}),
        .TXOUTCLK(tx_out_clk_s),
        .TXOUTCLKFABRIC(NLW_i_gtxe2_channel_TXOUTCLKFABRIC_UNCONNECTED),
        .TXOUTCLKPCS(NLW_i_gtxe2_channel_TXOUTCLKPCS_UNCONNECTED),
        .TXOUTCLKSEL(up_tx_out_clk_sel_0),
        .TXPCSRESET(1'b0),
        .TXPD({1'b0,1'b0}),
        .TXPDELECIDLEMODE(1'b0),
        .TXPHALIGN(1'b0),
        .TXPHALIGNDONE(NLW_i_gtxe2_channel_TXPHALIGNDONE_UNCONNECTED),
        .TXPHALIGNEN(1'b0),
        .TXPHDLYPD(1'b0),
        .TXPHDLYRESET(1'b0),
        .TXPHDLYTSTCLK(1'b0),
        .TXPHINIT(1'b0),
        .TXPHINITDONE(NLW_i_gtxe2_channel_TXPHINITDONE_UNCONNECTED),
        .TXPHOVRDEN(1'b0),
        .TXPISOPD(1'b0),
        .TXPMARESET(1'b0),
        .TXPOLARITY(1'b0),
        .TXPOSTCURSOR(up_tx_postcursor_0),
        .TXPOSTCURSORINV(1'b0),
        .TXPRBSFORCEERR(1'b0),
        .TXPRBSSEL({1'b0,1'b0,1'b0}),
        .TXPRECURSOR(up_tx_precursor_0),
        .TXPRECURSORINV(1'b0),
        .TXQPIBIASEN(1'b0),
        .TXQPISENN(NLW_i_gtxe2_channel_TXQPISENN_UNCONNECTED),
        .TXQPISENP(NLW_i_gtxe2_channel_TXQPISENP_UNCONNECTED),
        .TXQPISTRONGPDOWN(1'b0),
        .TXQPIWEAKPUP(1'b0),
        .TXRATE(tx_rate_m2),
        .TXRATEDONE(NLW_i_gtxe2_channel_TXRATEDONE_UNCONNECTED),
        .TXRESETDONE(tx_rst_done_s),
        .TXSEQUENCE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .TXSTARTSEQ(1'b0),
        .TXSWING(1'b0),
        .TXSYSCLKSEL(up_tx_sys_clk_sel_0),
        .TXUSERRDY(up_tx_user_ready_0),
        .TXUSRCLK(tx_clk_0),
        .TXUSRCLK2(tx_clk_0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  BUFG i_rx_bufg
       (.I(rx_out_clk_s),
        .O(rx_out_clk_0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  BUFG i_tx_bufg
       (.I(tx_out_clk_s),
        .O(tx_out_clk_0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m1_reg[0] 
       (.C(rx_clk_0),
        .CE(1'b1),
        .D(up_rx_rate_0[0]),
        .Q(rx_rate_m1[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m1_reg[1] 
       (.C(rx_clk_0),
        .CE(1'b1),
        .D(up_rx_rate_0[1]),
        .Q(rx_rate_m1[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m1_reg[2] 
       (.C(rx_clk_0),
        .CE(1'b1),
        .D(up_rx_rate_0[2]),
        .Q(rx_rate_m1[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m2_reg[0] 
       (.C(rx_clk_0),
        .CE(1'b1),
        .D(rx_rate_m1[0]),
        .Q(rx_rate_m2[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m2_reg[1] 
       (.C(rx_clk_0),
        .CE(1'b1),
        .D(rx_rate_m1[1]),
        .Q(rx_rate_m2[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m2_reg[2] 
       (.C(rx_clk_0),
        .CE(1'b1),
        .D(rx_rate_m1[2]),
        .Q(rx_rate_m2[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m1_reg[0] 
       (.C(tx_clk_0),
        .CE(1'b1),
        .D(up_tx_rate_0[0]),
        .Q(tx_rate_m1[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m1_reg[1] 
       (.C(tx_clk_0),
        .CE(1'b1),
        .D(up_tx_rate_0[1]),
        .Q(tx_rate_m1[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m1_reg[2] 
       (.C(tx_clk_0),
        .CE(1'b1),
        .D(up_tx_rate_0[2]),
        .Q(tx_rate_m1[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m2_reg[0] 
       (.C(tx_clk_0),
        .CE(1'b1),
        .D(tx_rate_m1[0]),
        .Q(tx_rate_m2[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m2_reg[1] 
       (.C(tx_clk_0),
        .CE(1'b1),
        .D(tx_rate_m1[1]),
        .Q(tx_rate_m2[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m2_reg[2] 
       (.C(tx_clk_0),
        .CE(1'b1),
        .D(tx_rate_m1[2]),
        .Q(tx_rate_m2[2]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[0]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_0[0]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_0[0]),
        .I4(up_es_addr_0[0]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_addr_int[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[1]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_0[1]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_0[1]),
        .I4(up_es_addr_0[1]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_addr_int[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[2]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_0[2]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_0[2]),
        .I4(up_es_addr_0[2]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_addr_int[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[3]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_0[3]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_0[3]),
        .I4(up_es_addr_0[3]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_addr_int[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[4]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_0[4]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_0[4]),
        .I4(up_es_addr_0[4]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_addr_int[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[5]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_0[5]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_0[5]),
        .I4(up_es_addr_0[5]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_addr_int[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[6]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_0[6]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_0[6]),
        .I4(up_es_addr_0[6]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_addr_int[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[7]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_0[7]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_0[7]),
        .I4(up_es_addr_0[7]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_addr_int[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[8]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_0[8]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_0[8]),
        .I4(up_es_addr_0[8]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_addr_int[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    \up_addr_int[8]_i_2 
       (.I0(up_rx_enb_0),
        .I1(up_tx_enb_0),
        .I2(up_es_enb_0),
        .I3(p_0_in),
        .O(up_sel_int[1]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \up_addr_int[8]_i_3 
       (.I0(up_es_enb_0),
        .I1(p_0_in),
        .I2(up_rx_enb_0),
        .O(up_sel_int[0]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \up_addr_int[8]_i_4 
       (.I0(up_es_enb_0),
        .I1(p_0_in),
        .O(\up_addr_int[8]_i_4_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_addr_int[0]_i_1_n_0 ),
        .Q(up_addr_int[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_addr_int[1]_i_1_n_0 ),
        .Q(up_addr_int[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_addr_int[2]_i_1_n_0 ),
        .Q(up_addr_int[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_addr_int[3]_i_1_n_0 ),
        .Q(up_addr_int[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_addr_int[4]_i_1_n_0 ),
        .Q(up_addr_int[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_addr_int[5]_i_1_n_0 ),
        .Q(up_addr_int[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_addr_int[6]_i_1_n_0 ),
        .Q(up_addr_int[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_addr_int[7]_i_1_n_0 ),
        .Q(up_addr_int[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_addr_int[8]_i_1_n_0 ),
        .Q(up_addr_int[8]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h0F0E)) 
    up_enb_int_i_1
       (.I0(up_tx_enb_0),
        .I1(up_rx_enb_0),
        .I2(p_0_in),
        .I3(up_es_enb_0),
        .O(up_enb_int1_out));
  FDCE #(
    .INIT(1'b0)) 
    up_enb_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(up_enb_int1_out),
        .Q(up_enb_int));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[0]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[0]),
        .O(p_0_in__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[10]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[10]),
        .O(p_0_in__0[10]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[11]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[11]),
        .O(p_0_in__0[11]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[12]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[12]),
        .O(p_0_in__0[12]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[13]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[13]),
        .O(p_0_in__0[13]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[14]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[14]),
        .O(p_0_in__0[14]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[15]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[15]),
        .O(p_0_in__0[15]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[1]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[1]),
        .O(p_0_in__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[2]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[2]),
        .O(p_0_in__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[3]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[3]),
        .O(p_0_in__0[3]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[4]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[4]),
        .O(p_0_in__0[4]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[5]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[5]),
        .O(p_0_in__0[5]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[6]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[6]),
        .O(p_0_in__0[6]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[7]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[7]),
        .O(p_0_in__0[7]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[8]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[8]),
        .O(p_0_in__0[8]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[9]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[9]),
        .O(p_0_in__0[9]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[0]),
        .Q(up_es_rdata_0[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[10] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[10]),
        .Q(up_es_rdata_0[10]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[11] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[11]),
        .Q(up_es_rdata_0[11]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[12] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[12]),
        .Q(up_es_rdata_0[12]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[13] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[13]),
        .Q(up_es_rdata_0[13]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[14] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[14]),
        .Q(up_es_rdata_0[14]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[15] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[15]),
        .Q(up_es_rdata_0[15]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[1]),
        .Q(up_es_rdata_0[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[2]),
        .Q(up_es_rdata_0[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[3]),
        .Q(up_es_rdata_0[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[4]),
        .Q(up_es_rdata_0[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[5]),
        .Q(up_es_rdata_0[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[6]),
        .Q(up_es_rdata_0[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[7]),
        .Q(up_es_rdata_0[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[8]),
        .Q(up_es_rdata_0[8]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[9] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[9]),
        .Q(up_es_rdata_0[9]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    up_es_ready_int_i_1
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_ready_s),
        .O(up_es_ready_int_i_1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    up_es_ready_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(up_es_ready_int_i_1_n_0),
        .Q(up_es_ready_0));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[0]_i_1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[0]),
        .O(\up_rx_rdata_int[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[10]_i_1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[10]),
        .O(\up_rx_rdata_int[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[11]_i_1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[11]),
        .O(\up_rx_rdata_int[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[12]_i_1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[12]),
        .O(\up_rx_rdata_int[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[13]_i_1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[13]),
        .O(\up_rx_rdata_int[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[14]_i_1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[14]),
        .O(\up_rx_rdata_int[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[15]_i_1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[15]),
        .O(\up_rx_rdata_int[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[1]_i_1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[1]),
        .O(\up_rx_rdata_int[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[2]_i_1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[2]),
        .O(\up_rx_rdata_int[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[3]_i_1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[3]),
        .O(\up_rx_rdata_int[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[4]_i_1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[4]),
        .O(\up_rx_rdata_int[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[5]_i_1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[5]),
        .O(\up_rx_rdata_int[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[6]_i_1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[6]),
        .O(\up_rx_rdata_int[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[7]_i_1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[7]),
        .O(\up_rx_rdata_int[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[8]_i_1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[8]),
        .O(\up_rx_rdata_int[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[9]_i_1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[9]),
        .O(\up_rx_rdata_int[9]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[0]_i_1_n_0 ),
        .Q(up_rx_rdata_0[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[10] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[10]_i_1_n_0 ),
        .Q(up_rx_rdata_0[10]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[11] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[11]_i_1_n_0 ),
        .Q(up_rx_rdata_0[11]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[12] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[12]_i_1_n_0 ),
        .Q(up_rx_rdata_0[12]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[13] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[13]_i_1_n_0 ),
        .Q(up_rx_rdata_0[13]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[14] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[14]_i_1_n_0 ),
        .Q(up_rx_rdata_0[14]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[15] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[15]_i_1_n_0 ),
        .Q(up_rx_rdata_0[15]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[1]_i_1_n_0 ),
        .Q(up_rx_rdata_0[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[2]_i_1_n_0 ),
        .Q(up_rx_rdata_0[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[3]_i_1_n_0 ),
        .Q(up_rx_rdata_0[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[4]_i_1_n_0 ),
        .Q(up_rx_rdata_0[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[5]_i_1_n_0 ),
        .Q(up_rx_rdata_0[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[6]_i_1_n_0 ),
        .Q(up_rx_rdata_0[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[7]_i_1_n_0 ),
        .Q(up_rx_rdata_0[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[8]_i_1_n_0 ),
        .Q(up_rx_rdata_0[8]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[9] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[9]_i_1_n_0 ),
        .Q(up_rx_rdata_0[9]));
  LUT4 #(
    .INIT(16'h0800)) 
    up_rx_ready_int_i_1
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_ready_s),
        .O(up_rx_ready_int_i_1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    up_rx_ready_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(up_rx_ready_int_i_1_n_0),
        .Q(up_rx_ready_0));
  (* ASYNC_REG *) 
  FDCE #(
    .INIT(1'b0)) 
    up_rx_rst_done_m1_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(rx_rst_done_s),
        .Q(up_rx_rst_done_m1));
  (* ASYNC_REG *) 
  FDCE #(
    .INIT(1'b0)) 
    up_rx_rst_done_m2_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(up_rx_rst_done_m1),
        .Q(up_rx_rst_done_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h0F440044)) 
    \up_sel_int[0]_i_1 
       (.I0(up_es_enb_0),
        .I1(up_rx_enb_0),
        .I2(up_ready_s),
        .I3(p_0_in),
        .I4(\up_sel_int_reg_n_0_[0] ),
        .O(\up_sel_int[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00FF040400000404)) 
    \up_sel_int[1]_i_1 
       (.I0(up_rx_enb_0),
        .I1(up_tx_enb_0),
        .I2(up_es_enb_0),
        .I3(up_ready_s),
        .I4(p_0_in),
        .I5(\up_sel_int_reg_n_0_[1] ),
        .O(\up_sel_int[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00FFFEFE)) 
    \up_sel_int[2]_i_1 
       (.I0(up_tx_enb_0),
        .I1(up_rx_enb_0),
        .I2(up_es_enb_0),
        .I3(up_ready_s),
        .I4(p_0_in),
        .O(\up_sel_int[2]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_sel_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_sel_int[0]_i_1_n_0 ),
        .Q(\up_sel_int_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \up_sel_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_sel_int[1]_i_1_n_0 ),
        .Q(\up_sel_int_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \up_sel_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_sel_int[2]_i_1_n_0 ),
        .Q(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[0]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[0]),
        .O(\up_tx_rdata_int[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[10]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[10]),
        .O(\up_tx_rdata_int[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[11]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[11]),
        .O(\up_tx_rdata_int[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[12]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[12]),
        .O(\up_tx_rdata_int[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[13]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[13]),
        .O(\up_tx_rdata_int[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[14]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[14]),
        .O(\up_tx_rdata_int[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[15]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[15]),
        .O(\up_tx_rdata_int[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[1]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[1]),
        .O(\up_tx_rdata_int[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[2]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[2]),
        .O(\up_tx_rdata_int[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[3]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[3]),
        .O(\up_tx_rdata_int[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[4]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[4]),
        .O(\up_tx_rdata_int[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[5]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[5]),
        .O(\up_tx_rdata_int[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[6]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[6]),
        .O(\up_tx_rdata_int[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[7]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[7]),
        .O(\up_tx_rdata_int[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[8]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[8]),
        .O(\up_tx_rdata_int[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[9]_i_1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[9]),
        .O(\up_tx_rdata_int[9]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[0]_i_1_n_0 ),
        .Q(up_tx_rdata_0[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[10] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[10]_i_1_n_0 ),
        .Q(up_tx_rdata_0[10]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[11] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[11]_i_1_n_0 ),
        .Q(up_tx_rdata_0[11]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[12] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[12]_i_1_n_0 ),
        .Q(up_tx_rdata_0[12]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[13] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[13]_i_1_n_0 ),
        .Q(up_tx_rdata_0[13]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[14] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[14]_i_1_n_0 ),
        .Q(up_tx_rdata_0[14]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[15] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[15]_i_1_n_0 ),
        .Q(up_tx_rdata_0[15]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[1]_i_1_n_0 ),
        .Q(up_tx_rdata_0[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[2]_i_1_n_0 ),
        .Q(up_tx_rdata_0[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[3]_i_1_n_0 ),
        .Q(up_tx_rdata_0[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[4]_i_1_n_0 ),
        .Q(up_tx_rdata_0[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[5]_i_1_n_0 ),
        .Q(up_tx_rdata_0[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[6]_i_1_n_0 ),
        .Q(up_tx_rdata_0[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[7]_i_1_n_0 ),
        .Q(up_tx_rdata_0[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[8]_i_1_n_0 ),
        .Q(up_tx_rdata_0[8]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[9] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[9]_i_1_n_0 ),
        .Q(up_tx_rdata_0[9]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    up_tx_ready_int_i_1
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_ready_s),
        .O(up_tx_ready_int_i_1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    up_tx_ready_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(up_tx_ready_int_i_1_n_0),
        .Q(up_tx_ready_0));
  (* ASYNC_REG *) 
  FDCE #(
    .INIT(1'b0)) 
    up_tx_rst_done_m1_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(tx_rst_done_s),
        .Q(up_tx_rst_done_m1));
  (* ASYNC_REG *) 
  FDCE #(
    .INIT(1'b0)) 
    up_tx_rst_done_m2_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(up_tx_rst_done_m1),
        .Q(up_tx_rst_done_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[0]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_0[0]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_0[0]),
        .I4(up_es_wdata_0[0]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_wdata_int[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[10]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_0[10]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_0[10]),
        .I4(up_es_wdata_0[10]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_wdata_int[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[11]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_0[11]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_0[11]),
        .I4(up_es_wdata_0[11]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_wdata_int[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[12]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_0[12]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_0[12]),
        .I4(up_es_wdata_0[12]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_wdata_int[12]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[13]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_0[13]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_0[13]),
        .I4(up_es_wdata_0[13]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_wdata_int[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[14]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_0[14]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_0[14]),
        .I4(up_es_wdata_0[14]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_wdata_int[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[15]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_0[15]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_0[15]),
        .I4(up_es_wdata_0[15]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_wdata_int[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[1]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_0[1]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_0[1]),
        .I4(up_es_wdata_0[1]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_wdata_int[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[2]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_0[2]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_0[2]),
        .I4(up_es_wdata_0[2]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_wdata_int[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[3]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_0[3]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_0[3]),
        .I4(up_es_wdata_0[3]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_wdata_int[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[4]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_0[4]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_0[4]),
        .I4(up_es_wdata_0[4]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_wdata_int[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[5]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_0[5]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_0[5]),
        .I4(up_es_wdata_0[5]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_wdata_int[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[6]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_0[6]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_0[6]),
        .I4(up_es_wdata_0[6]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_wdata_int[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[7]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_0[7]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_0[7]),
        .I4(up_es_wdata_0[7]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_wdata_int[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[8]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_0[8]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_0[8]),
        .I4(up_es_wdata_0[8]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_wdata_int[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[9]_i_1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_0[9]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_0[9]),
        .I4(up_es_wdata_0[9]),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(\up_wdata_int[9]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[0]_i_1_n_0 ),
        .Q(up_wdata_int[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[10] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[10]_i_1_n_0 ),
        .Q(up_wdata_int[10]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[11] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[11]_i_1_n_0 ),
        .Q(up_wdata_int[11]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[12] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[12]_i_1_n_0 ),
        .Q(up_wdata_int[12]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[13] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[13]_i_1_n_0 ),
        .Q(up_wdata_int[13]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[14] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[14]_i_1_n_0 ),
        .Q(up_wdata_int[14]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[15] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[15]_i_1_n_0 ),
        .Q(up_wdata_int[15]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[1]_i_1_n_0 ),
        .Q(up_wdata_int[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[2]_i_1_n_0 ),
        .Q(up_wdata_int[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[3]_i_1_n_0 ),
        .Q(up_wdata_int[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[4]_i_1_n_0 ),
        .Q(up_wdata_int[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[5]_i_1_n_0 ),
        .Q(up_wdata_int[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[6]_i_1_n_0 ),
        .Q(up_wdata_int[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[7]_i_1_n_0 ),
        .Q(up_wdata_int[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[8]_i_1_n_0 ),
        .Q(up_wdata_int[8]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[9] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[9]_i_1_n_0 ),
        .Q(up_wdata_int[9]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    up_wr_int_i_1__0
       (.I0(up_sel_int[1]),
        .I1(up_tx_wr_0),
        .I2(up_sel_int[0]),
        .I3(up_rx_wr_0),
        .I4(up_es_wr_0),
        .I5(\up_addr_int[8]_i_4_n_0 ),
        .O(up_wr_int2_out));
  FDCE #(
    .INIT(1'b0)) 
    up_wr_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(up_wr_int2_out),
        .Q(up_wr_int));
endmodule

(* ORIG_REF_NAME = "util_adxcvr_xch" *) 
module util_adxcvr_0_util_adxcvr_xch__xdcDup__2
   (rx_out_clk_1,
    tx_out_clk_1,
    tx_1_n,
    tx_1_p,
    rx_data_1,
    rx_charisk_1,
    rx_disperr_1,
    rx_notintable_1,
    up_es_ready_1,
    up_rx_rst_done_1,
    up_rx_ready_1,
    up_tx_rst_done_1,
    up_tx_ready_1,
    up_rx_pll_locked_1,
    up_tx_pll_locked_1,
    up_es_rdata_1,
    up_rx_rdata_1,
    up_tx_rdata_1,
    up_clk,
    up_cpll_rst_1,
    cpll_ref_clk_1,
    up_rx_rst_1,
    up_tx_rst_1,
    rx_1_n,
    rx_1_p,
    qpll2ch_clk,
    qpll2ch_ref_clk,
    up_rx_lpm_dfe_n_1,
    rx_calign_1,
    up_rx_user_ready_1,
    rx_clk_1,
    up_tx_user_ready_1,
    tx_clk_1,
    up_rx_sys_clk_sel_1,
    up_tx_sys_clk_sel_1,
    up_rx_out_clk_sel_1,
    up_tx_out_clk_sel_1,
    up_tx_diffctrl_1,
    up_tx_postcursor_1,
    up_tx_precursor_1,
    tx_data_1,
    tx_charisk_1,
    up_enb_int_reg_0,
    qpll2ch_locked,
    up_tx_enb_1,
    up_rx_enb_1,
    up_es_enb_1,
    up_rx_rate_1,
    up_tx_rate_1,
    up_tx_wdata_1,
    up_rx_wdata_1,
    up_es_wdata_1,
    up_tx_addr_1,
    up_rx_addr_1,
    up_es_addr_1,
    up_tx_wr_1,
    up_rx_wr_1,
    up_es_wr_1);
  output rx_out_clk_1;
  output tx_out_clk_1;
  output tx_1_n;
  output tx_1_p;
  output [31:0]rx_data_1;
  output [3:0]rx_charisk_1;
  output [3:0]rx_disperr_1;
  output [3:0]rx_notintable_1;
  output up_es_ready_1;
  output up_rx_rst_done_1;
  output up_rx_ready_1;
  output up_tx_rst_done_1;
  output up_tx_ready_1;
  output up_rx_pll_locked_1;
  output up_tx_pll_locked_1;
  output [15:0]up_es_rdata_1;
  output [15:0]up_rx_rdata_1;
  output [15:0]up_tx_rdata_1;
  input up_clk;
  input up_cpll_rst_1;
  input cpll_ref_clk_1;
  input up_rx_rst_1;
  input up_tx_rst_1;
  input rx_1_n;
  input rx_1_p;
  input qpll2ch_clk;
  input qpll2ch_ref_clk;
  input up_rx_lpm_dfe_n_1;
  input rx_calign_1;
  input up_rx_user_ready_1;
  input rx_clk_1;
  input up_tx_user_ready_1;
  input tx_clk_1;
  input [1:0]up_rx_sys_clk_sel_1;
  input [1:0]up_tx_sys_clk_sel_1;
  input [2:0]up_rx_out_clk_sel_1;
  input [2:0]up_tx_out_clk_sel_1;
  input [3:0]up_tx_diffctrl_1;
  input [4:0]up_tx_postcursor_1;
  input [4:0]up_tx_precursor_1;
  input [31:0]tx_data_1;
  input [3:0]tx_charisk_1;
  input up_enb_int_reg_0;
  input qpll2ch_locked;
  input up_tx_enb_1;
  input up_rx_enb_1;
  input up_es_enb_1;
  input [2:0]up_rx_rate_1;
  input [2:0]up_tx_rate_1;
  input [15:0]up_tx_wdata_1;
  input [15:0]up_rx_wdata_1;
  input [15:0]up_es_wdata_1;
  input [8:0]up_tx_addr_1;
  input [8:0]up_rx_addr_1;
  input [8:0]up_es_addr_1;
  input up_tx_wr_1;
  input up_rx_wr_1;
  input up_es_wr_1;

  wire cpll_locked_s;
  wire cpll_ref_clk_1;
  wire p_0_in;
  wire [15:0]p_0_in__0;
  wire qpll2ch_clk;
  wire qpll2ch_locked;
  wire qpll2ch_ref_clk;
  wire rx_1_n;
  wire rx_1_p;
  wire rx_calign_1;
  wire [3:0]rx_charisk_1;
  wire rx_clk_1;
  wire [31:0]rx_data_1;
  wire [3:0]rx_disperr_1;
  wire [3:0]rx_notintable_1;
  wire rx_out_clk_1;
  wire rx_out_clk_s;
  wire [2:0]rx_rate_m1;
  wire [2:0]rx_rate_m2;
  wire rx_rst_done_s;
  wire tx_1_n;
  wire tx_1_p;
  wire [3:0]tx_charisk_1;
  wire tx_clk_1;
  wire [31:0]tx_data_1;
  wire tx_out_clk_1;
  wire tx_out_clk_s;
  wire [2:0]tx_rate_m1;
  wire [2:0]tx_rate_m2;
  wire tx_rst_done_s;
  wire [8:0]up_addr_int;
  wire \up_addr_int[0]_i_1__0_n_0 ;
  wire \up_addr_int[1]_i_1__0_n_0 ;
  wire \up_addr_int[2]_i_1__0_n_0 ;
  wire \up_addr_int[3]_i_1__0_n_0 ;
  wire \up_addr_int[4]_i_1__0_n_0 ;
  wire \up_addr_int[5]_i_1__0_n_0 ;
  wire \up_addr_int[6]_i_1__0_n_0 ;
  wire \up_addr_int[7]_i_1__0_n_0 ;
  wire \up_addr_int[8]_i_1__0_n_0 ;
  wire \up_addr_int[8]_i_4__0_n_0 ;
  wire up_clk;
  wire up_cpll_rst_1;
  wire up_enb_int;
  wire up_enb_int1_out;
  wire up_enb_int_reg_0;
  wire [8:0]up_es_addr_1;
  wire up_es_enb_1;
  wire [15:0]up_es_rdata_1;
  wire up_es_ready_1;
  wire up_es_ready_int_i_1__0_n_0;
  wire [15:0]up_es_wdata_1;
  wire up_es_wr_1;
  wire [15:0]up_rdata_s;
  wire up_ready_s;
  wire [8:0]up_rx_addr_1;
  wire up_rx_enb_1;
  wire up_rx_lpm_dfe_n_1;
  wire [2:0]up_rx_out_clk_sel_1;
  wire up_rx_pll_locked_1;
  wire [2:0]up_rx_rate_1;
  wire [15:0]up_rx_rdata_1;
  wire \up_rx_rdata_int[0]_i_1__0_n_0 ;
  wire \up_rx_rdata_int[10]_i_1__0_n_0 ;
  wire \up_rx_rdata_int[11]_i_1__0_n_0 ;
  wire \up_rx_rdata_int[12]_i_1__0_n_0 ;
  wire \up_rx_rdata_int[13]_i_1__0_n_0 ;
  wire \up_rx_rdata_int[14]_i_1__0_n_0 ;
  wire \up_rx_rdata_int[15]_i_1__0_n_0 ;
  wire \up_rx_rdata_int[1]_i_1__0_n_0 ;
  wire \up_rx_rdata_int[2]_i_1__0_n_0 ;
  wire \up_rx_rdata_int[3]_i_1__0_n_0 ;
  wire \up_rx_rdata_int[4]_i_1__0_n_0 ;
  wire \up_rx_rdata_int[5]_i_1__0_n_0 ;
  wire \up_rx_rdata_int[6]_i_1__0_n_0 ;
  wire \up_rx_rdata_int[7]_i_1__0_n_0 ;
  wire \up_rx_rdata_int[8]_i_1__0_n_0 ;
  wire \up_rx_rdata_int[9]_i_1__0_n_0 ;
  wire up_rx_ready_1;
  wire up_rx_ready_int_i_1__0_n_0;
  wire up_rx_rst_1;
  wire up_rx_rst_done_1;
  wire up_rx_rst_done_m1;
  wire [1:0]up_rx_sys_clk_sel_1;
  wire up_rx_user_ready_1;
  wire [15:0]up_rx_wdata_1;
  wire up_rx_wr_1;
  wire [1:0]up_sel_int;
  wire \up_sel_int[0]_i_1__0_n_0 ;
  wire \up_sel_int[1]_i_1__0_n_0 ;
  wire \up_sel_int[2]_i_1__0_n_0 ;
  wire \up_sel_int_reg_n_0_[0] ;
  wire \up_sel_int_reg_n_0_[1] ;
  wire [8:0]up_tx_addr_1;
  wire [3:0]up_tx_diffctrl_1;
  wire up_tx_enb_1;
  wire [2:0]up_tx_out_clk_sel_1;
  wire up_tx_pll_locked_1;
  wire [4:0]up_tx_postcursor_1;
  wire [4:0]up_tx_precursor_1;
  wire [2:0]up_tx_rate_1;
  wire [15:0]up_tx_rdata_1;
  wire \up_tx_rdata_int[0]_i_1__0_n_0 ;
  wire \up_tx_rdata_int[10]_i_1__0_n_0 ;
  wire \up_tx_rdata_int[11]_i_1__0_n_0 ;
  wire \up_tx_rdata_int[12]_i_1__0_n_0 ;
  wire \up_tx_rdata_int[13]_i_1__0_n_0 ;
  wire \up_tx_rdata_int[14]_i_1__0_n_0 ;
  wire \up_tx_rdata_int[15]_i_1__0_n_0 ;
  wire \up_tx_rdata_int[1]_i_1__0_n_0 ;
  wire \up_tx_rdata_int[2]_i_1__0_n_0 ;
  wire \up_tx_rdata_int[3]_i_1__0_n_0 ;
  wire \up_tx_rdata_int[4]_i_1__0_n_0 ;
  wire \up_tx_rdata_int[5]_i_1__0_n_0 ;
  wire \up_tx_rdata_int[6]_i_1__0_n_0 ;
  wire \up_tx_rdata_int[7]_i_1__0_n_0 ;
  wire \up_tx_rdata_int[8]_i_1__0_n_0 ;
  wire \up_tx_rdata_int[9]_i_1__0_n_0 ;
  wire up_tx_ready_1;
  wire up_tx_ready_int_i_1__0_n_0;
  wire up_tx_rst_1;
  wire up_tx_rst_done_1;
  wire up_tx_rst_done_m1;
  wire [1:0]up_tx_sys_clk_sel_1;
  wire up_tx_user_ready_1;
  wire [15:0]up_tx_wdata_1;
  wire up_tx_wr_1;
  wire [15:0]up_wdata_int;
  wire \up_wdata_int[0]_i_1__0_n_0 ;
  wire \up_wdata_int[10]_i_1__0_n_0 ;
  wire \up_wdata_int[11]_i_1__0_n_0 ;
  wire \up_wdata_int[12]_i_1__0_n_0 ;
  wire \up_wdata_int[13]_i_1__0_n_0 ;
  wire \up_wdata_int[14]_i_1__0_n_0 ;
  wire \up_wdata_int[15]_i_1__0_n_0 ;
  wire \up_wdata_int[1]_i_1__0_n_0 ;
  wire \up_wdata_int[2]_i_1__0_n_0 ;
  wire \up_wdata_int[3]_i_1__0_n_0 ;
  wire \up_wdata_int[4]_i_1__0_n_0 ;
  wire \up_wdata_int[5]_i_1__0_n_0 ;
  wire \up_wdata_int[6]_i_1__0_n_0 ;
  wire \up_wdata_int[7]_i_1__0_n_0 ;
  wire \up_wdata_int[8]_i_1__0_n_0 ;
  wire \up_wdata_int[9]_i_1__0_n_0 ;
  wire up_wr_int;
  wire up_wr_int2_out;
  wire NLW_i_gtxe2_channel_CPLLFBCLKLOST_UNCONNECTED;
  wire NLW_i_gtxe2_channel_CPLLREFCLKLOST_UNCONNECTED;
  wire NLW_i_gtxe2_channel_EYESCANDATAERROR_UNCONNECTED;
  wire NLW_i_gtxe2_channel_GTREFCLKMONITOR_UNCONNECTED;
  wire NLW_i_gtxe2_channel_PHYSTATUS_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXBYTEISALIGNED_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXBYTEREALIGN_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCDRLOCK_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCHANBONDSEQ_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCHANISALIGNED_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCHANREALIGN_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCOMINITDET_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCOMMADET_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCOMSASDET_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCOMWAKEDET_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXDATAVALID_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXDLYSRESETDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXELECIDLE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXHEADERVALID_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXOUTCLKFABRIC_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXOUTCLKPCS_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXPHALIGNDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXPRBSERR_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXQPISENN_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXQPISENP_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXRATEDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXSTARTOFSEQ_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXVALID_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXCOMFINISH_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXDLYSRESETDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXGEARBOXREADY_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXOUTCLKFABRIC_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXOUTCLKPCS_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXPHALIGNDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXPHINITDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXQPISENN_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXQPISENP_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXRATEDONE_UNCONNECTED;
  wire [7:0]NLW_i_gtxe2_channel_DMONITOROUT_UNCONNECTED;
  wire [15:0]NLW_i_gtxe2_channel_PCSRSVDOUT_UNCONNECTED;
  wire [2:0]NLW_i_gtxe2_channel_RXBUFSTATUS_UNCONNECTED;
  wire [7:0]NLW_i_gtxe2_channel_RXCHARISCOMMA_UNCONNECTED;
  wire [7:4]NLW_i_gtxe2_channel_RXCHARISK_UNCONNECTED;
  wire [4:0]NLW_i_gtxe2_channel_RXCHBONDO_UNCONNECTED;
  wire [1:0]NLW_i_gtxe2_channel_RXCLKCORCNT_UNCONNECTED;
  wire [63:32]NLW_i_gtxe2_channel_RXDATA_UNCONNECTED;
  wire [7:4]NLW_i_gtxe2_channel_RXDISPERR_UNCONNECTED;
  wire [2:0]NLW_i_gtxe2_channel_RXHEADER_UNCONNECTED;
  wire [6:0]NLW_i_gtxe2_channel_RXMONITOROUT_UNCONNECTED;
  wire [7:4]NLW_i_gtxe2_channel_RXNOTINTABLE_UNCONNECTED;
  wire [4:0]NLW_i_gtxe2_channel_RXPHMONITOR_UNCONNECTED;
  wire [4:0]NLW_i_gtxe2_channel_RXPHSLIPMONITOR_UNCONNECTED;
  wire [2:0]NLW_i_gtxe2_channel_RXSTATUS_UNCONNECTED;
  wire [9:0]NLW_i_gtxe2_channel_TSTOUT_UNCONNECTED;
  wire [1:0]NLW_i_gtxe2_channel_TXBUFSTATUS_UNCONNECTED;

  LUT4 #(
    .INIT(16'h8F80)) 
    \/i_ 
       (.I0(up_rx_sys_clk_sel_1[0]),
        .I1(qpll2ch_locked),
        .I2(up_rx_sys_clk_sel_1[1]),
        .I3(cpll_locked_s),
        .O(up_rx_pll_locked_1));
  LUT4 #(
    .INIT(16'h8F80)) 
    \/i___0 
       (.I0(up_tx_sys_clk_sel_1[0]),
        .I1(qpll2ch_locked),
        .I2(up_tx_sys_clk_sel_1[1]),
        .I3(cpll_locked_s),
        .O(up_tx_pll_locked_1));
  (* BOX_TYPE = "PRIMITIVE" *) 
  GTXE2_CHANNEL #(
    .ALIGN_COMMA_DOUBLE("FALSE"),
    .ALIGN_COMMA_ENABLE(10'b1111111111),
    .ALIGN_COMMA_WORD(4),
    .ALIGN_MCOMMA_DET("TRUE"),
    .ALIGN_MCOMMA_VALUE(10'b1010000011),
    .ALIGN_PCOMMA_DET("TRUE"),
    .ALIGN_PCOMMA_VALUE(10'b0101111100),
    .CBCC_DATA_SOURCE_SEL("DECODED"),
    .CHAN_BOND_KEEP_ALIGN("FALSE"),
    .CHAN_BOND_MAX_SKEW(1),
    .CHAN_BOND_SEQ_1_1(10'b0000000000),
    .CHAN_BOND_SEQ_1_2(10'b0000000000),
    .CHAN_BOND_SEQ_1_3(10'b0000000000),
    .CHAN_BOND_SEQ_1_4(10'b0000000000),
    .CHAN_BOND_SEQ_1_ENABLE(4'b1111),
    .CHAN_BOND_SEQ_2_1(10'b0000000000),
    .CHAN_BOND_SEQ_2_2(10'b0000000000),
    .CHAN_BOND_SEQ_2_3(10'b0000000000),
    .CHAN_BOND_SEQ_2_4(10'b0000000000),
    .CHAN_BOND_SEQ_2_ENABLE(4'b1111),
    .CHAN_BOND_SEQ_2_USE("FALSE"),
    .CHAN_BOND_SEQ_LEN(1),
    .CLK_CORRECT_USE("FALSE"),
    .CLK_COR_KEEP_IDLE("FALSE"),
    .CLK_COR_MAX_LAT(12),
    .CLK_COR_MIN_LAT(8),
    .CLK_COR_PRECEDENCE("TRUE"),
    .CLK_COR_REPEAT_WAIT(0),
    .CLK_COR_SEQ_1_1(10'b0100000000),
    .CLK_COR_SEQ_1_2(10'b0000000000),
    .CLK_COR_SEQ_1_3(10'b0000000000),
    .CLK_COR_SEQ_1_4(10'b0000000000),
    .CLK_COR_SEQ_1_ENABLE(4'b1111),
    .CLK_COR_SEQ_2_1(10'b0100000000),
    .CLK_COR_SEQ_2_2(10'b0000000000),
    .CLK_COR_SEQ_2_3(10'b0000000000),
    .CLK_COR_SEQ_2_4(10'b0000000000),
    .CLK_COR_SEQ_2_ENABLE(4'b1111),
    .CLK_COR_SEQ_2_USE("FALSE"),
    .CLK_COR_SEQ_LEN(1),
    .CPLL_CFG(24'hBC07DC),
    .CPLL_FBDIV(2),
    .CPLL_FBDIV_45(5),
    .CPLL_INIT_CFG(24'h00001E),
    .CPLL_LOCK_CFG(16'h01E8),
    .CPLL_REFCLK_DIV(1),
    .DEC_MCOMMA_DETECT("TRUE"),
    .DEC_PCOMMA_DETECT("TRUE"),
    .DEC_VALID_COMMA_ONLY("FALSE"),
    .DMONITOR_CFG(24'h000A00),
    .ES_CONTROL(6'b000000),
    .ES_ERRDET_EN("TRUE"),
    .ES_EYE_SCAN_EN("TRUE"),
    .ES_HORZ_OFFSET(12'h000),
    .ES_PMA_CFG(10'b0000000000),
    .ES_PRESCALE(5'b00000),
    .ES_QUALIFIER(80'h00000000000000000000),
    .ES_QUAL_MASK(80'hFFFFFFFFFFFFFFFFFFFF),
    .ES_SDATA_MASK(80'hFFFFFFFFFF0000000000),
    .ES_VERT_OFFSET(9'b000000000),
    .FTS_DESKEW_SEQ_ENABLE(4'b1111),
    .FTS_LANE_DESKEW_CFG(4'b1111),
    .FTS_LANE_DESKEW_EN("FALSE"),
    .GEARBOX_MODE(3'b000),
    .IS_CPLLLOCKDETCLK_INVERTED(1'b0),
    .IS_DRPCLK_INVERTED(1'b0),
    .IS_GTGREFCLK_INVERTED(1'b0),
    .IS_RXUSRCLK2_INVERTED(1'b0),
    .IS_RXUSRCLK_INVERTED(1'b0),
    .IS_TXPHDLYTSTCLK_INVERTED(1'b0),
    .IS_TXUSRCLK2_INVERTED(1'b0),
    .IS_TXUSRCLK_INVERTED(1'b0),
    .OUTREFCLK_SEL_INV(2'b11),
    .PCS_PCIE_EN("FALSE"),
    .PCS_RSVD_ATTR(48'h000000000000),
    .PD_TRANS_TIME_FROM_P2(12'h03C),
    .PD_TRANS_TIME_NONE_P2(8'h3C),
    .PD_TRANS_TIME_TO_P2(8'h64),
    .PMA_RSV(32'h001E7080),
    .PMA_RSV2(16'h2070),
    .PMA_RSV3(2'b00),
    .PMA_RSV4(32'h00000000),
    .RXBUFRESET_TIME(5'b00001),
    .RXBUF_ADDR_MODE("FAST"),
    .RXBUF_EIDLE_HI_CNT(4'b1000),
    .RXBUF_EIDLE_LO_CNT(4'b0000),
    .RXBUF_EN("TRUE"),
    .RXBUF_RESET_ON_CB_CHANGE("TRUE"),
    .RXBUF_RESET_ON_COMMAALIGN("FALSE"),
    .RXBUF_RESET_ON_EIDLE("FALSE"),
    .RXBUF_RESET_ON_RATE_CHANGE("TRUE"),
    .RXBUF_THRESH_OVFLW(57),
    .RXBUF_THRESH_OVRD("TRUE"),
    .RXBUF_THRESH_UNDFLW(3),
    .RXCDRFREQRESET_TIME(5'b00001),
    .RXCDRPHRESET_TIME(5'b00001),
    .RXCDR_CFG(72'h0B000023FF10400020),
    .RXCDR_FR_RESET_ON_EIDLE(1'b0),
    .RXCDR_HOLD_DURING_EIDLE(1'b0),
    .RXCDR_LOCK_CFG(6'b010101),
    .RXCDR_PH_RESET_ON_EIDLE(1'b0),
    .RXDFELPMRESET_TIME(7'b0001111),
    .RXDLY_CFG(16'h001F),
    .RXDLY_LCFG(9'h030),
    .RXDLY_TAP_CFG(16'h0000),
    .RXGEARBOX_EN("FALSE"),
    .RXISCANRESET_TIME(5'b00001),
    .RXLPM_HF_CFG(14'b00000011110000),
    .RXLPM_LF_CFG(14'b00000011110000),
    .RXOOB_CFG(7'b0000110),
    .RXOUT_DIV(1),
    .RXPCSRESET_TIME(5'b00001),
    .RXPHDLY_CFG(24'h084020),
    .RXPH_CFG(24'h000000),
    .RXPH_MONITOR_SEL(5'b00000),
    .RXPMARESET_TIME(5'b00011),
    .RXPRBS_ERR_LOOPBACK(1'b0),
    .RXSLIDE_AUTO_WAIT(7),
    .RXSLIDE_MODE("OFF"),
    .RX_BIAS_CFG(12'b000000000100),
    .RX_BUFFER_CFG(6'b000000),
    .RX_CLK25_DIV(20),
    .RX_CLKMUX_PD(1'b1),
    .RX_CM_SEL(2'b11),
    .RX_CM_TRIM(3'b010),
    .RX_DATA_WIDTH(40),
    .RX_DDI_SEL(6'b000000),
    .RX_DEBUG_CFG(12'b000000000000),
    .RX_DEFER_RESET_BUF_EN("TRUE"),
    .RX_DFE_GAIN_CFG(23'h020FEA),
    .RX_DFE_H2_CFG(12'b000000000000),
    .RX_DFE_H3_CFG(12'b000001000000),
    .RX_DFE_H4_CFG(11'b00011110000),
    .RX_DFE_H5_CFG(11'b00011100000),
    .RX_DFE_KL_CFG(13'b0000011111110),
    .RX_DFE_KL_CFG2(32'h301148AC),
    .RX_DFE_LPM_CFG(16'h0104),
    .RX_DFE_LPM_HOLD_DURING_EIDLE(1'b0),
    .RX_DFE_UT_CFG(17'b10001111000000000),
    .RX_DFE_VP_CFG(17'b00011111100000011),
    .RX_DFE_XYD_CFG(13'b0000000000000),
    .RX_DISPERR_SEQ_MATCH("TRUE"),
    .RX_INT_DATAWIDTH(1),
    .RX_OS_CFG(13'b0000010000000),
    .RX_SIG_VALID_DLY(10),
    .RX_XCLK_SEL("RXREC"),
    .SAS_MAX_COM(64),
    .SAS_MIN_COM(36),
    .SATA_BURST_SEQ_LEN(4'b0101),
    .SATA_BURST_VAL(3'b111),
    .SATA_CPLL_CFG("VCO_3000MHZ"),
    .SATA_EIDLE_VAL(3'b111),
    .SATA_MAX_BURST(8),
    .SATA_MAX_INIT(21),
    .SATA_MAX_WAKE(7),
    .SATA_MIN_BURST(4),
    .SATA_MIN_INIT(12),
    .SATA_MIN_WAKE(4),
    .SHOW_REALIGN_COMMA("TRUE"),
    .SIM_CPLLREFCLK_SEL(3'b001),
    .SIM_RECEIVER_DETECT_PASS("TRUE"),
    .SIM_RESET_SPEEDUP("TRUE"),
    .SIM_TX_EIDLE_DRIVE_LEVEL("X"),
    .SIM_VERSION("4.0"),
    .TERM_RCAL_CFG(5'b10000),
    .TERM_RCAL_OVRD(1'b0),
    .TRANS_TIME_RATE(8'h0E),
    .TST_RSV(32'h00000000),
    .TXBUF_EN("TRUE"),
    .TXBUF_RESET_ON_RATE_CHANGE("TRUE"),
    .TXDLY_CFG(16'h001F),
    .TXDLY_LCFG(9'h030),
    .TXDLY_TAP_CFG(16'h0000),
    .TXGEARBOX_EN("FALSE"),
    .TXOUT_DIV(1),
    .TXPCSRESET_TIME(5'b00001),
    .TXPHDLY_CFG(24'h084020),
    .TXPH_CFG(16'h0780),
    .TXPH_MONITOR_SEL(5'b00000),
    .TXPMARESET_TIME(5'b00001),
    .TX_CLK25_DIV(20),
    .TX_CLKMUX_PD(1'b1),
    .TX_DATA_WIDTH(40),
    .TX_DEEMPH0(5'b00000),
    .TX_DEEMPH1(5'b00000),
    .TX_DRIVE_MODE("DIRECT"),
    .TX_EIDLE_ASSERT_DELAY(3'b110),
    .TX_EIDLE_DEASSERT_DELAY(3'b100),
    .TX_INT_DATAWIDTH(1),
    .TX_LOOPBACK_DRIVE_HIZ("FALSE"),
    .TX_MAINCURSOR_SEL(1'b0),
    .TX_MARGIN_FULL_0(7'b1001110),
    .TX_MARGIN_FULL_1(7'b1001001),
    .TX_MARGIN_FULL_2(7'b1000101),
    .TX_MARGIN_FULL_3(7'b1000010),
    .TX_MARGIN_FULL_4(7'b1000000),
    .TX_MARGIN_LOW_0(7'b1000110),
    .TX_MARGIN_LOW_1(7'b1000100),
    .TX_MARGIN_LOW_2(7'b1000010),
    .TX_MARGIN_LOW_3(7'b1000000),
    .TX_MARGIN_LOW_4(7'b1000000),
    .TX_PREDRIVER_MODE(1'b0),
    .TX_QPI_STATUS_EN(1'b0),
    .TX_RXDETECT_CFG(14'h1832),
    .TX_RXDETECT_REF(3'b100),
    .TX_XCLK_SEL("TXOUT"),
    .UCODEER_CLR(1'b0)) 
    i_gtxe2_channel
       (.CFGRESET(1'b0),
        .CLKRSVD({1'b0,1'b0,1'b0,1'b0}),
        .CPLLFBCLKLOST(NLW_i_gtxe2_channel_CPLLFBCLKLOST_UNCONNECTED),
        .CPLLLOCK(cpll_locked_s),
        .CPLLLOCKDETCLK(up_clk),
        .CPLLLOCKEN(1'b1),
        .CPLLPD(1'b0),
        .CPLLREFCLKLOST(NLW_i_gtxe2_channel_CPLLREFCLKLOST_UNCONNECTED),
        .CPLLREFCLKSEL({1'b0,1'b0,1'b1}),
        .CPLLRESET(up_cpll_rst_1),
        .DMONITOROUT(NLW_i_gtxe2_channel_DMONITOROUT_UNCONNECTED[7:0]),
        .DRPADDR(up_addr_int),
        .DRPCLK(up_clk),
        .DRPDI(up_wdata_int),
        .DRPDO(up_rdata_s),
        .DRPEN(up_enb_int),
        .DRPRDY(up_ready_s),
        .DRPWE(up_wr_int),
        .EYESCANDATAERROR(NLW_i_gtxe2_channel_EYESCANDATAERROR_UNCONNECTED),
        .EYESCANMODE(1'b0),
        .EYESCANRESET(1'b0),
        .EYESCANTRIGGER(1'b0),
        .GTGREFCLK(1'b0),
        .GTNORTHREFCLK0(1'b0),
        .GTNORTHREFCLK1(1'b0),
        .GTREFCLK0(cpll_ref_clk_1),
        .GTREFCLK1(1'b0),
        .GTREFCLKMONITOR(NLW_i_gtxe2_channel_GTREFCLKMONITOR_UNCONNECTED),
        .GTRESETSEL(1'b0),
        .GTRSVD({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .GTRXRESET(up_rx_rst_1),
        .GTSOUTHREFCLK0(1'b0),
        .GTSOUTHREFCLK1(1'b0),
        .GTTXRESET(up_tx_rst_1),
        .GTXRXN(rx_1_n),
        .GTXRXP(rx_1_p),
        .GTXTXN(tx_1_n),
        .GTXTXP(tx_1_p),
        .LOOPBACK({1'b0,1'b0,1'b0}),
        .PCSRSVDIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCSRSVDIN2({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCSRSVDOUT(NLW_i_gtxe2_channel_PCSRSVDOUT_UNCONNECTED[15:0]),
        .PHYSTATUS(NLW_i_gtxe2_channel_PHYSTATUS_UNCONNECTED),
        .PMARSVDIN({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PMARSVDIN2({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .QPLLCLK(qpll2ch_clk),
        .QPLLREFCLK(qpll2ch_ref_clk),
        .RESETOVRD(1'b0),
        .RX8B10BEN(1'b1),
        .RXBUFRESET(1'b0),
        .RXBUFSTATUS(NLW_i_gtxe2_channel_RXBUFSTATUS_UNCONNECTED[2:0]),
        .RXBYTEISALIGNED(NLW_i_gtxe2_channel_RXBYTEISALIGNED_UNCONNECTED),
        .RXBYTEREALIGN(NLW_i_gtxe2_channel_RXBYTEREALIGN_UNCONNECTED),
        .RXCDRFREQRESET(1'b0),
        .RXCDRHOLD(1'b0),
        .RXCDRLOCK(NLW_i_gtxe2_channel_RXCDRLOCK_UNCONNECTED),
        .RXCDROVRDEN(1'b0),
        .RXCDRRESET(1'b0),
        .RXCDRRESETRSV(1'b0),
        .RXCHANBONDSEQ(NLW_i_gtxe2_channel_RXCHANBONDSEQ_UNCONNECTED),
        .RXCHANISALIGNED(NLW_i_gtxe2_channel_RXCHANISALIGNED_UNCONNECTED),
        .RXCHANREALIGN(NLW_i_gtxe2_channel_RXCHANREALIGN_UNCONNECTED),
        .RXCHARISCOMMA(NLW_i_gtxe2_channel_RXCHARISCOMMA_UNCONNECTED[7:0]),
        .RXCHARISK({NLW_i_gtxe2_channel_RXCHARISK_UNCONNECTED[7:4],rx_charisk_1}),
        .RXCHBONDEN(1'b0),
        .RXCHBONDI({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .RXCHBONDLEVEL({1'b0,1'b0,1'b0}),
        .RXCHBONDMASTER(1'b1),
        .RXCHBONDO(NLW_i_gtxe2_channel_RXCHBONDO_UNCONNECTED[4:0]),
        .RXCHBONDSLAVE(1'b0),
        .RXCLKCORCNT(NLW_i_gtxe2_channel_RXCLKCORCNT_UNCONNECTED[1:0]),
        .RXCOMINITDET(NLW_i_gtxe2_channel_RXCOMINITDET_UNCONNECTED),
        .RXCOMMADET(NLW_i_gtxe2_channel_RXCOMMADET_UNCONNECTED),
        .RXCOMMADETEN(1'b1),
        .RXCOMSASDET(NLW_i_gtxe2_channel_RXCOMSASDET_UNCONNECTED),
        .RXCOMWAKEDET(NLW_i_gtxe2_channel_RXCOMWAKEDET_UNCONNECTED),
        .RXDATA({NLW_i_gtxe2_channel_RXDATA_UNCONNECTED[63:32],rx_data_1}),
        .RXDATAVALID(NLW_i_gtxe2_channel_RXDATAVALID_UNCONNECTED),
        .RXDDIEN(1'b0),
        .RXDFEAGCHOLD(1'b0),
        .RXDFEAGCOVRDEN(1'b0),
        .RXDFECM1EN(1'b0),
        .RXDFELFHOLD(1'b0),
        .RXDFELFOVRDEN(1'b0),
        .RXDFELPMRESET(1'b0),
        .RXDFETAP2HOLD(1'b0),
        .RXDFETAP2OVRDEN(1'b0),
        .RXDFETAP3HOLD(1'b0),
        .RXDFETAP3OVRDEN(1'b0),
        .RXDFETAP4HOLD(1'b0),
        .RXDFETAP4OVRDEN(1'b0),
        .RXDFETAP5HOLD(1'b0),
        .RXDFETAP5OVRDEN(1'b0),
        .RXDFEUTHOLD(1'b0),
        .RXDFEUTOVRDEN(1'b0),
        .RXDFEVPHOLD(1'b0),
        .RXDFEVPOVRDEN(1'b0),
        .RXDFEVSEN(1'b0),
        .RXDFEXYDEN(1'b1),
        .RXDFEXYDHOLD(1'b0),
        .RXDFEXYDOVRDEN(1'b0),
        .RXDISPERR({NLW_i_gtxe2_channel_RXDISPERR_UNCONNECTED[7:4],rx_disperr_1}),
        .RXDLYBYPASS(1'b1),
        .RXDLYEN(1'b0),
        .RXDLYOVRDEN(1'b0),
        .RXDLYSRESET(1'b0),
        .RXDLYSRESETDONE(NLW_i_gtxe2_channel_RXDLYSRESETDONE_UNCONNECTED),
        .RXELECIDLE(NLW_i_gtxe2_channel_RXELECIDLE_UNCONNECTED),
        .RXELECIDLEMODE({1'b1,1'b1}),
        .RXGEARBOXSLIP(1'b0),
        .RXHEADER(NLW_i_gtxe2_channel_RXHEADER_UNCONNECTED[2:0]),
        .RXHEADERVALID(NLW_i_gtxe2_channel_RXHEADERVALID_UNCONNECTED),
        .RXLPMEN(up_rx_lpm_dfe_n_1),
        .RXLPMHFHOLD(1'b0),
        .RXLPMHFOVRDEN(1'b0),
        .RXLPMLFHOLD(1'b0),
        .RXLPMLFKLOVRDEN(1'b0),
        .RXMCOMMAALIGNEN(rx_calign_1),
        .RXMONITOROUT(NLW_i_gtxe2_channel_RXMONITOROUT_UNCONNECTED[6:0]),
        .RXMONITORSEL({1'b0,1'b0}),
        .RXNOTINTABLE({NLW_i_gtxe2_channel_RXNOTINTABLE_UNCONNECTED[7:4],rx_notintable_1}),
        .RXOOBRESET(1'b0),
        .RXOSHOLD(1'b0),
        .RXOSOVRDEN(1'b0),
        .RXOUTCLK(rx_out_clk_s),
        .RXOUTCLKFABRIC(NLW_i_gtxe2_channel_RXOUTCLKFABRIC_UNCONNECTED),
        .RXOUTCLKPCS(NLW_i_gtxe2_channel_RXOUTCLKPCS_UNCONNECTED),
        .RXOUTCLKSEL(up_rx_out_clk_sel_1),
        .RXPCOMMAALIGNEN(rx_calign_1),
        .RXPCSRESET(1'b0),
        .RXPD({1'b0,1'b0}),
        .RXPHALIGN(1'b0),
        .RXPHALIGNDONE(NLW_i_gtxe2_channel_RXPHALIGNDONE_UNCONNECTED),
        .RXPHALIGNEN(1'b0),
        .RXPHDLYPD(1'b0),
        .RXPHDLYRESET(1'b0),
        .RXPHMONITOR(NLW_i_gtxe2_channel_RXPHMONITOR_UNCONNECTED[4:0]),
        .RXPHOVRDEN(1'b0),
        .RXPHSLIPMONITOR(NLW_i_gtxe2_channel_RXPHSLIPMONITOR_UNCONNECTED[4:0]),
        .RXPMARESET(1'b0),
        .RXPOLARITY(1'b0),
        .RXPRBSCNTRESET(1'b0),
        .RXPRBSERR(NLW_i_gtxe2_channel_RXPRBSERR_UNCONNECTED),
        .RXPRBSSEL({1'b0,1'b0,1'b0}),
        .RXQPIEN(1'b0),
        .RXQPISENN(NLW_i_gtxe2_channel_RXQPISENN_UNCONNECTED),
        .RXQPISENP(NLW_i_gtxe2_channel_RXQPISENP_UNCONNECTED),
        .RXRATE(rx_rate_m2),
        .RXRATEDONE(NLW_i_gtxe2_channel_RXRATEDONE_UNCONNECTED),
        .RXRESETDONE(rx_rst_done_s),
        .RXSLIDE(1'b0),
        .RXSTARTOFSEQ(NLW_i_gtxe2_channel_RXSTARTOFSEQ_UNCONNECTED),
        .RXSTATUS(NLW_i_gtxe2_channel_RXSTATUS_UNCONNECTED[2:0]),
        .RXSYSCLKSEL(up_rx_sys_clk_sel_1),
        .RXUSERRDY(up_rx_user_ready_1),
        .RXUSRCLK(rx_clk_1),
        .RXUSRCLK2(rx_clk_1),
        .RXVALID(NLW_i_gtxe2_channel_RXVALID_UNCONNECTED),
        .SETERRSTATUS(1'b0),
        .TSTIN({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .TSTOUT(NLW_i_gtxe2_channel_TSTOUT_UNCONNECTED[9:0]),
        .TX8B10BBYPASS({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .TX8B10BEN(1'b1),
        .TXBUFDIFFCTRL({1'b1,1'b0,1'b0}),
        .TXBUFSTATUS(NLW_i_gtxe2_channel_TXBUFSTATUS_UNCONNECTED[1:0]),
        .TXCHARDISPMODE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .TXCHARDISPVAL({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .TXCHARISK({1'b0,1'b0,1'b0,1'b0,tx_charisk_1}),
        .TXCOMFINISH(NLW_i_gtxe2_channel_TXCOMFINISH_UNCONNECTED),
        .TXCOMINIT(1'b0),
        .TXCOMSAS(1'b0),
        .TXCOMWAKE(1'b0),
        .TXDATA({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,tx_data_1}),
        .TXDEEMPH(1'b0),
        .TXDETECTRX(1'b0),
        .TXDIFFCTRL(up_tx_diffctrl_1),
        .TXDIFFPD(1'b0),
        .TXDLYBYPASS(1'b1),
        .TXDLYEN(1'b0),
        .TXDLYHOLD(1'b0),
        .TXDLYOVRDEN(1'b0),
        .TXDLYSRESET(1'b0),
        .TXDLYSRESETDONE(NLW_i_gtxe2_channel_TXDLYSRESETDONE_UNCONNECTED),
        .TXDLYUPDOWN(1'b0),
        .TXELECIDLE(1'b0),
        .TXGEARBOXREADY(NLW_i_gtxe2_channel_TXGEARBOXREADY_UNCONNECTED),
        .TXHEADER({1'b0,1'b0,1'b0}),
        .TXINHIBIT(1'b0),
        .TXMAINCURSOR({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .TXMARGIN({1'b0,1'b0,1'b0}),
        .TXOUTCLK(tx_out_clk_s),
        .TXOUTCLKFABRIC(NLW_i_gtxe2_channel_TXOUTCLKFABRIC_UNCONNECTED),
        .TXOUTCLKPCS(NLW_i_gtxe2_channel_TXOUTCLKPCS_UNCONNECTED),
        .TXOUTCLKSEL(up_tx_out_clk_sel_1),
        .TXPCSRESET(1'b0),
        .TXPD({1'b0,1'b0}),
        .TXPDELECIDLEMODE(1'b0),
        .TXPHALIGN(1'b0),
        .TXPHALIGNDONE(NLW_i_gtxe2_channel_TXPHALIGNDONE_UNCONNECTED),
        .TXPHALIGNEN(1'b0),
        .TXPHDLYPD(1'b0),
        .TXPHDLYRESET(1'b0),
        .TXPHDLYTSTCLK(1'b0),
        .TXPHINIT(1'b0),
        .TXPHINITDONE(NLW_i_gtxe2_channel_TXPHINITDONE_UNCONNECTED),
        .TXPHOVRDEN(1'b0),
        .TXPISOPD(1'b0),
        .TXPMARESET(1'b0),
        .TXPOLARITY(1'b0),
        .TXPOSTCURSOR(up_tx_postcursor_1),
        .TXPOSTCURSORINV(1'b0),
        .TXPRBSFORCEERR(1'b0),
        .TXPRBSSEL({1'b0,1'b0,1'b0}),
        .TXPRECURSOR(up_tx_precursor_1),
        .TXPRECURSORINV(1'b0),
        .TXQPIBIASEN(1'b0),
        .TXQPISENN(NLW_i_gtxe2_channel_TXQPISENN_UNCONNECTED),
        .TXQPISENP(NLW_i_gtxe2_channel_TXQPISENP_UNCONNECTED),
        .TXQPISTRONGPDOWN(1'b0),
        .TXQPIWEAKPUP(1'b0),
        .TXRATE(tx_rate_m2),
        .TXRATEDONE(NLW_i_gtxe2_channel_TXRATEDONE_UNCONNECTED),
        .TXRESETDONE(tx_rst_done_s),
        .TXSEQUENCE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .TXSTARTSEQ(1'b0),
        .TXSWING(1'b0),
        .TXSYSCLKSEL(up_tx_sys_clk_sel_1),
        .TXUSERRDY(up_tx_user_ready_1),
        .TXUSRCLK(tx_clk_1),
        .TXUSRCLK2(tx_clk_1));
  (* BOX_TYPE = "PRIMITIVE" *) 
  BUFG i_rx_bufg
       (.I(rx_out_clk_s),
        .O(rx_out_clk_1));
  (* BOX_TYPE = "PRIMITIVE" *) 
  BUFG i_tx_bufg
       (.I(tx_out_clk_s),
        .O(tx_out_clk_1));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m1_reg[0] 
       (.C(rx_clk_1),
        .CE(1'b1),
        .D(up_rx_rate_1[0]),
        .Q(rx_rate_m1[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m1_reg[1] 
       (.C(rx_clk_1),
        .CE(1'b1),
        .D(up_rx_rate_1[1]),
        .Q(rx_rate_m1[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m1_reg[2] 
       (.C(rx_clk_1),
        .CE(1'b1),
        .D(up_rx_rate_1[2]),
        .Q(rx_rate_m1[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m2_reg[0] 
       (.C(rx_clk_1),
        .CE(1'b1),
        .D(rx_rate_m1[0]),
        .Q(rx_rate_m2[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m2_reg[1] 
       (.C(rx_clk_1),
        .CE(1'b1),
        .D(rx_rate_m1[1]),
        .Q(rx_rate_m2[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m2_reg[2] 
       (.C(rx_clk_1),
        .CE(1'b1),
        .D(rx_rate_m1[2]),
        .Q(rx_rate_m2[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m1_reg[0] 
       (.C(tx_clk_1),
        .CE(1'b1),
        .D(up_tx_rate_1[0]),
        .Q(tx_rate_m1[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m1_reg[1] 
       (.C(tx_clk_1),
        .CE(1'b1),
        .D(up_tx_rate_1[1]),
        .Q(tx_rate_m1[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m1_reg[2] 
       (.C(tx_clk_1),
        .CE(1'b1),
        .D(up_tx_rate_1[2]),
        .Q(tx_rate_m1[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m2_reg[0] 
       (.C(tx_clk_1),
        .CE(1'b1),
        .D(tx_rate_m1[0]),
        .Q(tx_rate_m2[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m2_reg[1] 
       (.C(tx_clk_1),
        .CE(1'b1),
        .D(tx_rate_m1[1]),
        .Q(tx_rate_m2[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m2_reg[2] 
       (.C(tx_clk_1),
        .CE(1'b1),
        .D(tx_rate_m1[2]),
        .Q(tx_rate_m2[2]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[0]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_1[0]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_1[0]),
        .I4(up_es_addr_1[0]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_addr_int[0]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[1]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_1[1]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_1[1]),
        .I4(up_es_addr_1[1]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_addr_int[1]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[2]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_1[2]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_1[2]),
        .I4(up_es_addr_1[2]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_addr_int[2]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[3]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_1[3]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_1[3]),
        .I4(up_es_addr_1[3]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_addr_int[3]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[4]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_1[4]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_1[4]),
        .I4(up_es_addr_1[4]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_addr_int[4]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[5]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_1[5]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_1[5]),
        .I4(up_es_addr_1[5]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_addr_int[5]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[6]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_1[6]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_1[6]),
        .I4(up_es_addr_1[6]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_addr_int[6]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[7]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_1[7]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_1[7]),
        .I4(up_es_addr_1[7]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_addr_int[7]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[8]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_1[8]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_1[8]),
        .I4(up_es_addr_1[8]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_addr_int[8]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    \up_addr_int[8]_i_2__0 
       (.I0(up_rx_enb_1),
        .I1(up_tx_enb_1),
        .I2(up_es_enb_1),
        .I3(p_0_in),
        .O(up_sel_int[1]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \up_addr_int[8]_i_3__0 
       (.I0(up_es_enb_1),
        .I1(p_0_in),
        .I2(up_rx_enb_1),
        .O(up_sel_int[0]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \up_addr_int[8]_i_4__0 
       (.I0(up_es_enb_1),
        .I1(p_0_in),
        .O(\up_addr_int[8]_i_4__0_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_addr_int[0]_i_1__0_n_0 ),
        .Q(up_addr_int[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_addr_int[1]_i_1__0_n_0 ),
        .Q(up_addr_int[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_addr_int[2]_i_1__0_n_0 ),
        .Q(up_addr_int[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_addr_int[3]_i_1__0_n_0 ),
        .Q(up_addr_int[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_addr_int[4]_i_1__0_n_0 ),
        .Q(up_addr_int[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_addr_int[5]_i_1__0_n_0 ),
        .Q(up_addr_int[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_addr_int[6]_i_1__0_n_0 ),
        .Q(up_addr_int[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_addr_int[7]_i_1__0_n_0 ),
        .Q(up_addr_int[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_addr_int[8]_i_1__0_n_0 ),
        .Q(up_addr_int[8]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT4 #(
    .INIT(16'h0F0E)) 
    up_enb_int_i_1__0
       (.I0(up_tx_enb_1),
        .I1(up_rx_enb_1),
        .I2(p_0_in),
        .I3(up_es_enb_1),
        .O(up_enb_int1_out));
  FDCE #(
    .INIT(1'b0)) 
    up_enb_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(up_enb_int1_out),
        .Q(up_enb_int));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[0]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[0]),
        .O(p_0_in__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[10]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[10]),
        .O(p_0_in__0[10]));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[11]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[11]),
        .O(p_0_in__0[11]));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[12]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[12]),
        .O(p_0_in__0[12]));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[13]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[13]),
        .O(p_0_in__0[13]));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[14]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[14]),
        .O(p_0_in__0[14]));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[15]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[15]),
        .O(p_0_in__0[15]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[1]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[1]),
        .O(p_0_in__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[2]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[2]),
        .O(p_0_in__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[3]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[3]),
        .O(p_0_in__0[3]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[4]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[4]),
        .O(p_0_in__0[4]));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[5]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[5]),
        .O(p_0_in__0[5]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[6]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[6]),
        .O(p_0_in__0[6]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[7]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[7]),
        .O(p_0_in__0[7]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[8]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[8]),
        .O(p_0_in__0[8]));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[9]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[9]),
        .O(p_0_in__0[9]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(p_0_in__0[0]),
        .Q(up_es_rdata_1[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[10] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(p_0_in__0[10]),
        .Q(up_es_rdata_1[10]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[11] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(p_0_in__0[11]),
        .Q(up_es_rdata_1[11]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[12] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(p_0_in__0[12]),
        .Q(up_es_rdata_1[12]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[13] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(p_0_in__0[13]),
        .Q(up_es_rdata_1[13]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[14] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(p_0_in__0[14]),
        .Q(up_es_rdata_1[14]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[15] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(p_0_in__0[15]),
        .Q(up_es_rdata_1[15]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(p_0_in__0[1]),
        .Q(up_es_rdata_1[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(p_0_in__0[2]),
        .Q(up_es_rdata_1[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(p_0_in__0[3]),
        .Q(up_es_rdata_1[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(p_0_in__0[4]),
        .Q(up_es_rdata_1[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(p_0_in__0[5]),
        .Q(up_es_rdata_1[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(p_0_in__0[6]),
        .Q(up_es_rdata_1[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(p_0_in__0[7]),
        .Q(up_es_rdata_1[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(p_0_in__0[8]),
        .Q(up_es_rdata_1[8]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[9] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(p_0_in__0[9]),
        .Q(up_es_rdata_1[9]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    up_es_ready_int_i_1__0
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_ready_s),
        .O(up_es_ready_int_i_1__0_n_0));
  FDCE #(
    .INIT(1'b0)) 
    up_es_ready_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(up_es_ready_int_i_1__0_n_0),
        .Q(up_es_ready_1));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[0]_i_1__0 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[0]),
        .O(\up_rx_rdata_int[0]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[10]_i_1__0 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[10]),
        .O(\up_rx_rdata_int[10]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[11]_i_1__0 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[11]),
        .O(\up_rx_rdata_int[11]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[12]_i_1__0 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[12]),
        .O(\up_rx_rdata_int[12]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[13]_i_1__0 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[13]),
        .O(\up_rx_rdata_int[13]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[14]_i_1__0 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[14]),
        .O(\up_rx_rdata_int[14]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[15]_i_1__0 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[15]),
        .O(\up_rx_rdata_int[15]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[1]_i_1__0 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[1]),
        .O(\up_rx_rdata_int[1]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[2]_i_1__0 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[2]),
        .O(\up_rx_rdata_int[2]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[3]_i_1__0 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[3]),
        .O(\up_rx_rdata_int[3]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[4]_i_1__0 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[4]),
        .O(\up_rx_rdata_int[4]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[5]_i_1__0 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[5]),
        .O(\up_rx_rdata_int[5]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[6]_i_1__0 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[6]),
        .O(\up_rx_rdata_int[6]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[7]_i_1__0 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[7]),
        .O(\up_rx_rdata_int[7]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[8]_i_1__0 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[8]),
        .O(\up_rx_rdata_int[8]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[9]_i_1__0 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[9]),
        .O(\up_rx_rdata_int[9]_i_1__0_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_rx_rdata_int[0]_i_1__0_n_0 ),
        .Q(up_rx_rdata_1[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[10] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_rx_rdata_int[10]_i_1__0_n_0 ),
        .Q(up_rx_rdata_1[10]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[11] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_rx_rdata_int[11]_i_1__0_n_0 ),
        .Q(up_rx_rdata_1[11]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[12] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_rx_rdata_int[12]_i_1__0_n_0 ),
        .Q(up_rx_rdata_1[12]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[13] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_rx_rdata_int[13]_i_1__0_n_0 ),
        .Q(up_rx_rdata_1[13]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[14] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_rx_rdata_int[14]_i_1__0_n_0 ),
        .Q(up_rx_rdata_1[14]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[15] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_rx_rdata_int[15]_i_1__0_n_0 ),
        .Q(up_rx_rdata_1[15]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_rx_rdata_int[1]_i_1__0_n_0 ),
        .Q(up_rx_rdata_1[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_rx_rdata_int[2]_i_1__0_n_0 ),
        .Q(up_rx_rdata_1[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_rx_rdata_int[3]_i_1__0_n_0 ),
        .Q(up_rx_rdata_1[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_rx_rdata_int[4]_i_1__0_n_0 ),
        .Q(up_rx_rdata_1[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_rx_rdata_int[5]_i_1__0_n_0 ),
        .Q(up_rx_rdata_1[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_rx_rdata_int[6]_i_1__0_n_0 ),
        .Q(up_rx_rdata_1[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_rx_rdata_int[7]_i_1__0_n_0 ),
        .Q(up_rx_rdata_1[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_rx_rdata_int[8]_i_1__0_n_0 ),
        .Q(up_rx_rdata_1[8]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[9] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_rx_rdata_int[9]_i_1__0_n_0 ),
        .Q(up_rx_rdata_1[9]));
  LUT4 #(
    .INIT(16'h0800)) 
    up_rx_ready_int_i_1__0
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_ready_s),
        .O(up_rx_ready_int_i_1__0_n_0));
  FDCE #(
    .INIT(1'b0)) 
    up_rx_ready_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(up_rx_ready_int_i_1__0_n_0),
        .Q(up_rx_ready_1));
  (* ASYNC_REG *) 
  FDCE #(
    .INIT(1'b0)) 
    up_rx_rst_done_m1_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(rx_rst_done_s),
        .Q(up_rx_rst_done_m1));
  (* ASYNC_REG *) 
  FDCE #(
    .INIT(1'b0)) 
    up_rx_rst_done_m2_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(up_rx_rst_done_m1),
        .Q(up_rx_rst_done_1));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT5 #(
    .INIT(32'h0F440044)) 
    \up_sel_int[0]_i_1__0 
       (.I0(up_es_enb_1),
        .I1(up_rx_enb_1),
        .I2(up_ready_s),
        .I3(p_0_in),
        .I4(\up_sel_int_reg_n_0_[0] ),
        .O(\up_sel_int[0]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h00FF040400000404)) 
    \up_sel_int[1]_i_1__0 
       (.I0(up_rx_enb_1),
        .I1(up_tx_enb_1),
        .I2(up_es_enb_1),
        .I3(up_ready_s),
        .I4(p_0_in),
        .I5(\up_sel_int_reg_n_0_[1] ),
        .O(\up_sel_int[1]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT5 #(
    .INIT(32'h00FFFEFE)) 
    \up_sel_int[2]_i_1__0 
       (.I0(up_tx_enb_1),
        .I1(up_rx_enb_1),
        .I2(up_es_enb_1),
        .I3(up_ready_s),
        .I4(p_0_in),
        .O(\up_sel_int[2]_i_1__0_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_sel_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_sel_int[0]_i_1__0_n_0 ),
        .Q(\up_sel_int_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \up_sel_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_sel_int[1]_i_1__0_n_0 ),
        .Q(\up_sel_int_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \up_sel_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_sel_int[2]_i_1__0_n_0 ),
        .Q(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[0]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[0]),
        .O(\up_tx_rdata_int[0]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[10]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[10]),
        .O(\up_tx_rdata_int[10]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[11]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[11]),
        .O(\up_tx_rdata_int[11]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[12]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[12]),
        .O(\up_tx_rdata_int[12]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[13]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[13]),
        .O(\up_tx_rdata_int[13]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[14]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[14]),
        .O(\up_tx_rdata_int[14]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[15]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[15]),
        .O(\up_tx_rdata_int[15]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[1]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[1]),
        .O(\up_tx_rdata_int[1]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[2]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[2]),
        .O(\up_tx_rdata_int[2]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[3]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[3]),
        .O(\up_tx_rdata_int[3]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[4]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[4]),
        .O(\up_tx_rdata_int[4]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[5]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[5]),
        .O(\up_tx_rdata_int[5]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[6]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[6]),
        .O(\up_tx_rdata_int[6]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[7]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[7]),
        .O(\up_tx_rdata_int[7]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[8]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[8]),
        .O(\up_tx_rdata_int[8]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[9]_i_1__0 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[9]),
        .O(\up_tx_rdata_int[9]_i_1__0_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_tx_rdata_int[0]_i_1__0_n_0 ),
        .Q(up_tx_rdata_1[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[10] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_tx_rdata_int[10]_i_1__0_n_0 ),
        .Q(up_tx_rdata_1[10]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[11] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_tx_rdata_int[11]_i_1__0_n_0 ),
        .Q(up_tx_rdata_1[11]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[12] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_tx_rdata_int[12]_i_1__0_n_0 ),
        .Q(up_tx_rdata_1[12]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[13] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_tx_rdata_int[13]_i_1__0_n_0 ),
        .Q(up_tx_rdata_1[13]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[14] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_tx_rdata_int[14]_i_1__0_n_0 ),
        .Q(up_tx_rdata_1[14]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[15] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_tx_rdata_int[15]_i_1__0_n_0 ),
        .Q(up_tx_rdata_1[15]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_tx_rdata_int[1]_i_1__0_n_0 ),
        .Q(up_tx_rdata_1[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_tx_rdata_int[2]_i_1__0_n_0 ),
        .Q(up_tx_rdata_1[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_tx_rdata_int[3]_i_1__0_n_0 ),
        .Q(up_tx_rdata_1[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_tx_rdata_int[4]_i_1__0_n_0 ),
        .Q(up_tx_rdata_1[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_tx_rdata_int[5]_i_1__0_n_0 ),
        .Q(up_tx_rdata_1[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_tx_rdata_int[6]_i_1__0_n_0 ),
        .Q(up_tx_rdata_1[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_tx_rdata_int[7]_i_1__0_n_0 ),
        .Q(up_tx_rdata_1[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_tx_rdata_int[8]_i_1__0_n_0 ),
        .Q(up_tx_rdata_1[8]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[9] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_tx_rdata_int[9]_i_1__0_n_0 ),
        .Q(up_tx_rdata_1[9]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    up_tx_ready_int_i_1__0
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_ready_s),
        .O(up_tx_ready_int_i_1__0_n_0));
  FDCE #(
    .INIT(1'b0)) 
    up_tx_ready_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(up_tx_ready_int_i_1__0_n_0),
        .Q(up_tx_ready_1));
  (* ASYNC_REG *) 
  FDCE #(
    .INIT(1'b0)) 
    up_tx_rst_done_m1_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(tx_rst_done_s),
        .Q(up_tx_rst_done_m1));
  (* ASYNC_REG *) 
  FDCE #(
    .INIT(1'b0)) 
    up_tx_rst_done_m2_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(up_tx_rst_done_m1),
        .Q(up_tx_rst_done_1));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[0]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_1[0]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_1[0]),
        .I4(up_es_wdata_1[0]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_wdata_int[0]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[10]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_1[10]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_1[10]),
        .I4(up_es_wdata_1[10]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_wdata_int[10]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[11]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_1[11]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_1[11]),
        .I4(up_es_wdata_1[11]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_wdata_int[11]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[12]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_1[12]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_1[12]),
        .I4(up_es_wdata_1[12]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_wdata_int[12]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[13]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_1[13]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_1[13]),
        .I4(up_es_wdata_1[13]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_wdata_int[13]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[14]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_1[14]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_1[14]),
        .I4(up_es_wdata_1[14]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_wdata_int[14]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[15]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_1[15]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_1[15]),
        .I4(up_es_wdata_1[15]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_wdata_int[15]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[1]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_1[1]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_1[1]),
        .I4(up_es_wdata_1[1]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_wdata_int[1]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[2]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_1[2]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_1[2]),
        .I4(up_es_wdata_1[2]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_wdata_int[2]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[3]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_1[3]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_1[3]),
        .I4(up_es_wdata_1[3]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_wdata_int[3]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[4]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_1[4]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_1[4]),
        .I4(up_es_wdata_1[4]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_wdata_int[4]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[5]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_1[5]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_1[5]),
        .I4(up_es_wdata_1[5]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_wdata_int[5]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[6]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_1[6]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_1[6]),
        .I4(up_es_wdata_1[6]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_wdata_int[6]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[7]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_1[7]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_1[7]),
        .I4(up_es_wdata_1[7]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_wdata_int[7]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[8]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_1[8]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_1[8]),
        .I4(up_es_wdata_1[8]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_wdata_int[8]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[9]_i_1__0 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_1[9]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_1[9]),
        .I4(up_es_wdata_1[9]),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(\up_wdata_int[9]_i_1__0_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_wdata_int[0]_i_1__0_n_0 ),
        .Q(up_wdata_int[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[10] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_wdata_int[10]_i_1__0_n_0 ),
        .Q(up_wdata_int[10]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[11] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_wdata_int[11]_i_1__0_n_0 ),
        .Q(up_wdata_int[11]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[12] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_wdata_int[12]_i_1__0_n_0 ),
        .Q(up_wdata_int[12]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[13] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_wdata_int[13]_i_1__0_n_0 ),
        .Q(up_wdata_int[13]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[14] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_wdata_int[14]_i_1__0_n_0 ),
        .Q(up_wdata_int[14]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[15] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_wdata_int[15]_i_1__0_n_0 ),
        .Q(up_wdata_int[15]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_wdata_int[1]_i_1__0_n_0 ),
        .Q(up_wdata_int[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_wdata_int[2]_i_1__0_n_0 ),
        .Q(up_wdata_int[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_wdata_int[3]_i_1__0_n_0 ),
        .Q(up_wdata_int[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_wdata_int[4]_i_1__0_n_0 ),
        .Q(up_wdata_int[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_wdata_int[5]_i_1__0_n_0 ),
        .Q(up_wdata_int[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_wdata_int[6]_i_1__0_n_0 ),
        .Q(up_wdata_int[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_wdata_int[7]_i_1__0_n_0 ),
        .Q(up_wdata_int[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_wdata_int[8]_i_1__0_n_0 ),
        .Q(up_wdata_int[8]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[9] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(\up_wdata_int[9]_i_1__0_n_0 ),
        .Q(up_wdata_int[9]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    up_wr_int_i_1__1
       (.I0(up_sel_int[1]),
        .I1(up_tx_wr_1),
        .I2(up_sel_int[0]),
        .I3(up_rx_wr_1),
        .I4(up_es_wr_1),
        .I5(\up_addr_int[8]_i_4__0_n_0 ),
        .O(up_wr_int2_out));
  FDCE #(
    .INIT(1'b0)) 
    up_wr_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_enb_int_reg_0),
        .D(up_wr_int2_out),
        .Q(up_wr_int));
endmodule

(* ORIG_REF_NAME = "util_adxcvr_xch" *) 
module util_adxcvr_0_util_adxcvr_xch__xdcDup__3
   (rx_out_clk_2,
    tx_out_clk_2,
    tx_2_n,
    tx_2_p,
    rx_data_2,
    rx_charisk_2,
    rx_disperr_2,
    rx_notintable_2,
    up_es_ready_2,
    up_rx_rst_done_2,
    up_rx_ready_2,
    up_tx_rst_done_2,
    up_tx_ready_2,
    up_rx_pll_locked_2,
    up_tx_pll_locked_2,
    up_es_rdata_2,
    up_rx_rdata_2,
    up_tx_rdata_2,
    up_clk,
    up_cpll_rst_2,
    cpll_ref_clk_2,
    up_rx_rst_2,
    up_tx_rst_2,
    rx_2_n,
    rx_2_p,
    qpll2ch_clk,
    qpll2ch_ref_clk,
    up_rx_lpm_dfe_n_2,
    rx_calign_2,
    up_rx_user_ready_2,
    rx_clk_2,
    up_tx_user_ready_2,
    tx_clk_2,
    up_rx_sys_clk_sel_2,
    up_tx_sys_clk_sel_2,
    up_rx_out_clk_sel_2,
    up_tx_out_clk_sel_2,
    up_tx_diffctrl_2,
    up_tx_postcursor_2,
    up_tx_precursor_2,
    tx_data_2,
    tx_charisk_2,
    up_wr_int_reg_0,
    qpll2ch_locked,
    up_tx_enb_2,
    up_rx_enb_2,
    up_es_enb_2,
    up_rx_rate_2,
    up_tx_rate_2,
    up_tx_wdata_2,
    up_rx_wdata_2,
    up_es_wdata_2,
    up_tx_addr_2,
    up_rx_addr_2,
    up_es_addr_2,
    up_tx_wr_2,
    up_rx_wr_2,
    up_es_wr_2);
  output rx_out_clk_2;
  output tx_out_clk_2;
  output tx_2_n;
  output tx_2_p;
  output [31:0]rx_data_2;
  output [3:0]rx_charisk_2;
  output [3:0]rx_disperr_2;
  output [3:0]rx_notintable_2;
  output up_es_ready_2;
  output up_rx_rst_done_2;
  output up_rx_ready_2;
  output up_tx_rst_done_2;
  output up_tx_ready_2;
  output up_rx_pll_locked_2;
  output up_tx_pll_locked_2;
  output [15:0]up_es_rdata_2;
  output [15:0]up_rx_rdata_2;
  output [15:0]up_tx_rdata_2;
  input up_clk;
  input up_cpll_rst_2;
  input cpll_ref_clk_2;
  input up_rx_rst_2;
  input up_tx_rst_2;
  input rx_2_n;
  input rx_2_p;
  input qpll2ch_clk;
  input qpll2ch_ref_clk;
  input up_rx_lpm_dfe_n_2;
  input rx_calign_2;
  input up_rx_user_ready_2;
  input rx_clk_2;
  input up_tx_user_ready_2;
  input tx_clk_2;
  input [1:0]up_rx_sys_clk_sel_2;
  input [1:0]up_tx_sys_clk_sel_2;
  input [2:0]up_rx_out_clk_sel_2;
  input [2:0]up_tx_out_clk_sel_2;
  input [3:0]up_tx_diffctrl_2;
  input [4:0]up_tx_postcursor_2;
  input [4:0]up_tx_precursor_2;
  input [31:0]tx_data_2;
  input [3:0]tx_charisk_2;
  input up_wr_int_reg_0;
  input qpll2ch_locked;
  input up_tx_enb_2;
  input up_rx_enb_2;
  input up_es_enb_2;
  input [2:0]up_rx_rate_2;
  input [2:0]up_tx_rate_2;
  input [15:0]up_tx_wdata_2;
  input [15:0]up_rx_wdata_2;
  input [15:0]up_es_wdata_2;
  input [8:0]up_tx_addr_2;
  input [8:0]up_rx_addr_2;
  input [8:0]up_es_addr_2;
  input up_tx_wr_2;
  input up_rx_wr_2;
  input up_es_wr_2;

  wire cpll_locked_s;
  wire cpll_ref_clk_2;
  wire p_0_in;
  wire [15:0]p_0_in__0;
  wire qpll2ch_clk;
  wire qpll2ch_locked;
  wire qpll2ch_ref_clk;
  wire rx_2_n;
  wire rx_2_p;
  wire rx_calign_2;
  wire [3:0]rx_charisk_2;
  wire rx_clk_2;
  wire [31:0]rx_data_2;
  wire [3:0]rx_disperr_2;
  wire [3:0]rx_notintable_2;
  wire rx_out_clk_2;
  wire rx_out_clk_s;
  wire [2:0]rx_rate_m1;
  wire [2:0]rx_rate_m2;
  wire rx_rst_done_s;
  wire tx_2_n;
  wire tx_2_p;
  wire [3:0]tx_charisk_2;
  wire tx_clk_2;
  wire [31:0]tx_data_2;
  wire tx_out_clk_2;
  wire tx_out_clk_s;
  wire [2:0]tx_rate_m1;
  wire [2:0]tx_rate_m2;
  wire tx_rst_done_s;
  wire [8:0]up_addr_int;
  wire \up_addr_int[0]_i_1__1_n_0 ;
  wire \up_addr_int[1]_i_1__1_n_0 ;
  wire \up_addr_int[2]_i_1__1_n_0 ;
  wire \up_addr_int[3]_i_1__1_n_0 ;
  wire \up_addr_int[4]_i_1__1_n_0 ;
  wire \up_addr_int[5]_i_1__1_n_0 ;
  wire \up_addr_int[6]_i_1__1_n_0 ;
  wire \up_addr_int[7]_i_1__1_n_0 ;
  wire \up_addr_int[8]_i_1__1_n_0 ;
  wire \up_addr_int[8]_i_4__1_n_0 ;
  wire up_clk;
  wire up_cpll_rst_2;
  wire up_enb_int;
  wire up_enb_int1_out;
  wire [8:0]up_es_addr_2;
  wire up_es_enb_2;
  wire [15:0]up_es_rdata_2;
  wire up_es_ready_2;
  wire up_es_ready_int_i_1__1_n_0;
  wire [15:0]up_es_wdata_2;
  wire up_es_wr_2;
  wire [15:0]up_rdata_s;
  wire up_ready_s;
  wire [8:0]up_rx_addr_2;
  wire up_rx_enb_2;
  wire up_rx_lpm_dfe_n_2;
  wire [2:0]up_rx_out_clk_sel_2;
  wire up_rx_pll_locked_2;
  wire [2:0]up_rx_rate_2;
  wire [15:0]up_rx_rdata_2;
  wire \up_rx_rdata_int[0]_i_1__1_n_0 ;
  wire \up_rx_rdata_int[10]_i_1__1_n_0 ;
  wire \up_rx_rdata_int[11]_i_1__1_n_0 ;
  wire \up_rx_rdata_int[12]_i_1__1_n_0 ;
  wire \up_rx_rdata_int[13]_i_1__1_n_0 ;
  wire \up_rx_rdata_int[14]_i_1__1_n_0 ;
  wire \up_rx_rdata_int[15]_i_1__1_n_0 ;
  wire \up_rx_rdata_int[1]_i_1__1_n_0 ;
  wire \up_rx_rdata_int[2]_i_1__1_n_0 ;
  wire \up_rx_rdata_int[3]_i_1__1_n_0 ;
  wire \up_rx_rdata_int[4]_i_1__1_n_0 ;
  wire \up_rx_rdata_int[5]_i_1__1_n_0 ;
  wire \up_rx_rdata_int[6]_i_1__1_n_0 ;
  wire \up_rx_rdata_int[7]_i_1__1_n_0 ;
  wire \up_rx_rdata_int[8]_i_1__1_n_0 ;
  wire \up_rx_rdata_int[9]_i_1__1_n_0 ;
  wire up_rx_ready_2;
  wire up_rx_ready_int_i_1__1_n_0;
  wire up_rx_rst_2;
  wire up_rx_rst_done_2;
  wire up_rx_rst_done_m1;
  wire [1:0]up_rx_sys_clk_sel_2;
  wire up_rx_user_ready_2;
  wire [15:0]up_rx_wdata_2;
  wire up_rx_wr_2;
  wire [1:0]up_sel_int;
  wire \up_sel_int[0]_i_1__1_n_0 ;
  wire \up_sel_int[1]_i_1__1_n_0 ;
  wire \up_sel_int[2]_i_1__1_n_0 ;
  wire \up_sel_int_reg_n_0_[0] ;
  wire \up_sel_int_reg_n_0_[1] ;
  wire [8:0]up_tx_addr_2;
  wire [3:0]up_tx_diffctrl_2;
  wire up_tx_enb_2;
  wire [2:0]up_tx_out_clk_sel_2;
  wire up_tx_pll_locked_2;
  wire [4:0]up_tx_postcursor_2;
  wire [4:0]up_tx_precursor_2;
  wire [2:0]up_tx_rate_2;
  wire [15:0]up_tx_rdata_2;
  wire \up_tx_rdata_int[0]_i_1__1_n_0 ;
  wire \up_tx_rdata_int[10]_i_1__1_n_0 ;
  wire \up_tx_rdata_int[11]_i_1__1_n_0 ;
  wire \up_tx_rdata_int[12]_i_1__1_n_0 ;
  wire \up_tx_rdata_int[13]_i_1__1_n_0 ;
  wire \up_tx_rdata_int[14]_i_1__1_n_0 ;
  wire \up_tx_rdata_int[15]_i_1__1_n_0 ;
  wire \up_tx_rdata_int[1]_i_1__1_n_0 ;
  wire \up_tx_rdata_int[2]_i_1__1_n_0 ;
  wire \up_tx_rdata_int[3]_i_1__1_n_0 ;
  wire \up_tx_rdata_int[4]_i_1__1_n_0 ;
  wire \up_tx_rdata_int[5]_i_1__1_n_0 ;
  wire \up_tx_rdata_int[6]_i_1__1_n_0 ;
  wire \up_tx_rdata_int[7]_i_1__1_n_0 ;
  wire \up_tx_rdata_int[8]_i_1__1_n_0 ;
  wire \up_tx_rdata_int[9]_i_1__1_n_0 ;
  wire up_tx_ready_2;
  wire up_tx_ready_int_i_1__1_n_0;
  wire up_tx_rst_2;
  wire up_tx_rst_done_2;
  wire up_tx_rst_done_m1;
  wire [1:0]up_tx_sys_clk_sel_2;
  wire up_tx_user_ready_2;
  wire [15:0]up_tx_wdata_2;
  wire up_tx_wr_2;
  wire [15:0]up_wdata_int;
  wire \up_wdata_int[0]_i_1__1_n_0 ;
  wire \up_wdata_int[10]_i_1__1_n_0 ;
  wire \up_wdata_int[11]_i_1__1_n_0 ;
  wire \up_wdata_int[12]_i_1__1_n_0 ;
  wire \up_wdata_int[13]_i_1__1_n_0 ;
  wire \up_wdata_int[14]_i_1__1_n_0 ;
  wire \up_wdata_int[15]_i_1__1_n_0 ;
  wire \up_wdata_int[1]_i_1__1_n_0 ;
  wire \up_wdata_int[2]_i_1__1_n_0 ;
  wire \up_wdata_int[3]_i_1__1_n_0 ;
  wire \up_wdata_int[4]_i_1__1_n_0 ;
  wire \up_wdata_int[5]_i_1__1_n_0 ;
  wire \up_wdata_int[6]_i_1__1_n_0 ;
  wire \up_wdata_int[7]_i_1__1_n_0 ;
  wire \up_wdata_int[8]_i_1__1_n_0 ;
  wire \up_wdata_int[9]_i_1__1_n_0 ;
  wire up_wr_int;
  wire up_wr_int2_out;
  wire up_wr_int_reg_0;
  wire NLW_i_gtxe2_channel_CPLLFBCLKLOST_UNCONNECTED;
  wire NLW_i_gtxe2_channel_CPLLREFCLKLOST_UNCONNECTED;
  wire NLW_i_gtxe2_channel_EYESCANDATAERROR_UNCONNECTED;
  wire NLW_i_gtxe2_channel_GTREFCLKMONITOR_UNCONNECTED;
  wire NLW_i_gtxe2_channel_PHYSTATUS_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXBYTEISALIGNED_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXBYTEREALIGN_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCDRLOCK_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCHANBONDSEQ_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCHANISALIGNED_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCHANREALIGN_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCOMINITDET_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCOMMADET_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCOMSASDET_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXCOMWAKEDET_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXDATAVALID_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXDLYSRESETDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXELECIDLE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXHEADERVALID_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXOUTCLKFABRIC_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXOUTCLKPCS_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXPHALIGNDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXPRBSERR_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXQPISENN_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXQPISENP_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXRATEDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXSTARTOFSEQ_UNCONNECTED;
  wire NLW_i_gtxe2_channel_RXVALID_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXCOMFINISH_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXDLYSRESETDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXGEARBOXREADY_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXOUTCLKFABRIC_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXOUTCLKPCS_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXPHALIGNDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXPHINITDONE_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXQPISENN_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXQPISENP_UNCONNECTED;
  wire NLW_i_gtxe2_channel_TXRATEDONE_UNCONNECTED;
  wire [7:0]NLW_i_gtxe2_channel_DMONITOROUT_UNCONNECTED;
  wire [15:0]NLW_i_gtxe2_channel_PCSRSVDOUT_UNCONNECTED;
  wire [2:0]NLW_i_gtxe2_channel_RXBUFSTATUS_UNCONNECTED;
  wire [7:0]NLW_i_gtxe2_channel_RXCHARISCOMMA_UNCONNECTED;
  wire [7:4]NLW_i_gtxe2_channel_RXCHARISK_UNCONNECTED;
  wire [4:0]NLW_i_gtxe2_channel_RXCHBONDO_UNCONNECTED;
  wire [1:0]NLW_i_gtxe2_channel_RXCLKCORCNT_UNCONNECTED;
  wire [63:32]NLW_i_gtxe2_channel_RXDATA_UNCONNECTED;
  wire [7:4]NLW_i_gtxe2_channel_RXDISPERR_UNCONNECTED;
  wire [2:0]NLW_i_gtxe2_channel_RXHEADER_UNCONNECTED;
  wire [6:0]NLW_i_gtxe2_channel_RXMONITOROUT_UNCONNECTED;
  wire [7:4]NLW_i_gtxe2_channel_RXNOTINTABLE_UNCONNECTED;
  wire [4:0]NLW_i_gtxe2_channel_RXPHMONITOR_UNCONNECTED;
  wire [4:0]NLW_i_gtxe2_channel_RXPHSLIPMONITOR_UNCONNECTED;
  wire [2:0]NLW_i_gtxe2_channel_RXSTATUS_UNCONNECTED;
  wire [9:0]NLW_i_gtxe2_channel_TSTOUT_UNCONNECTED;
  wire [1:0]NLW_i_gtxe2_channel_TXBUFSTATUS_UNCONNECTED;

  LUT4 #(
    .INIT(16'h8F80)) 
    \/i_ 
       (.I0(up_rx_sys_clk_sel_2[0]),
        .I1(qpll2ch_locked),
        .I2(up_rx_sys_clk_sel_2[1]),
        .I3(cpll_locked_s),
        .O(up_rx_pll_locked_2));
  LUT4 #(
    .INIT(16'h8F80)) 
    \/i___0 
       (.I0(up_tx_sys_clk_sel_2[0]),
        .I1(qpll2ch_locked),
        .I2(up_tx_sys_clk_sel_2[1]),
        .I3(cpll_locked_s),
        .O(up_tx_pll_locked_2));
  (* BOX_TYPE = "PRIMITIVE" *) 
  GTXE2_CHANNEL #(
    .ALIGN_COMMA_DOUBLE("FALSE"),
    .ALIGN_COMMA_ENABLE(10'b1111111111),
    .ALIGN_COMMA_WORD(4),
    .ALIGN_MCOMMA_DET("TRUE"),
    .ALIGN_MCOMMA_VALUE(10'b1010000011),
    .ALIGN_PCOMMA_DET("TRUE"),
    .ALIGN_PCOMMA_VALUE(10'b0101111100),
    .CBCC_DATA_SOURCE_SEL("DECODED"),
    .CHAN_BOND_KEEP_ALIGN("FALSE"),
    .CHAN_BOND_MAX_SKEW(1),
    .CHAN_BOND_SEQ_1_1(10'b0000000000),
    .CHAN_BOND_SEQ_1_2(10'b0000000000),
    .CHAN_BOND_SEQ_1_3(10'b0000000000),
    .CHAN_BOND_SEQ_1_4(10'b0000000000),
    .CHAN_BOND_SEQ_1_ENABLE(4'b1111),
    .CHAN_BOND_SEQ_2_1(10'b0000000000),
    .CHAN_BOND_SEQ_2_2(10'b0000000000),
    .CHAN_BOND_SEQ_2_3(10'b0000000000),
    .CHAN_BOND_SEQ_2_4(10'b0000000000),
    .CHAN_BOND_SEQ_2_ENABLE(4'b1111),
    .CHAN_BOND_SEQ_2_USE("FALSE"),
    .CHAN_BOND_SEQ_LEN(1),
    .CLK_CORRECT_USE("FALSE"),
    .CLK_COR_KEEP_IDLE("FALSE"),
    .CLK_COR_MAX_LAT(12),
    .CLK_COR_MIN_LAT(8),
    .CLK_COR_PRECEDENCE("TRUE"),
    .CLK_COR_REPEAT_WAIT(0),
    .CLK_COR_SEQ_1_1(10'b0100000000),
    .CLK_COR_SEQ_1_2(10'b0000000000),
    .CLK_COR_SEQ_1_3(10'b0000000000),
    .CLK_COR_SEQ_1_4(10'b0000000000),
    .CLK_COR_SEQ_1_ENABLE(4'b1111),
    .CLK_COR_SEQ_2_1(10'b0100000000),
    .CLK_COR_SEQ_2_2(10'b0000000000),
    .CLK_COR_SEQ_2_3(10'b0000000000),
    .CLK_COR_SEQ_2_4(10'b0000000000),
    .CLK_COR_SEQ_2_ENABLE(4'b1111),
    .CLK_COR_SEQ_2_USE("FALSE"),
    .CLK_COR_SEQ_LEN(1),
    .CPLL_CFG(24'hBC07DC),
    .CPLL_FBDIV(2),
    .CPLL_FBDIV_45(5),
    .CPLL_INIT_CFG(24'h00001E),
    .CPLL_LOCK_CFG(16'h01E8),
    .CPLL_REFCLK_DIV(1),
    .DEC_MCOMMA_DETECT("TRUE"),
    .DEC_PCOMMA_DETECT("TRUE"),
    .DEC_VALID_COMMA_ONLY("FALSE"),
    .DMONITOR_CFG(24'h000A00),
    .ES_CONTROL(6'b000000),
    .ES_ERRDET_EN("TRUE"),
    .ES_EYE_SCAN_EN("TRUE"),
    .ES_HORZ_OFFSET(12'h000),
    .ES_PMA_CFG(10'b0000000000),
    .ES_PRESCALE(5'b00000),
    .ES_QUALIFIER(80'h00000000000000000000),
    .ES_QUAL_MASK(80'hFFFFFFFFFFFFFFFFFFFF),
    .ES_SDATA_MASK(80'hFFFFFFFFFF0000000000),
    .ES_VERT_OFFSET(9'b000000000),
    .FTS_DESKEW_SEQ_ENABLE(4'b1111),
    .FTS_LANE_DESKEW_CFG(4'b1111),
    .FTS_LANE_DESKEW_EN("FALSE"),
    .GEARBOX_MODE(3'b000),
    .IS_CPLLLOCKDETCLK_INVERTED(1'b0),
    .IS_DRPCLK_INVERTED(1'b0),
    .IS_GTGREFCLK_INVERTED(1'b0),
    .IS_RXUSRCLK2_INVERTED(1'b0),
    .IS_RXUSRCLK_INVERTED(1'b0),
    .IS_TXPHDLYTSTCLK_INVERTED(1'b0),
    .IS_TXUSRCLK2_INVERTED(1'b0),
    .IS_TXUSRCLK_INVERTED(1'b0),
    .OUTREFCLK_SEL_INV(2'b11),
    .PCS_PCIE_EN("FALSE"),
    .PCS_RSVD_ATTR(48'h000000000000),
    .PD_TRANS_TIME_FROM_P2(12'h03C),
    .PD_TRANS_TIME_NONE_P2(8'h3C),
    .PD_TRANS_TIME_TO_P2(8'h64),
    .PMA_RSV(32'h001E7080),
    .PMA_RSV2(16'h2070),
    .PMA_RSV3(2'b00),
    .PMA_RSV4(32'h00000000),
    .RXBUFRESET_TIME(5'b00001),
    .RXBUF_ADDR_MODE("FAST"),
    .RXBUF_EIDLE_HI_CNT(4'b1000),
    .RXBUF_EIDLE_LO_CNT(4'b0000),
    .RXBUF_EN("TRUE"),
    .RXBUF_RESET_ON_CB_CHANGE("TRUE"),
    .RXBUF_RESET_ON_COMMAALIGN("FALSE"),
    .RXBUF_RESET_ON_EIDLE("FALSE"),
    .RXBUF_RESET_ON_RATE_CHANGE("TRUE"),
    .RXBUF_THRESH_OVFLW(57),
    .RXBUF_THRESH_OVRD("TRUE"),
    .RXBUF_THRESH_UNDFLW(3),
    .RXCDRFREQRESET_TIME(5'b00001),
    .RXCDRPHRESET_TIME(5'b00001),
    .RXCDR_CFG(72'h0B000023FF10400020),
    .RXCDR_FR_RESET_ON_EIDLE(1'b0),
    .RXCDR_HOLD_DURING_EIDLE(1'b0),
    .RXCDR_LOCK_CFG(6'b010101),
    .RXCDR_PH_RESET_ON_EIDLE(1'b0),
    .RXDFELPMRESET_TIME(7'b0001111),
    .RXDLY_CFG(16'h001F),
    .RXDLY_LCFG(9'h030),
    .RXDLY_TAP_CFG(16'h0000),
    .RXGEARBOX_EN("FALSE"),
    .RXISCANRESET_TIME(5'b00001),
    .RXLPM_HF_CFG(14'b00000011110000),
    .RXLPM_LF_CFG(14'b00000011110000),
    .RXOOB_CFG(7'b0000110),
    .RXOUT_DIV(1),
    .RXPCSRESET_TIME(5'b00001),
    .RXPHDLY_CFG(24'h084020),
    .RXPH_CFG(24'h000000),
    .RXPH_MONITOR_SEL(5'b00000),
    .RXPMARESET_TIME(5'b00011),
    .RXPRBS_ERR_LOOPBACK(1'b0),
    .RXSLIDE_AUTO_WAIT(7),
    .RXSLIDE_MODE("OFF"),
    .RX_BIAS_CFG(12'b000000000100),
    .RX_BUFFER_CFG(6'b000000),
    .RX_CLK25_DIV(20),
    .RX_CLKMUX_PD(1'b1),
    .RX_CM_SEL(2'b11),
    .RX_CM_TRIM(3'b010),
    .RX_DATA_WIDTH(40),
    .RX_DDI_SEL(6'b000000),
    .RX_DEBUG_CFG(12'b000000000000),
    .RX_DEFER_RESET_BUF_EN("TRUE"),
    .RX_DFE_GAIN_CFG(23'h020FEA),
    .RX_DFE_H2_CFG(12'b000000000000),
    .RX_DFE_H3_CFG(12'b000001000000),
    .RX_DFE_H4_CFG(11'b00011110000),
    .RX_DFE_H5_CFG(11'b00011100000),
    .RX_DFE_KL_CFG(13'b0000011111110),
    .RX_DFE_KL_CFG2(32'h301148AC),
    .RX_DFE_LPM_CFG(16'h0104),
    .RX_DFE_LPM_HOLD_DURING_EIDLE(1'b0),
    .RX_DFE_UT_CFG(17'b10001111000000000),
    .RX_DFE_VP_CFG(17'b00011111100000011),
    .RX_DFE_XYD_CFG(13'b0000000000000),
    .RX_DISPERR_SEQ_MATCH("TRUE"),
    .RX_INT_DATAWIDTH(1),
    .RX_OS_CFG(13'b0000010000000),
    .RX_SIG_VALID_DLY(10),
    .RX_XCLK_SEL("RXREC"),
    .SAS_MAX_COM(64),
    .SAS_MIN_COM(36),
    .SATA_BURST_SEQ_LEN(4'b0101),
    .SATA_BURST_VAL(3'b111),
    .SATA_CPLL_CFG("VCO_3000MHZ"),
    .SATA_EIDLE_VAL(3'b111),
    .SATA_MAX_BURST(8),
    .SATA_MAX_INIT(21),
    .SATA_MAX_WAKE(7),
    .SATA_MIN_BURST(4),
    .SATA_MIN_INIT(12),
    .SATA_MIN_WAKE(4),
    .SHOW_REALIGN_COMMA("TRUE"),
    .SIM_CPLLREFCLK_SEL(3'b001),
    .SIM_RECEIVER_DETECT_PASS("TRUE"),
    .SIM_RESET_SPEEDUP("TRUE"),
    .SIM_TX_EIDLE_DRIVE_LEVEL("X"),
    .SIM_VERSION("4.0"),
    .TERM_RCAL_CFG(5'b10000),
    .TERM_RCAL_OVRD(1'b0),
    .TRANS_TIME_RATE(8'h0E),
    .TST_RSV(32'h00000000),
    .TXBUF_EN("TRUE"),
    .TXBUF_RESET_ON_RATE_CHANGE("TRUE"),
    .TXDLY_CFG(16'h001F),
    .TXDLY_LCFG(9'h030),
    .TXDLY_TAP_CFG(16'h0000),
    .TXGEARBOX_EN("FALSE"),
    .TXOUT_DIV(1),
    .TXPCSRESET_TIME(5'b00001),
    .TXPHDLY_CFG(24'h084020),
    .TXPH_CFG(16'h0780),
    .TXPH_MONITOR_SEL(5'b00000),
    .TXPMARESET_TIME(5'b00001),
    .TX_CLK25_DIV(20),
    .TX_CLKMUX_PD(1'b1),
    .TX_DATA_WIDTH(40),
    .TX_DEEMPH0(5'b00000),
    .TX_DEEMPH1(5'b00000),
    .TX_DRIVE_MODE("DIRECT"),
    .TX_EIDLE_ASSERT_DELAY(3'b110),
    .TX_EIDLE_DEASSERT_DELAY(3'b100),
    .TX_INT_DATAWIDTH(1),
    .TX_LOOPBACK_DRIVE_HIZ("FALSE"),
    .TX_MAINCURSOR_SEL(1'b0),
    .TX_MARGIN_FULL_0(7'b1001110),
    .TX_MARGIN_FULL_1(7'b1001001),
    .TX_MARGIN_FULL_2(7'b1000101),
    .TX_MARGIN_FULL_3(7'b1000010),
    .TX_MARGIN_FULL_4(7'b1000000),
    .TX_MARGIN_LOW_0(7'b1000110),
    .TX_MARGIN_LOW_1(7'b1000100),
    .TX_MARGIN_LOW_2(7'b1000010),
    .TX_MARGIN_LOW_3(7'b1000000),
    .TX_MARGIN_LOW_4(7'b1000000),
    .TX_PREDRIVER_MODE(1'b0),
    .TX_QPI_STATUS_EN(1'b0),
    .TX_RXDETECT_CFG(14'h1832),
    .TX_RXDETECT_REF(3'b100),
    .TX_XCLK_SEL("TXOUT"),
    .UCODEER_CLR(1'b0)) 
    i_gtxe2_channel
       (.CFGRESET(1'b0),
        .CLKRSVD({1'b0,1'b0,1'b0,1'b0}),
        .CPLLFBCLKLOST(NLW_i_gtxe2_channel_CPLLFBCLKLOST_UNCONNECTED),
        .CPLLLOCK(cpll_locked_s),
        .CPLLLOCKDETCLK(up_clk),
        .CPLLLOCKEN(1'b1),
        .CPLLPD(1'b0),
        .CPLLREFCLKLOST(NLW_i_gtxe2_channel_CPLLREFCLKLOST_UNCONNECTED),
        .CPLLREFCLKSEL({1'b0,1'b0,1'b1}),
        .CPLLRESET(up_cpll_rst_2),
        .DMONITOROUT(NLW_i_gtxe2_channel_DMONITOROUT_UNCONNECTED[7:0]),
        .DRPADDR(up_addr_int),
        .DRPCLK(up_clk),
        .DRPDI(up_wdata_int),
        .DRPDO(up_rdata_s),
        .DRPEN(up_enb_int),
        .DRPRDY(up_ready_s),
        .DRPWE(up_wr_int),
        .EYESCANDATAERROR(NLW_i_gtxe2_channel_EYESCANDATAERROR_UNCONNECTED),
        .EYESCANMODE(1'b0),
        .EYESCANRESET(1'b0),
        .EYESCANTRIGGER(1'b0),
        .GTGREFCLK(1'b0),
        .GTNORTHREFCLK0(1'b0),
        .GTNORTHREFCLK1(1'b0),
        .GTREFCLK0(cpll_ref_clk_2),
        .GTREFCLK1(1'b0),
        .GTREFCLKMONITOR(NLW_i_gtxe2_channel_GTREFCLKMONITOR_UNCONNECTED),
        .GTRESETSEL(1'b0),
        .GTRSVD({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .GTRXRESET(up_rx_rst_2),
        .GTSOUTHREFCLK0(1'b0),
        .GTSOUTHREFCLK1(1'b0),
        .GTTXRESET(up_tx_rst_2),
        .GTXRXN(rx_2_n),
        .GTXRXP(rx_2_p),
        .GTXTXN(tx_2_n),
        .GTXTXP(tx_2_p),
        .LOOPBACK({1'b0,1'b0,1'b0}),
        .PCSRSVDIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCSRSVDIN2({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCSRSVDOUT(NLW_i_gtxe2_channel_PCSRSVDOUT_UNCONNECTED[15:0]),
        .PHYSTATUS(NLW_i_gtxe2_channel_PHYSTATUS_UNCONNECTED),
        .PMARSVDIN({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PMARSVDIN2({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .QPLLCLK(qpll2ch_clk),
        .QPLLREFCLK(qpll2ch_ref_clk),
        .RESETOVRD(1'b0),
        .RX8B10BEN(1'b1),
        .RXBUFRESET(1'b0),
        .RXBUFSTATUS(NLW_i_gtxe2_channel_RXBUFSTATUS_UNCONNECTED[2:0]),
        .RXBYTEISALIGNED(NLW_i_gtxe2_channel_RXBYTEISALIGNED_UNCONNECTED),
        .RXBYTEREALIGN(NLW_i_gtxe2_channel_RXBYTEREALIGN_UNCONNECTED),
        .RXCDRFREQRESET(1'b0),
        .RXCDRHOLD(1'b0),
        .RXCDRLOCK(NLW_i_gtxe2_channel_RXCDRLOCK_UNCONNECTED),
        .RXCDROVRDEN(1'b0),
        .RXCDRRESET(1'b0),
        .RXCDRRESETRSV(1'b0),
        .RXCHANBONDSEQ(NLW_i_gtxe2_channel_RXCHANBONDSEQ_UNCONNECTED),
        .RXCHANISALIGNED(NLW_i_gtxe2_channel_RXCHANISALIGNED_UNCONNECTED),
        .RXCHANREALIGN(NLW_i_gtxe2_channel_RXCHANREALIGN_UNCONNECTED),
        .RXCHARISCOMMA(NLW_i_gtxe2_channel_RXCHARISCOMMA_UNCONNECTED[7:0]),
        .RXCHARISK({NLW_i_gtxe2_channel_RXCHARISK_UNCONNECTED[7:4],rx_charisk_2}),
        .RXCHBONDEN(1'b0),
        .RXCHBONDI({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .RXCHBONDLEVEL({1'b0,1'b0,1'b0}),
        .RXCHBONDMASTER(1'b1),
        .RXCHBONDO(NLW_i_gtxe2_channel_RXCHBONDO_UNCONNECTED[4:0]),
        .RXCHBONDSLAVE(1'b0),
        .RXCLKCORCNT(NLW_i_gtxe2_channel_RXCLKCORCNT_UNCONNECTED[1:0]),
        .RXCOMINITDET(NLW_i_gtxe2_channel_RXCOMINITDET_UNCONNECTED),
        .RXCOMMADET(NLW_i_gtxe2_channel_RXCOMMADET_UNCONNECTED),
        .RXCOMMADETEN(1'b1),
        .RXCOMSASDET(NLW_i_gtxe2_channel_RXCOMSASDET_UNCONNECTED),
        .RXCOMWAKEDET(NLW_i_gtxe2_channel_RXCOMWAKEDET_UNCONNECTED),
        .RXDATA({NLW_i_gtxe2_channel_RXDATA_UNCONNECTED[63:32],rx_data_2}),
        .RXDATAVALID(NLW_i_gtxe2_channel_RXDATAVALID_UNCONNECTED),
        .RXDDIEN(1'b0),
        .RXDFEAGCHOLD(1'b0),
        .RXDFEAGCOVRDEN(1'b0),
        .RXDFECM1EN(1'b0),
        .RXDFELFHOLD(1'b0),
        .RXDFELFOVRDEN(1'b0),
        .RXDFELPMRESET(1'b0),
        .RXDFETAP2HOLD(1'b0),
        .RXDFETAP2OVRDEN(1'b0),
        .RXDFETAP3HOLD(1'b0),
        .RXDFETAP3OVRDEN(1'b0),
        .RXDFETAP4HOLD(1'b0),
        .RXDFETAP4OVRDEN(1'b0),
        .RXDFETAP5HOLD(1'b0),
        .RXDFETAP5OVRDEN(1'b0),
        .RXDFEUTHOLD(1'b0),
        .RXDFEUTOVRDEN(1'b0),
        .RXDFEVPHOLD(1'b0),
        .RXDFEVPOVRDEN(1'b0),
        .RXDFEVSEN(1'b0),
        .RXDFEXYDEN(1'b1),
        .RXDFEXYDHOLD(1'b0),
        .RXDFEXYDOVRDEN(1'b0),
        .RXDISPERR({NLW_i_gtxe2_channel_RXDISPERR_UNCONNECTED[7:4],rx_disperr_2}),
        .RXDLYBYPASS(1'b1),
        .RXDLYEN(1'b0),
        .RXDLYOVRDEN(1'b0),
        .RXDLYSRESET(1'b0),
        .RXDLYSRESETDONE(NLW_i_gtxe2_channel_RXDLYSRESETDONE_UNCONNECTED),
        .RXELECIDLE(NLW_i_gtxe2_channel_RXELECIDLE_UNCONNECTED),
        .RXELECIDLEMODE({1'b1,1'b1}),
        .RXGEARBOXSLIP(1'b0),
        .RXHEADER(NLW_i_gtxe2_channel_RXHEADER_UNCONNECTED[2:0]),
        .RXHEADERVALID(NLW_i_gtxe2_channel_RXHEADERVALID_UNCONNECTED),
        .RXLPMEN(up_rx_lpm_dfe_n_2),
        .RXLPMHFHOLD(1'b0),
        .RXLPMHFOVRDEN(1'b0),
        .RXLPMLFHOLD(1'b0),
        .RXLPMLFKLOVRDEN(1'b0),
        .RXMCOMMAALIGNEN(rx_calign_2),
        .RXMONITOROUT(NLW_i_gtxe2_channel_RXMONITOROUT_UNCONNECTED[6:0]),
        .RXMONITORSEL({1'b0,1'b0}),
        .RXNOTINTABLE({NLW_i_gtxe2_channel_RXNOTINTABLE_UNCONNECTED[7:4],rx_notintable_2}),
        .RXOOBRESET(1'b0),
        .RXOSHOLD(1'b0),
        .RXOSOVRDEN(1'b0),
        .RXOUTCLK(rx_out_clk_s),
        .RXOUTCLKFABRIC(NLW_i_gtxe2_channel_RXOUTCLKFABRIC_UNCONNECTED),
        .RXOUTCLKPCS(NLW_i_gtxe2_channel_RXOUTCLKPCS_UNCONNECTED),
        .RXOUTCLKSEL(up_rx_out_clk_sel_2),
        .RXPCOMMAALIGNEN(rx_calign_2),
        .RXPCSRESET(1'b0),
        .RXPD({1'b0,1'b0}),
        .RXPHALIGN(1'b0),
        .RXPHALIGNDONE(NLW_i_gtxe2_channel_RXPHALIGNDONE_UNCONNECTED),
        .RXPHALIGNEN(1'b0),
        .RXPHDLYPD(1'b0),
        .RXPHDLYRESET(1'b0),
        .RXPHMONITOR(NLW_i_gtxe2_channel_RXPHMONITOR_UNCONNECTED[4:0]),
        .RXPHOVRDEN(1'b0),
        .RXPHSLIPMONITOR(NLW_i_gtxe2_channel_RXPHSLIPMONITOR_UNCONNECTED[4:0]),
        .RXPMARESET(1'b0),
        .RXPOLARITY(1'b0),
        .RXPRBSCNTRESET(1'b0),
        .RXPRBSERR(NLW_i_gtxe2_channel_RXPRBSERR_UNCONNECTED),
        .RXPRBSSEL({1'b0,1'b0,1'b0}),
        .RXQPIEN(1'b0),
        .RXQPISENN(NLW_i_gtxe2_channel_RXQPISENN_UNCONNECTED),
        .RXQPISENP(NLW_i_gtxe2_channel_RXQPISENP_UNCONNECTED),
        .RXRATE(rx_rate_m2),
        .RXRATEDONE(NLW_i_gtxe2_channel_RXRATEDONE_UNCONNECTED),
        .RXRESETDONE(rx_rst_done_s),
        .RXSLIDE(1'b0),
        .RXSTARTOFSEQ(NLW_i_gtxe2_channel_RXSTARTOFSEQ_UNCONNECTED),
        .RXSTATUS(NLW_i_gtxe2_channel_RXSTATUS_UNCONNECTED[2:0]),
        .RXSYSCLKSEL(up_rx_sys_clk_sel_2),
        .RXUSERRDY(up_rx_user_ready_2),
        .RXUSRCLK(rx_clk_2),
        .RXUSRCLK2(rx_clk_2),
        .RXVALID(NLW_i_gtxe2_channel_RXVALID_UNCONNECTED),
        .SETERRSTATUS(1'b0),
        .TSTIN({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .TSTOUT(NLW_i_gtxe2_channel_TSTOUT_UNCONNECTED[9:0]),
        .TX8B10BBYPASS({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .TX8B10BEN(1'b1),
        .TXBUFDIFFCTRL({1'b1,1'b0,1'b0}),
        .TXBUFSTATUS(NLW_i_gtxe2_channel_TXBUFSTATUS_UNCONNECTED[1:0]),
        .TXCHARDISPMODE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .TXCHARDISPVAL({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .TXCHARISK({1'b0,1'b0,1'b0,1'b0,tx_charisk_2}),
        .TXCOMFINISH(NLW_i_gtxe2_channel_TXCOMFINISH_UNCONNECTED),
        .TXCOMINIT(1'b0),
        .TXCOMSAS(1'b0),
        .TXCOMWAKE(1'b0),
        .TXDATA({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,tx_data_2}),
        .TXDEEMPH(1'b0),
        .TXDETECTRX(1'b0),
        .TXDIFFCTRL(up_tx_diffctrl_2),
        .TXDIFFPD(1'b0),
        .TXDLYBYPASS(1'b1),
        .TXDLYEN(1'b0),
        .TXDLYHOLD(1'b0),
        .TXDLYOVRDEN(1'b0),
        .TXDLYSRESET(1'b0),
        .TXDLYSRESETDONE(NLW_i_gtxe2_channel_TXDLYSRESETDONE_UNCONNECTED),
        .TXDLYUPDOWN(1'b0),
        .TXELECIDLE(1'b0),
        .TXGEARBOXREADY(NLW_i_gtxe2_channel_TXGEARBOXREADY_UNCONNECTED),
        .TXHEADER({1'b0,1'b0,1'b0}),
        .TXINHIBIT(1'b0),
        .TXMAINCURSOR({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .TXMARGIN({1'b0,1'b0,1'b0}),
        .TXOUTCLK(tx_out_clk_s),
        .TXOUTCLKFABRIC(NLW_i_gtxe2_channel_TXOUTCLKFABRIC_UNCONNECTED),
        .TXOUTCLKPCS(NLW_i_gtxe2_channel_TXOUTCLKPCS_UNCONNECTED),
        .TXOUTCLKSEL(up_tx_out_clk_sel_2),
        .TXPCSRESET(1'b0),
        .TXPD({1'b0,1'b0}),
        .TXPDELECIDLEMODE(1'b0),
        .TXPHALIGN(1'b0),
        .TXPHALIGNDONE(NLW_i_gtxe2_channel_TXPHALIGNDONE_UNCONNECTED),
        .TXPHALIGNEN(1'b0),
        .TXPHDLYPD(1'b0),
        .TXPHDLYRESET(1'b0),
        .TXPHDLYTSTCLK(1'b0),
        .TXPHINIT(1'b0),
        .TXPHINITDONE(NLW_i_gtxe2_channel_TXPHINITDONE_UNCONNECTED),
        .TXPHOVRDEN(1'b0),
        .TXPISOPD(1'b0),
        .TXPMARESET(1'b0),
        .TXPOLARITY(1'b0),
        .TXPOSTCURSOR(up_tx_postcursor_2),
        .TXPOSTCURSORINV(1'b0),
        .TXPRBSFORCEERR(1'b0),
        .TXPRBSSEL({1'b0,1'b0,1'b0}),
        .TXPRECURSOR(up_tx_precursor_2),
        .TXPRECURSORINV(1'b0),
        .TXQPIBIASEN(1'b0),
        .TXQPISENN(NLW_i_gtxe2_channel_TXQPISENN_UNCONNECTED),
        .TXQPISENP(NLW_i_gtxe2_channel_TXQPISENP_UNCONNECTED),
        .TXQPISTRONGPDOWN(1'b0),
        .TXQPIWEAKPUP(1'b0),
        .TXRATE(tx_rate_m2),
        .TXRATEDONE(NLW_i_gtxe2_channel_TXRATEDONE_UNCONNECTED),
        .TXRESETDONE(tx_rst_done_s),
        .TXSEQUENCE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .TXSTARTSEQ(1'b0),
        .TXSWING(1'b0),
        .TXSYSCLKSEL(up_tx_sys_clk_sel_2),
        .TXUSERRDY(up_tx_user_ready_2),
        .TXUSRCLK(tx_clk_2),
        .TXUSRCLK2(tx_clk_2));
  (* BOX_TYPE = "PRIMITIVE" *) 
  BUFG i_rx_bufg
       (.I(rx_out_clk_s),
        .O(rx_out_clk_2));
  (* BOX_TYPE = "PRIMITIVE" *) 
  BUFG i_tx_bufg
       (.I(tx_out_clk_s),
        .O(tx_out_clk_2));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m1_reg[0] 
       (.C(rx_clk_2),
        .CE(1'b1),
        .D(up_rx_rate_2[0]),
        .Q(rx_rate_m1[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m1_reg[1] 
       (.C(rx_clk_2),
        .CE(1'b1),
        .D(up_rx_rate_2[1]),
        .Q(rx_rate_m1[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m1_reg[2] 
       (.C(rx_clk_2),
        .CE(1'b1),
        .D(up_rx_rate_2[2]),
        .Q(rx_rate_m1[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m2_reg[0] 
       (.C(rx_clk_2),
        .CE(1'b1),
        .D(rx_rate_m1[0]),
        .Q(rx_rate_m2[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m2_reg[1] 
       (.C(rx_clk_2),
        .CE(1'b1),
        .D(rx_rate_m1[1]),
        .Q(rx_rate_m2[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \rx_rate_m2_reg[2] 
       (.C(rx_clk_2),
        .CE(1'b1),
        .D(rx_rate_m1[2]),
        .Q(rx_rate_m2[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m1_reg[0] 
       (.C(tx_clk_2),
        .CE(1'b1),
        .D(up_tx_rate_2[0]),
        .Q(tx_rate_m1[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m1_reg[1] 
       (.C(tx_clk_2),
        .CE(1'b1),
        .D(up_tx_rate_2[1]),
        .Q(tx_rate_m1[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m1_reg[2] 
       (.C(tx_clk_2),
        .CE(1'b1),
        .D(up_tx_rate_2[2]),
        .Q(tx_rate_m1[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m2_reg[0] 
       (.C(tx_clk_2),
        .CE(1'b1),
        .D(tx_rate_m1[0]),
        .Q(tx_rate_m2[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m2_reg[1] 
       (.C(tx_clk_2),
        .CE(1'b1),
        .D(tx_rate_m1[1]),
        .Q(tx_rate_m2[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  FDRE #(
    .INIT(1'b0)) 
    \tx_rate_m2_reg[2] 
       (.C(tx_clk_2),
        .CE(1'b1),
        .D(tx_rate_m1[2]),
        .Q(tx_rate_m2[2]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[0]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_2[0]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_2[0]),
        .I4(up_es_addr_2[0]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_addr_int[0]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[1]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_2[1]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_2[1]),
        .I4(up_es_addr_2[1]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_addr_int[1]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[2]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_2[2]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_2[2]),
        .I4(up_es_addr_2[2]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_addr_int[2]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[3]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_2[3]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_2[3]),
        .I4(up_es_addr_2[3]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_addr_int[3]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[4]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_2[4]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_2[4]),
        .I4(up_es_addr_2[4]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_addr_int[4]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[5]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_2[5]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_2[5]),
        .I4(up_es_addr_2[5]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_addr_int[5]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[6]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_2[6]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_2[6]),
        .I4(up_es_addr_2[6]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_addr_int[6]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[7]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_2[7]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_2[7]),
        .I4(up_es_addr_2[7]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_addr_int[7]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_addr_int[8]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_addr_2[8]),
        .I2(up_sel_int[0]),
        .I3(up_rx_addr_2[8]),
        .I4(up_es_addr_2[8]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_addr_int[8]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    \up_addr_int[8]_i_2__1 
       (.I0(up_rx_enb_2),
        .I1(up_tx_enb_2),
        .I2(up_es_enb_2),
        .I3(p_0_in),
        .O(up_sel_int[1]));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \up_addr_int[8]_i_3__1 
       (.I0(up_es_enb_2),
        .I1(p_0_in),
        .I2(up_rx_enb_2),
        .O(up_sel_int[0]));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \up_addr_int[8]_i_4__1 
       (.I0(up_es_enb_2),
        .I1(p_0_in),
        .O(\up_addr_int[8]_i_4__1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_addr_int[0]_i_1__1_n_0 ),
        .Q(up_addr_int[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_addr_int[1]_i_1__1_n_0 ),
        .Q(up_addr_int[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_addr_int[2]_i_1__1_n_0 ),
        .Q(up_addr_int[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_addr_int[3]_i_1__1_n_0 ),
        .Q(up_addr_int[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_addr_int[4]_i_1__1_n_0 ),
        .Q(up_addr_int[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_addr_int[5]_i_1__1_n_0 ),
        .Q(up_addr_int[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_addr_int[6]_i_1__1_n_0 ),
        .Q(up_addr_int[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_addr_int[7]_i_1__1_n_0 ),
        .Q(up_addr_int[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_addr_int[8]_i_1__1_n_0 ),
        .Q(up_addr_int[8]));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT4 #(
    .INIT(16'h0F0E)) 
    up_enb_int_i_1__1
       (.I0(up_tx_enb_2),
        .I1(up_rx_enb_2),
        .I2(p_0_in),
        .I3(up_es_enb_2),
        .O(up_enb_int1_out));
  FDCE #(
    .INIT(1'b0)) 
    up_enb_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(up_enb_int1_out),
        .Q(up_enb_int));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[0]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[0]),
        .O(p_0_in__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[10]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[10]),
        .O(p_0_in__0[10]));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[11]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[11]),
        .O(p_0_in__0[11]));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[12]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[12]),
        .O(p_0_in__0[12]));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[13]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[13]),
        .O(p_0_in__0[13]));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[14]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[14]),
        .O(p_0_in__0[14]));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[15]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[15]),
        .O(p_0_in__0[15]));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[1]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[1]),
        .O(p_0_in__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[2]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[2]),
        .O(p_0_in__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[3]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[3]),
        .O(p_0_in__0[3]));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[4]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[4]),
        .O(p_0_in__0[4]));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[5]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[5]),
        .O(p_0_in__0[5]));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[6]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[6]),
        .O(p_0_in__0[6]));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[7]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[7]),
        .O(p_0_in__0[7]));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[8]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[8]),
        .O(p_0_in__0[8]));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \up_es_rdata_int[9]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[9]),
        .O(p_0_in__0[9]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[0]),
        .Q(up_es_rdata_2[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[10] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[10]),
        .Q(up_es_rdata_2[10]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[11] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[11]),
        .Q(up_es_rdata_2[11]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[12] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[12]),
        .Q(up_es_rdata_2[12]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[13] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[13]),
        .Q(up_es_rdata_2[13]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[14] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[14]),
        .Q(up_es_rdata_2[14]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[15] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[15]),
        .Q(up_es_rdata_2[15]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[1]),
        .Q(up_es_rdata_2[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[2]),
        .Q(up_es_rdata_2[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[3]),
        .Q(up_es_rdata_2[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[4]),
        .Q(up_es_rdata_2[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[5]),
        .Q(up_es_rdata_2[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[6]),
        .Q(up_es_rdata_2[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[7]),
        .Q(up_es_rdata_2[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[8]),
        .Q(up_es_rdata_2[8]));
  FDCE #(
    .INIT(1'b0)) 
    \up_es_rdata_int_reg[9] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(p_0_in__0[9]),
        .Q(up_es_rdata_2[9]));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    up_es_ready_int_i_1__1
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_ready_s),
        .O(up_es_ready_int_i_1__1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    up_es_ready_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(up_es_ready_int_i_1__1_n_0),
        .Q(up_es_ready_2));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[0]_i_1__1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[0]),
        .O(\up_rx_rdata_int[0]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[10]_i_1__1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[10]),
        .O(\up_rx_rdata_int[10]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[11]_i_1__1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[11]),
        .O(\up_rx_rdata_int[11]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[12]_i_1__1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[12]),
        .O(\up_rx_rdata_int[12]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[13]_i_1__1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[13]),
        .O(\up_rx_rdata_int[13]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[14]_i_1__1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[14]),
        .O(\up_rx_rdata_int[14]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[15]_i_1__1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[15]),
        .O(\up_rx_rdata_int[15]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[1]_i_1__1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[1]),
        .O(\up_rx_rdata_int[1]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[2]_i_1__1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[2]),
        .O(\up_rx_rdata_int[2]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[3]_i_1__1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[3]),
        .O(\up_rx_rdata_int[3]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[4]_i_1__1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[4]),
        .O(\up_rx_rdata_int[4]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[5]_i_1__1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[5]),
        .O(\up_rx_rdata_int[5]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[6]_i_1__1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[6]),
        .O(\up_rx_rdata_int[6]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[7]_i_1__1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[7]),
        .O(\up_rx_rdata_int[7]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[8]_i_1__1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[8]),
        .O(\up_rx_rdata_int[8]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_rx_rdata_int[9]_i_1__1 
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_rdata_s[9]),
        .O(\up_rx_rdata_int[9]_i_1__1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[0]_i_1__1_n_0 ),
        .Q(up_rx_rdata_2[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[10] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[10]_i_1__1_n_0 ),
        .Q(up_rx_rdata_2[10]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[11] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[11]_i_1__1_n_0 ),
        .Q(up_rx_rdata_2[11]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[12] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[12]_i_1__1_n_0 ),
        .Q(up_rx_rdata_2[12]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[13] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[13]_i_1__1_n_0 ),
        .Q(up_rx_rdata_2[13]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[14] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[14]_i_1__1_n_0 ),
        .Q(up_rx_rdata_2[14]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[15] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[15]_i_1__1_n_0 ),
        .Q(up_rx_rdata_2[15]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[1]_i_1__1_n_0 ),
        .Q(up_rx_rdata_2[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[2]_i_1__1_n_0 ),
        .Q(up_rx_rdata_2[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[3]_i_1__1_n_0 ),
        .Q(up_rx_rdata_2[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[4]_i_1__1_n_0 ),
        .Q(up_rx_rdata_2[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[5]_i_1__1_n_0 ),
        .Q(up_rx_rdata_2[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[6]_i_1__1_n_0 ),
        .Q(up_rx_rdata_2[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[7]_i_1__1_n_0 ),
        .Q(up_rx_rdata_2[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[8]_i_1__1_n_0 ),
        .Q(up_rx_rdata_2[8]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rx_rdata_int_reg[9] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_rx_rdata_int[9]_i_1__1_n_0 ),
        .Q(up_rx_rdata_2[9]));
  LUT4 #(
    .INIT(16'h0800)) 
    up_rx_ready_int_i_1__1
       (.I0(p_0_in),
        .I1(\up_sel_int_reg_n_0_[0] ),
        .I2(\up_sel_int_reg_n_0_[1] ),
        .I3(up_ready_s),
        .O(up_rx_ready_int_i_1__1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    up_rx_ready_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(up_rx_ready_int_i_1__1_n_0),
        .Q(up_rx_ready_2));
  (* ASYNC_REG *) 
  FDCE #(
    .INIT(1'b0)) 
    up_rx_rst_done_m1_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(rx_rst_done_s),
        .Q(up_rx_rst_done_m1));
  (* ASYNC_REG *) 
  FDCE #(
    .INIT(1'b0)) 
    up_rx_rst_done_m2_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(up_rx_rst_done_m1),
        .Q(up_rx_rst_done_2));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT5 #(
    .INIT(32'h0F440044)) 
    \up_sel_int[0]_i_1__1 
       (.I0(up_es_enb_2),
        .I1(up_rx_enb_2),
        .I2(up_ready_s),
        .I3(p_0_in),
        .I4(\up_sel_int_reg_n_0_[0] ),
        .O(\up_sel_int[0]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'h00FF040400000404)) 
    \up_sel_int[1]_i_1__1 
       (.I0(up_rx_enb_2),
        .I1(up_tx_enb_2),
        .I2(up_es_enb_2),
        .I3(up_ready_s),
        .I4(p_0_in),
        .I5(\up_sel_int_reg_n_0_[1] ),
        .O(\up_sel_int[1]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT5 #(
    .INIT(32'h00FFFEFE)) 
    \up_sel_int[2]_i_1__1 
       (.I0(up_tx_enb_2),
        .I1(up_rx_enb_2),
        .I2(up_es_enb_2),
        .I3(up_ready_s),
        .I4(p_0_in),
        .O(\up_sel_int[2]_i_1__1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_sel_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_sel_int[0]_i_1__1_n_0 ),
        .Q(\up_sel_int_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \up_sel_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_sel_int[1]_i_1__1_n_0 ),
        .Q(\up_sel_int_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \up_sel_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_sel_int[2]_i_1__1_n_0 ),
        .Q(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[0]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[0]),
        .O(\up_tx_rdata_int[0]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[10]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[10]),
        .O(\up_tx_rdata_int[10]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[11]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[11]),
        .O(\up_tx_rdata_int[11]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[12]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[12]),
        .O(\up_tx_rdata_int[12]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[13]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[13]),
        .O(\up_tx_rdata_int[13]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[14]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[14]),
        .O(\up_tx_rdata_int[14]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[15]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[15]),
        .O(\up_tx_rdata_int[15]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[1]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[1]),
        .O(\up_tx_rdata_int[1]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[2]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[2]),
        .O(\up_tx_rdata_int[2]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[3]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[3]),
        .O(\up_tx_rdata_int[3]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[4]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[4]),
        .O(\up_tx_rdata_int[4]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[5]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[5]),
        .O(\up_tx_rdata_int[5]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[6]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[6]),
        .O(\up_tx_rdata_int[6]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[7]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[7]),
        .O(\up_tx_rdata_int[7]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[8]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[8]),
        .O(\up_tx_rdata_int[8]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \up_tx_rdata_int[9]_i_1__1 
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_rdata_s[9]),
        .O(\up_tx_rdata_int[9]_i_1__1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[0]_i_1__1_n_0 ),
        .Q(up_tx_rdata_2[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[10] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[10]_i_1__1_n_0 ),
        .Q(up_tx_rdata_2[10]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[11] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[11]_i_1__1_n_0 ),
        .Q(up_tx_rdata_2[11]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[12] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[12]_i_1__1_n_0 ),
        .Q(up_tx_rdata_2[12]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[13] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[13]_i_1__1_n_0 ),
        .Q(up_tx_rdata_2[13]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[14] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[14]_i_1__1_n_0 ),
        .Q(up_tx_rdata_2[14]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[15] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[15]_i_1__1_n_0 ),
        .Q(up_tx_rdata_2[15]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[1]_i_1__1_n_0 ),
        .Q(up_tx_rdata_2[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[2]_i_1__1_n_0 ),
        .Q(up_tx_rdata_2[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[3]_i_1__1_n_0 ),
        .Q(up_tx_rdata_2[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[4]_i_1__1_n_0 ),
        .Q(up_tx_rdata_2[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[5]_i_1__1_n_0 ),
        .Q(up_tx_rdata_2[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[6]_i_1__1_n_0 ),
        .Q(up_tx_rdata_2[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[7]_i_1__1_n_0 ),
        .Q(up_tx_rdata_2[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[8]_i_1__1_n_0 ),
        .Q(up_tx_rdata_2[8]));
  FDCE #(
    .INIT(1'b0)) 
    \up_tx_rdata_int_reg[9] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_tx_rdata_int[9]_i_1__1_n_0 ),
        .Q(up_tx_rdata_2[9]));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    up_tx_ready_int_i_1__1
       (.I0(\up_sel_int_reg_n_0_[1] ),
        .I1(p_0_in),
        .I2(\up_sel_int_reg_n_0_[0] ),
        .I3(up_ready_s),
        .O(up_tx_ready_int_i_1__1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    up_tx_ready_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(up_tx_ready_int_i_1__1_n_0),
        .Q(up_tx_ready_2));
  (* ASYNC_REG *) 
  FDCE #(
    .INIT(1'b0)) 
    up_tx_rst_done_m1_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(tx_rst_done_s),
        .Q(up_tx_rst_done_m1));
  (* ASYNC_REG *) 
  FDCE #(
    .INIT(1'b0)) 
    up_tx_rst_done_m2_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(up_tx_rst_done_m1),
        .Q(up_tx_rst_done_2));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[0]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_2[0]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_2[0]),
        .I4(up_es_wdata_2[0]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_wdata_int[0]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[10]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_2[10]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_2[10]),
        .I4(up_es_wdata_2[10]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_wdata_int[10]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[11]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_2[11]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_2[11]),
        .I4(up_es_wdata_2[11]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_wdata_int[11]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[12]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_2[12]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_2[12]),
        .I4(up_es_wdata_2[12]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_wdata_int[12]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[13]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_2[13]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_2[13]),
        .I4(up_es_wdata_2[13]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_wdata_int[13]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[14]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_2[14]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_2[14]),
        .I4(up_es_wdata_2[14]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_wdata_int[14]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[15]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_2[15]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_2[15]),
        .I4(up_es_wdata_2[15]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_wdata_int[15]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[1]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_2[1]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_2[1]),
        .I4(up_es_wdata_2[1]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_wdata_int[1]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[2]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_2[2]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_2[2]),
        .I4(up_es_wdata_2[2]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_wdata_int[2]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[3]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_2[3]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_2[3]),
        .I4(up_es_wdata_2[3]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_wdata_int[3]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[4]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_2[4]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_2[4]),
        .I4(up_es_wdata_2[4]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_wdata_int[4]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[5]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_2[5]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_2[5]),
        .I4(up_es_wdata_2[5]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_wdata_int[5]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[6]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_2[6]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_2[6]),
        .I4(up_es_wdata_2[6]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_wdata_int[6]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[7]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_2[7]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_2[7]),
        .I4(up_es_wdata_2[7]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_wdata_int[7]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[8]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_2[8]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_2[8]),
        .I4(up_es_wdata_2[8]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_wdata_int[8]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \up_wdata_int[9]_i_1__1 
       (.I0(up_sel_int[1]),
        .I1(up_tx_wdata_2[9]),
        .I2(up_sel_int[0]),
        .I3(up_rx_wdata_2[9]),
        .I4(up_es_wdata_2[9]),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(\up_wdata_int[9]_i_1__1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[0]_i_1__1_n_0 ),
        .Q(up_wdata_int[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[10] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[10]_i_1__1_n_0 ),
        .Q(up_wdata_int[10]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[11] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[11]_i_1__1_n_0 ),
        .Q(up_wdata_int[11]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[12] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[12]_i_1__1_n_0 ),
        .Q(up_wdata_int[12]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[13] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[13]_i_1__1_n_0 ),
        .Q(up_wdata_int[13]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[14] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[14]_i_1__1_n_0 ),
        .Q(up_wdata_int[14]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[15] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[15]_i_1__1_n_0 ),
        .Q(up_wdata_int[15]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[1]_i_1__1_n_0 ),
        .Q(up_wdata_int[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[2]_i_1__1_n_0 ),
        .Q(up_wdata_int[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[3]_i_1__1_n_0 ),
        .Q(up_wdata_int[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[4]_i_1__1_n_0 ),
        .Q(up_wdata_int[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[5]_i_1__1_n_0 ),
        .Q(up_wdata_int[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[6]_i_1__1_n_0 ),
        .Q(up_wdata_int[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[7]_i_1__1_n_0 ),
        .Q(up_wdata_int[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[8]_i_1__1_n_0 ),
        .Q(up_wdata_int[8]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[9] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(\up_wdata_int[9]_i_1__1_n_0 ),
        .Q(up_wdata_int[9]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    up_wr_int_i_1__2
       (.I0(up_sel_int[1]),
        .I1(up_tx_wr_2),
        .I2(up_sel_int[0]),
        .I3(up_rx_wr_2),
        .I4(up_es_wr_2),
        .I5(\up_addr_int[8]_i_4__1_n_0 ),
        .O(up_wr_int2_out));
  FDCE #(
    .INIT(1'b0)) 
    up_wr_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(up_wr_int_reg_0),
        .D(up_wr_int2_out),
        .Q(up_wr_int));
endmodule

module util_adxcvr_0_util_adxcvr_xcm
   (qpll2ch_locked,
    qpll2ch_clk,
    qpll2ch_ref_clk,
    up_cm_rdata_0,
    up_cm_ready_0,
    up_cm_enb_0,
    up_cm_addr_0,
    up_cm_wdata_0,
    up_clk,
    qpll_ref_clk_0,
    up_qpll_rst_0,
    \up_rdata_int_reg[15]_0 ,
    up_cm_wr_0);
  output qpll2ch_locked;
  output qpll2ch_clk;
  output qpll2ch_ref_clk;
  output [15:0]up_cm_rdata_0;
  output up_cm_ready_0;
  input up_cm_enb_0;
  input [7:0]up_cm_addr_0;
  input [15:0]up_cm_wdata_0;
  input up_clk;
  input qpll_ref_clk_0;
  input up_qpll_rst_0;
  input \up_rdata_int_reg[15]_0 ;
  input up_cm_wr_0;

  wire qpll2ch_clk;
  wire qpll2ch_locked;
  wire qpll2ch_ref_clk;
  wire qpll_ref_clk_0;
  wire [7:0]up_addr_int;
  wire \up_addr_int[0]_i_1__3_n_0 ;
  wire \up_addr_int[1]_i_1__3_n_0 ;
  wire \up_addr_int[2]_i_1__3_n_0 ;
  wire \up_addr_int[3]_i_1__3_n_0 ;
  wire \up_addr_int[4]_i_1__3_n_0 ;
  wire \up_addr_int[5]_i_1__3_n_0 ;
  wire \up_addr_int[6]_i_1__3_n_0 ;
  wire \up_addr_int[7]_i_1__3_n_0 ;
  wire up_clk;
  wire [7:0]up_cm_addr_0;
  wire up_cm_enb_0;
  wire [15:0]up_cm_rdata_0;
  wire up_cm_ready_0;
  wire [15:0]up_cm_wdata_0;
  wire up_cm_wr_0;
  wire up_enb_int;
  wire up_qpll_rst_0;
  wire \up_rdata_int[0]_i_1_n_0 ;
  wire \up_rdata_int[10]_i_1_n_0 ;
  wire \up_rdata_int[11]_i_1_n_0 ;
  wire \up_rdata_int[12]_i_1_n_0 ;
  wire \up_rdata_int[13]_i_1_n_0 ;
  wire \up_rdata_int[14]_i_1_n_0 ;
  wire \up_rdata_int[15]_i_1_n_0 ;
  wire \up_rdata_int[1]_i_1_n_0 ;
  wire \up_rdata_int[2]_i_1_n_0 ;
  wire \up_rdata_int[3]_i_1_n_0 ;
  wire \up_rdata_int[4]_i_1_n_0 ;
  wire \up_rdata_int[5]_i_1_n_0 ;
  wire \up_rdata_int[6]_i_1_n_0 ;
  wire \up_rdata_int[7]_i_1_n_0 ;
  wire \up_rdata_int[8]_i_1_n_0 ;
  wire \up_rdata_int[9]_i_1_n_0 ;
  wire \up_rdata_int_reg[15]_0 ;
  wire [15:0]up_rdata_s;
  wire up_ready_int;
  wire up_ready_s;
  wire up_sel_int;
  wire up_sel_int_i_1_n_0;
  wire [15:0]up_wdata_int;
  wire \up_wdata_int[0]_i_1__3_n_0 ;
  wire \up_wdata_int[10]_i_1__3_n_0 ;
  wire \up_wdata_int[11]_i_1__3_n_0 ;
  wire \up_wdata_int[12]_i_1__3_n_0 ;
  wire \up_wdata_int[13]_i_1__3_n_0 ;
  wire \up_wdata_int[14]_i_1__3_n_0 ;
  wire \up_wdata_int[15]_i_1__3_n_0 ;
  wire \up_wdata_int[1]_i_1__3_n_0 ;
  wire \up_wdata_int[2]_i_1__3_n_0 ;
  wire \up_wdata_int[3]_i_1__3_n_0 ;
  wire \up_wdata_int[4]_i_1__3_n_0 ;
  wire \up_wdata_int[5]_i_1__3_n_0 ;
  wire \up_wdata_int[6]_i_1__3_n_0 ;
  wire \up_wdata_int[7]_i_1__3_n_0 ;
  wire \up_wdata_int[8]_i_1__3_n_0 ;
  wire \up_wdata_int[9]_i_1__3_n_0 ;
  wire up_wr_int;
  wire up_wr_int_i_1_n_0;
  wire NLW_i_gtxe2_common_QPLLFBCLKLOST_UNCONNECTED;
  wire NLW_i_gtxe2_common_QPLLREFCLKLOST_UNCONNECTED;
  wire NLW_i_gtxe2_common_REFCLKOUTMONITOR_UNCONNECTED;
  wire [7:0]NLW_i_gtxe2_common_QPLLDMONITOR_UNCONNECTED;

  (* BOX_TYPE = "PRIMITIVE" *) 
  GTXE2_COMMON #(
    .BIAS_CFG(64'h0000040000001000),
    .COMMON_CFG(32'h00000000),
    .IS_DRPCLK_INVERTED(1'b0),
    .IS_GTGREFCLK_INVERTED(1'b0),
    .IS_QPLLLOCKDETCLK_INVERTED(1'b0),
    .QPLL_CFG(27'h06801C1),
    .QPLL_CLKOUT_CFG(4'b0000),
    .QPLL_COARSE_FREQ_OVRD(6'b010000),
    .QPLL_COARSE_FREQ_OVRD_EN(1'b0),
    .QPLL_CP(10'b0000011111),
    .QPLL_CP_MONITOR_EN(1'b0),
    .QPLL_DMONITOR_SEL(1'b0),
    .QPLL_FBDIV(10'b0000110000),
    .QPLL_FBDIV_MONITOR_EN(1'b0),
    .QPLL_FBDIV_RATIO(1'b1),
    .QPLL_INIT_CFG(24'h000006),
    .QPLL_LOCK_CFG(16'h21E8),
    .QPLL_LPF(4'b1111),
    .QPLL_REFCLK_DIV(1),
    .SIM_QPLLREFCLK_SEL(3'b001),
    .SIM_RESET_SPEEDUP("TRUE"),
    .SIM_VERSION("4.0")) 
    i_gtxe2_common
       (.BGBYPASSB(1'b1),
        .BGMONITORENB(1'b1),
        .BGPDB(1'b1),
        .BGRCALOVRD({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DRPADDR(up_addr_int),
        .DRPCLK(up_clk),
        .DRPDI(up_wdata_int),
        .DRPDO(up_rdata_s),
        .DRPEN(up_enb_int),
        .DRPRDY(up_ready_s),
        .DRPWE(up_wr_int),
        .GTGREFCLK(1'b0),
        .GTNORTHREFCLK0(1'b0),
        .GTNORTHREFCLK1(1'b0),
        .GTREFCLK0(qpll_ref_clk_0),
        .GTREFCLK1(1'b0),
        .GTSOUTHREFCLK0(1'b0),
        .GTSOUTHREFCLK1(1'b0),
        .PMARSVD({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .QPLLDMONITOR(NLW_i_gtxe2_common_QPLLDMONITOR_UNCONNECTED[7:0]),
        .QPLLFBCLKLOST(NLW_i_gtxe2_common_QPLLFBCLKLOST_UNCONNECTED),
        .QPLLLOCK(qpll2ch_locked),
        .QPLLLOCKDETCLK(up_clk),
        .QPLLLOCKEN(1'b1),
        .QPLLOUTCLK(qpll2ch_clk),
        .QPLLOUTREFCLK(qpll2ch_ref_clk),
        .QPLLOUTRESET(1'b0),
        .QPLLPD(1'b0),
        .QPLLREFCLKLOST(NLW_i_gtxe2_common_QPLLREFCLKLOST_UNCONNECTED),
        .QPLLREFCLKSEL({1'b0,1'b0,1'b1}),
        .QPLLRESET(up_qpll_rst_0),
        .QPLLRSVD1({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .QPLLRSVD2({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .RCALENB(1'b1),
        .REFCLKOUTMONITOR(NLW_i_gtxe2_common_REFCLKOUTMONITOR_UNCONNECTED));
  (* SOFT_HLUTNM = "soft_lutpair121" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_addr_int[0]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_addr_0[0]),
        .O(\up_addr_int[0]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair121" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_addr_int[1]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_addr_0[1]),
        .O(\up_addr_int[1]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair122" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_addr_int[2]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_addr_0[2]),
        .O(\up_addr_int[2]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair122" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_addr_int[3]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_addr_0[3]),
        .O(\up_addr_int[3]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair123" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_addr_int[4]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_addr_0[4]),
        .O(\up_addr_int[4]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair123" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_addr_int[5]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_addr_0[5]),
        .O(\up_addr_int[5]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair124" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_addr_int[6]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_addr_0[6]),
        .O(\up_addr_int[6]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair124" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_addr_int[7]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_addr_0[7]),
        .O(\up_addr_int[7]_i_1__3_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_addr_int[0]_i_1__3_n_0 ),
        .Q(up_addr_int[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_addr_int[1]_i_1__3_n_0 ),
        .Q(up_addr_int[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_addr_int[2]_i_1__3_n_0 ),
        .Q(up_addr_int[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_addr_int[3]_i_1__3_n_0 ),
        .Q(up_addr_int[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_addr_int[4]_i_1__3_n_0 ),
        .Q(up_addr_int[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_addr_int[5]_i_1__3_n_0 ),
        .Q(up_addr_int[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_addr_int[6]_i_1__3_n_0 ),
        .Q(up_addr_int[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_addr_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_addr_int[7]_i_1__3_n_0 ),
        .Q(up_addr_int[7]));
  FDCE #(
    .INIT(1'b0)) 
    up_enb_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(up_cm_enb_0),
        .Q(up_enb_int));
  (* SOFT_HLUTNM = "soft_lutpair113" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_rdata_int[0]_i_1 
       (.I0(up_sel_int),
        .I1(up_rdata_s[0]),
        .O(\up_rdata_int[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair118" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_rdata_int[10]_i_1 
       (.I0(up_sel_int),
        .I1(up_rdata_s[10]),
        .O(\up_rdata_int[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair118" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_rdata_int[11]_i_1 
       (.I0(up_sel_int),
        .I1(up_rdata_s[11]),
        .O(\up_rdata_int[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair119" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_rdata_int[12]_i_1 
       (.I0(up_sel_int),
        .I1(up_rdata_s[12]),
        .O(\up_rdata_int[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair119" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_rdata_int[13]_i_1 
       (.I0(up_sel_int),
        .I1(up_rdata_s[13]),
        .O(\up_rdata_int[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair120" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_rdata_int[14]_i_1 
       (.I0(up_sel_int),
        .I1(up_rdata_s[14]),
        .O(\up_rdata_int[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair120" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_rdata_int[15]_i_1 
       (.I0(up_sel_int),
        .I1(up_rdata_s[15]),
        .O(\up_rdata_int[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair113" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_rdata_int[1]_i_1 
       (.I0(up_sel_int),
        .I1(up_rdata_s[1]),
        .O(\up_rdata_int[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair114" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_rdata_int[2]_i_1 
       (.I0(up_sel_int),
        .I1(up_rdata_s[2]),
        .O(\up_rdata_int[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair114" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_rdata_int[3]_i_1 
       (.I0(up_sel_int),
        .I1(up_rdata_s[3]),
        .O(\up_rdata_int[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair115" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_rdata_int[4]_i_1 
       (.I0(up_sel_int),
        .I1(up_rdata_s[4]),
        .O(\up_rdata_int[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair115" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_rdata_int[5]_i_1 
       (.I0(up_sel_int),
        .I1(up_rdata_s[5]),
        .O(\up_rdata_int[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair116" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_rdata_int[6]_i_1 
       (.I0(up_sel_int),
        .I1(up_rdata_s[6]),
        .O(\up_rdata_int[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair116" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_rdata_int[7]_i_1 
       (.I0(up_sel_int),
        .I1(up_rdata_s[7]),
        .O(\up_rdata_int[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair117" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_rdata_int[8]_i_1 
       (.I0(up_sel_int),
        .I1(up_rdata_s[8]),
        .O(\up_rdata_int[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair117" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_rdata_int[9]_i_1 
       (.I0(up_sel_int),
        .I1(up_rdata_s[9]),
        .O(\up_rdata_int[9]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_rdata_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_rdata_int[0]_i_1_n_0 ),
        .Q(up_cm_rdata_0[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rdata_int_reg[10] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_rdata_int[10]_i_1_n_0 ),
        .Q(up_cm_rdata_0[10]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rdata_int_reg[11] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_rdata_int[11]_i_1_n_0 ),
        .Q(up_cm_rdata_0[11]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rdata_int_reg[12] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_rdata_int[12]_i_1_n_0 ),
        .Q(up_cm_rdata_0[12]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rdata_int_reg[13] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_rdata_int[13]_i_1_n_0 ),
        .Q(up_cm_rdata_0[13]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rdata_int_reg[14] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_rdata_int[14]_i_1_n_0 ),
        .Q(up_cm_rdata_0[14]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rdata_int_reg[15] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_rdata_int[15]_i_1_n_0 ),
        .Q(up_cm_rdata_0[15]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rdata_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_rdata_int[1]_i_1_n_0 ),
        .Q(up_cm_rdata_0[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rdata_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_rdata_int[2]_i_1_n_0 ),
        .Q(up_cm_rdata_0[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rdata_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_rdata_int[3]_i_1_n_0 ),
        .Q(up_cm_rdata_0[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rdata_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_rdata_int[4]_i_1_n_0 ),
        .Q(up_cm_rdata_0[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rdata_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_rdata_int[5]_i_1_n_0 ),
        .Q(up_cm_rdata_0[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rdata_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_rdata_int[6]_i_1_n_0 ),
        .Q(up_cm_rdata_0[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rdata_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_rdata_int[7]_i_1_n_0 ),
        .Q(up_cm_rdata_0[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rdata_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_rdata_int[8]_i_1_n_0 ),
        .Q(up_cm_rdata_0[8]));
  FDCE #(
    .INIT(1'b0)) 
    \up_rdata_int_reg[9] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_rdata_int[9]_i_1_n_0 ),
        .Q(up_cm_rdata_0[9]));
  (* SOFT_HLUTNM = "soft_lutpair112" *) 
  LUT2 #(
    .INIT(4'h8)) 
    up_ready_int_i_1
       (.I0(up_sel_int),
        .I1(up_ready_s),
        .O(up_ready_int));
  FDCE #(
    .INIT(1'b0)) 
    up_ready_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(up_ready_int),
        .Q(up_cm_ready_0));
  (* SOFT_HLUTNM = "soft_lutpair112" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    up_sel_int_i_1
       (.I0(up_cm_enb_0),
        .I1(up_ready_s),
        .I2(up_sel_int),
        .O(up_sel_int_i_1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    up_sel_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(up_sel_int_i_1_n_0),
        .Q(up_sel_int));
  (* SOFT_HLUTNM = "soft_lutpair125" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_wdata_int[0]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_wdata_0[0]),
        .O(\up_wdata_int[0]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair130" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_wdata_int[10]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_wdata_0[10]),
        .O(\up_wdata_int[10]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair130" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_wdata_int[11]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_wdata_0[11]),
        .O(\up_wdata_int[11]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair131" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_wdata_int[12]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_wdata_0[12]),
        .O(\up_wdata_int[12]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair131" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_wdata_int[13]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_wdata_0[13]),
        .O(\up_wdata_int[13]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair132" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_wdata_int[14]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_wdata_0[14]),
        .O(\up_wdata_int[14]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair132" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_wdata_int[15]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_wdata_0[15]),
        .O(\up_wdata_int[15]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair125" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_wdata_int[1]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_wdata_0[1]),
        .O(\up_wdata_int[1]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair126" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_wdata_int[2]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_wdata_0[2]),
        .O(\up_wdata_int[2]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair126" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_wdata_int[3]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_wdata_0[3]),
        .O(\up_wdata_int[3]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair127" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_wdata_int[4]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_wdata_0[4]),
        .O(\up_wdata_int[4]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair127" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_wdata_int[5]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_wdata_0[5]),
        .O(\up_wdata_int[5]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair128" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_wdata_int[6]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_wdata_0[6]),
        .O(\up_wdata_int[6]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair128" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_wdata_int[7]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_wdata_0[7]),
        .O(\up_wdata_int[7]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair129" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_wdata_int[8]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_wdata_0[8]),
        .O(\up_wdata_int[8]_i_1__3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair129" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \up_wdata_int[9]_i_1__3 
       (.I0(up_cm_enb_0),
        .I1(up_cm_wdata_0[9]),
        .O(\up_wdata_int[9]_i_1__3_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[0] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_wdata_int[0]_i_1__3_n_0 ),
        .Q(up_wdata_int[0]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[10] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_wdata_int[10]_i_1__3_n_0 ),
        .Q(up_wdata_int[10]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[11] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_wdata_int[11]_i_1__3_n_0 ),
        .Q(up_wdata_int[11]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[12] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_wdata_int[12]_i_1__3_n_0 ),
        .Q(up_wdata_int[12]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[13] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_wdata_int[13]_i_1__3_n_0 ),
        .Q(up_wdata_int[13]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[14] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_wdata_int[14]_i_1__3_n_0 ),
        .Q(up_wdata_int[14]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[15] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_wdata_int[15]_i_1__3_n_0 ),
        .Q(up_wdata_int[15]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[1] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_wdata_int[1]_i_1__3_n_0 ),
        .Q(up_wdata_int[1]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[2] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_wdata_int[2]_i_1__3_n_0 ),
        .Q(up_wdata_int[2]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[3] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_wdata_int[3]_i_1__3_n_0 ),
        .Q(up_wdata_int[3]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[4] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_wdata_int[4]_i_1__3_n_0 ),
        .Q(up_wdata_int[4]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[5] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_wdata_int[5]_i_1__3_n_0 ),
        .Q(up_wdata_int[5]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[6] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_wdata_int[6]_i_1__3_n_0 ),
        .Q(up_wdata_int[6]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[7] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_wdata_int[7]_i_1__3_n_0 ),
        .Q(up_wdata_int[7]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[8] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_wdata_int[8]_i_1__3_n_0 ),
        .Q(up_wdata_int[8]));
  FDCE #(
    .INIT(1'b0)) 
    \up_wdata_int_reg[9] 
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(\up_wdata_int[9]_i_1__3_n_0 ),
        .Q(up_wdata_int[9]));
  LUT2 #(
    .INIT(4'h8)) 
    up_wr_int_i_1
       (.I0(up_cm_enb_0),
        .I1(up_cm_wr_0),
        .O(up_wr_int_i_1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    up_wr_int_reg
       (.C(up_clk),
        .CE(1'b1),
        .CLR(\up_rdata_int_reg[15]_0 ),
        .D(up_wr_int_i_1_n_0),
        .Q(up_wr_int));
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
