-- Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
-- Date        : Sat Dec 24 22:17:59 2022
-- Host        : Leif-I7 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top util_adxcvr_0 -prefix
--               util_adxcvr_0_ util_adxcvr_0_sim_netlist.vhdl
-- Design      : util_adxcvr_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7k325tffg900-2
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity util_adxcvr_0_util_adxcvr_xch is
  port (
    rx_out_clk_3 : out STD_LOGIC;
    tx_out_clk_3 : out STD_LOGIC;
    tx_3_n : out STD_LOGIC;
    tx_3_p : out STD_LOGIC;
    rx_data_3 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_charisk_3 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_3 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_3 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    up_es_ready_3 : out STD_LOGIC;
    up_rstn_0 : out STD_LOGIC;
    up_rx_rst_done_3 : out STD_LOGIC;
    up_rx_ready_3 : out STD_LOGIC;
    up_tx_rst_done_3 : out STD_LOGIC;
    up_tx_ready_3 : out STD_LOGIC;
    up_rx_pll_locked_3 : out STD_LOGIC;
    up_tx_pll_locked_3 : out STD_LOGIC;
    up_es_rdata_3 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_3 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_3 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_clk : in STD_LOGIC;
    up_cpll_rst_3 : in STD_LOGIC;
    cpll_ref_clk_3 : in STD_LOGIC;
    up_rx_rst_3 : in STD_LOGIC;
    up_tx_rst_3 : in STD_LOGIC;
    rx_3_n : in STD_LOGIC;
    rx_3_p : in STD_LOGIC;
    qpll2ch_clk : in STD_LOGIC;
    qpll2ch_ref_clk : in STD_LOGIC;
    up_rx_lpm_dfe_n_3 : in STD_LOGIC;
    rx_calign_3 : in STD_LOGIC;
    up_rx_user_ready_3 : in STD_LOGIC;
    rx_clk_3 : in STD_LOGIC;
    up_tx_user_ready_3 : in STD_LOGIC;
    tx_clk_3 : in STD_LOGIC;
    up_rx_sys_clk_sel_3 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_sys_clk_sel_3 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_3 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_out_clk_sel_3 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_3 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    up_tx_postcursor_3 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_3 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    tx_data_3 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    tx_charisk_3 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    qpll2ch_locked : in STD_LOGIC;
    up_rstn : in STD_LOGIC;
    up_tx_enb_3 : in STD_LOGIC;
    up_rx_enb_3 : in STD_LOGIC;
    up_es_enb_3 : in STD_LOGIC;
    up_rx_rate_3 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_rate_3 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_wdata_3 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_wdata_3 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_wdata_3 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_addr_3 : in STD_LOGIC_VECTOR ( 8 downto 0 );
    up_rx_addr_3 : in STD_LOGIC_VECTOR ( 8 downto 0 );
    up_es_addr_3 : in STD_LOGIC_VECTOR ( 8 downto 0 );
    up_tx_wr_3 : in STD_LOGIC;
    up_rx_wr_3 : in STD_LOGIC;
    up_es_wr_3 : in STD_LOGIC
  );
end util_adxcvr_0_util_adxcvr_xch;

architecture STRUCTURE of util_adxcvr_0_util_adxcvr_xch is
  signal cpll_locked_s : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal \p_0_in__0\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal rx_out_clk_s : STD_LOGIC;
  signal rx_rate_m1 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal rx_rate_m2 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal rx_rst_done_s : STD_LOGIC;
  signal tx_out_clk_s : STD_LOGIC;
  signal tx_rate_m1 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal tx_rate_m2 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal tx_rst_done_s : STD_LOGIC;
  signal up_addr_int : STD_LOGIC_VECTOR ( 8 downto 0 );
  signal \up_addr_int[0]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_addr_int[1]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_addr_int[2]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_addr_int[3]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_addr_int[4]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_addr_int[5]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_addr_int[6]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_addr_int[7]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_addr_int[8]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_addr_int[8]_i_4__2_n_0\ : STD_LOGIC;
  signal up_enb_int : STD_LOGIC;
  signal up_enb_int1_out : STD_LOGIC;
  signal \up_es_ready_int_i_1__2_n_0\ : STD_LOGIC;
  signal up_rdata_s : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal up_ready_s : STD_LOGIC;
  signal \^up_rstn_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[0]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[10]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[11]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[12]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[13]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[14]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[15]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[1]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[2]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[3]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[4]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[5]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[6]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[7]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[8]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[9]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_rx_ready_int_i_1__2_n_0\ : STD_LOGIC;
  signal up_rx_rst_done_m1 : STD_LOGIC;
  signal up_sel_int : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \up_sel_int[0]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_sel_int[1]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_sel_int[2]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_sel_int_reg_n_0_[0]\ : STD_LOGIC;
  signal \up_sel_int_reg_n_0_[1]\ : STD_LOGIC;
  signal \up_tx_rdata_int[0]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[10]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[11]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[12]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[13]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[14]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[15]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[1]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[2]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[3]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[4]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[5]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[6]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[7]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[8]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[9]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_tx_ready_int_i_1__2_n_0\ : STD_LOGIC;
  signal up_tx_rst_done_m1 : STD_LOGIC;
  signal up_wdata_int : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \up_wdata_int[0]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_wdata_int[10]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_wdata_int[11]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_wdata_int[12]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_wdata_int[13]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_wdata_int[14]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_wdata_int[15]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_wdata_int[1]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_wdata_int[2]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_wdata_int[3]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_wdata_int[4]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_wdata_int[5]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_wdata_int[6]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_wdata_int[7]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_wdata_int[8]_i_1__2_n_0\ : STD_LOGIC;
  signal \up_wdata_int[9]_i_1__2_n_0\ : STD_LOGIC;
  signal up_wr_int : STD_LOGIC;
  signal up_wr_int2_out : STD_LOGIC;
  signal NLW_i_gtxe2_channel_CPLLFBCLKLOST_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_CPLLREFCLKLOST_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_EYESCANDATAERROR_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_GTREFCLKMONITOR_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_PHYSTATUS_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXBYTEISALIGNED_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXBYTEREALIGN_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCDRLOCK_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCHANBONDSEQ_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCHANISALIGNED_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCHANREALIGN_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCOMINITDET_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCOMMADET_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCOMSASDET_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCOMWAKEDET_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXDATAVALID_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXDLYSRESETDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXELECIDLE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXHEADERVALID_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXOUTCLKFABRIC_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXOUTCLKPCS_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXPHALIGNDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXPRBSERR_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXQPISENN_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXQPISENP_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXRATEDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXSTARTOFSEQ_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXVALID_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXCOMFINISH_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXDLYSRESETDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXGEARBOXREADY_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXOUTCLKFABRIC_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXOUTCLKPCS_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXPHALIGNDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXPHINITDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXQPISENN_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXQPISENP_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXRATEDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_DMONITOROUT_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_i_gtxe2_channel_PCSRSVDOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_i_gtxe2_channel_RXBUFSTATUS_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_i_gtxe2_channel_RXCHARISCOMMA_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_i_gtxe2_channel_RXCHARISK_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal NLW_i_gtxe2_channel_RXCHBONDO_UNCONNECTED : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal NLW_i_gtxe2_channel_RXCLKCORCNT_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_i_gtxe2_channel_RXDATA_UNCONNECTED : STD_LOGIC_VECTOR ( 63 downto 32 );
  signal NLW_i_gtxe2_channel_RXDISPERR_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal NLW_i_gtxe2_channel_RXHEADER_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_i_gtxe2_channel_RXMONITOROUT_UNCONNECTED : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal NLW_i_gtxe2_channel_RXNOTINTABLE_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal NLW_i_gtxe2_channel_RXPHMONITOR_UNCONNECTED : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal NLW_i_gtxe2_channel_RXPHSLIPMONITOR_UNCONNECTED : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal NLW_i_gtxe2_channel_RXSTATUS_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_i_gtxe2_channel_TSTOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal NLW_i_gtxe2_channel_TXBUFSTATUS_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute BOX_TYPE : string;
  attribute BOX_TYPE of i_gtxe2_channel : label is "PRIMITIVE";
  attribute BOX_TYPE of i_rx_bufg : label is "PRIMITIVE";
  attribute BOX_TYPE of i_tx_bufg : label is "PRIMITIVE";
  attribute ASYNC_REG : boolean;
  attribute ASYNC_REG of \rx_rate_m1_reg[0]\ : label is std.standard.true;
  attribute ASYNC_REG of \rx_rate_m1_reg[1]\ : label is std.standard.true;
  attribute ASYNC_REG of \rx_rate_m1_reg[2]\ : label is std.standard.true;
  attribute ASYNC_REG of \rx_rate_m2_reg[0]\ : label is std.standard.true;
  attribute ASYNC_REG of \rx_rate_m2_reg[1]\ : label is std.standard.true;
  attribute ASYNC_REG of \rx_rate_m2_reg[2]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m1_reg[0]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m1_reg[1]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m1_reg[2]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m2_reg[0]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m2_reg[1]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m2_reg[2]\ : label is std.standard.true;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \up_addr_int[8]_i_2__2\ : label is "soft_lutpair88";
  attribute SOFT_HLUTNM of \up_addr_int[8]_i_3__2\ : label is "soft_lutpair85";
  attribute SOFT_HLUTNM of \up_addr_int[8]_i_4__2\ : label is "soft_lutpair88";
  attribute SOFT_HLUTNM of \up_enb_int_i_1__2\ : label is "soft_lutpair84";
  attribute SOFT_HLUTNM of \up_es_rdata_int[0]_i_1__2\ : label is "soft_lutpair89";
  attribute SOFT_HLUTNM of \up_es_rdata_int[10]_i_1__2\ : label is "soft_lutpair97";
  attribute SOFT_HLUTNM of \up_es_rdata_int[11]_i_1__2\ : label is "soft_lutpair98";
  attribute SOFT_HLUTNM of \up_es_rdata_int[12]_i_1__2\ : label is "soft_lutpair99";
  attribute SOFT_HLUTNM of \up_es_rdata_int[13]_i_1__2\ : label is "soft_lutpair100";
  attribute SOFT_HLUTNM of \up_es_rdata_int[14]_i_1__2\ : label is "soft_lutpair101";
  attribute SOFT_HLUTNM of \up_es_rdata_int[15]_i_1__2\ : label is "soft_lutpair102";
  attribute SOFT_HLUTNM of \up_es_rdata_int[1]_i_1__2\ : label is "soft_lutpair90";
  attribute SOFT_HLUTNM of \up_es_rdata_int[2]_i_1__2\ : label is "soft_lutpair91";
  attribute SOFT_HLUTNM of \up_es_rdata_int[3]_i_1__2\ : label is "soft_lutpair92";
  attribute SOFT_HLUTNM of \up_es_rdata_int[4]_i_1__2\ : label is "soft_lutpair93";
  attribute SOFT_HLUTNM of \up_es_rdata_int[5]_i_1__2\ : label is "soft_lutpair94";
  attribute SOFT_HLUTNM of \up_es_rdata_int[6]_i_1__2\ : label is "soft_lutpair95";
  attribute SOFT_HLUTNM of \up_es_rdata_int[7]_i_1__2\ : label is "soft_lutpair87";
  attribute SOFT_HLUTNM of \up_es_rdata_int[8]_i_1__2\ : label is "soft_lutpair86";
  attribute SOFT_HLUTNM of \up_es_rdata_int[9]_i_1__2\ : label is "soft_lutpair96";
  attribute SOFT_HLUTNM of \up_es_ready_int_i_1__2\ : label is "soft_lutpair103";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[0]_i_1__2\ : label is "soft_lutpair104";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[10]_i_1__2\ : label is "soft_lutpair110";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[11]_i_1__2\ : label is "soft_lutpair108";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[12]_i_1__2\ : label is "soft_lutpair109";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[13]_i_1__2\ : label is "soft_lutpair110";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[14]_i_1__2\ : label is "soft_lutpair111";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[15]_i_1__2\ : label is "soft_lutpair111";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[1]_i_1__2\ : label is "soft_lutpair105";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[2]_i_1__2\ : label is "soft_lutpair106";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[3]_i_1__2\ : label is "soft_lutpair106";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[4]_i_1__2\ : label is "soft_lutpair104";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[5]_i_1__2\ : label is "soft_lutpair105";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[6]_i_1__2\ : label is "soft_lutpair107";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[7]_i_1__2\ : label is "soft_lutpair107";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[8]_i_1__2\ : label is "soft_lutpair108";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[9]_i_1__2\ : label is "soft_lutpair109";
  attribute ASYNC_REG of up_rx_rst_done_m1_reg : label is std.standard.true;
  attribute ASYNC_REG of up_rx_rst_done_m2_reg : label is std.standard.true;
  attribute SOFT_HLUTNM of \up_sel_int[0]_i_1__2\ : label is "soft_lutpair85";
  attribute SOFT_HLUTNM of \up_sel_int[2]_i_1__2\ : label is "soft_lutpair84";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[0]_i_1__2\ : label is "soft_lutpair89";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[10]_i_1__2\ : label is "soft_lutpair97";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[11]_i_1__2\ : label is "soft_lutpair98";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[12]_i_1__2\ : label is "soft_lutpair99";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[13]_i_1__2\ : label is "soft_lutpair100";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[14]_i_1__2\ : label is "soft_lutpair101";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[15]_i_1__2\ : label is "soft_lutpair102";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[1]_i_1__2\ : label is "soft_lutpair90";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[2]_i_1__2\ : label is "soft_lutpair91";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[3]_i_1__2\ : label is "soft_lutpair92";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[4]_i_1__2\ : label is "soft_lutpair93";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[5]_i_1__2\ : label is "soft_lutpair94";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[6]_i_1__2\ : label is "soft_lutpair95";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[7]_i_1__2\ : label is "soft_lutpair87";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[8]_i_1__2\ : label is "soft_lutpair86";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[9]_i_1__2\ : label is "soft_lutpair96";
  attribute SOFT_HLUTNM of \up_tx_ready_int_i_1__2\ : label is "soft_lutpair103";
  attribute ASYNC_REG of up_tx_rst_done_m1_reg : label is std.standard.true;
  attribute ASYNC_REG of up_tx_rst_done_m2_reg : label is std.standard.true;
begin
  up_rstn_0 <= \^up_rstn_0\;
\/i_\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => up_rx_sys_clk_sel_3(0),
      I1 => qpll2ch_locked,
      I2 => up_rx_sys_clk_sel_3(1),
      I3 => cpll_locked_s,
      O => up_rx_pll_locked_3
    );
\/i___0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => up_tx_sys_clk_sel_3(0),
      I1 => qpll2ch_locked,
      I2 => up_tx_sys_clk_sel_3(1),
      I3 => cpll_locked_s,
      O => up_tx_pll_locked_3
    );
i_gtxe2_channel: unisim.vcomponents.GTXE2_CHANNEL
    generic map(
      ALIGN_COMMA_DOUBLE => "FALSE",
      ALIGN_COMMA_ENABLE => B"1111111111",
      ALIGN_COMMA_WORD => 4,
      ALIGN_MCOMMA_DET => "TRUE",
      ALIGN_MCOMMA_VALUE => B"1010000011",
      ALIGN_PCOMMA_DET => "TRUE",
      ALIGN_PCOMMA_VALUE => B"0101111100",
      CBCC_DATA_SOURCE_SEL => "DECODED",
      CHAN_BOND_KEEP_ALIGN => "FALSE",
      CHAN_BOND_MAX_SKEW => 1,
      CHAN_BOND_SEQ_1_1 => B"0000000000",
      CHAN_BOND_SEQ_1_2 => B"0000000000",
      CHAN_BOND_SEQ_1_3 => B"0000000000",
      CHAN_BOND_SEQ_1_4 => B"0000000000",
      CHAN_BOND_SEQ_1_ENABLE => B"1111",
      CHAN_BOND_SEQ_2_1 => B"0000000000",
      CHAN_BOND_SEQ_2_2 => B"0000000000",
      CHAN_BOND_SEQ_2_3 => B"0000000000",
      CHAN_BOND_SEQ_2_4 => B"0000000000",
      CHAN_BOND_SEQ_2_ENABLE => B"1111",
      CHAN_BOND_SEQ_2_USE => "FALSE",
      CHAN_BOND_SEQ_LEN => 1,
      CLK_CORRECT_USE => "FALSE",
      CLK_COR_KEEP_IDLE => "FALSE",
      CLK_COR_MAX_LAT => 12,
      CLK_COR_MIN_LAT => 8,
      CLK_COR_PRECEDENCE => "TRUE",
      CLK_COR_REPEAT_WAIT => 0,
      CLK_COR_SEQ_1_1 => B"0100000000",
      CLK_COR_SEQ_1_2 => B"0000000000",
      CLK_COR_SEQ_1_3 => B"0000000000",
      CLK_COR_SEQ_1_4 => B"0000000000",
      CLK_COR_SEQ_1_ENABLE => B"1111",
      CLK_COR_SEQ_2_1 => B"0100000000",
      CLK_COR_SEQ_2_2 => B"0000000000",
      CLK_COR_SEQ_2_3 => B"0000000000",
      CLK_COR_SEQ_2_4 => B"0000000000",
      CLK_COR_SEQ_2_ENABLE => B"1111",
      CLK_COR_SEQ_2_USE => "FALSE",
      CLK_COR_SEQ_LEN => 1,
      CPLL_CFG => X"BC07DC",
      CPLL_FBDIV => 2,
      CPLL_FBDIV_45 => 5,
      CPLL_INIT_CFG => X"00001E",
      CPLL_LOCK_CFG => X"01E8",
      CPLL_REFCLK_DIV => 1,
      DEC_MCOMMA_DETECT => "TRUE",
      DEC_PCOMMA_DETECT => "TRUE",
      DEC_VALID_COMMA_ONLY => "FALSE",
      DMONITOR_CFG => X"000A00",
      ES_CONTROL => B"000000",
      ES_ERRDET_EN => "TRUE",
      ES_EYE_SCAN_EN => "TRUE",
      ES_HORZ_OFFSET => X"000",
      ES_PMA_CFG => B"0000000000",
      ES_PRESCALE => B"00000",
      ES_QUALIFIER => X"00000000000000000000",
      ES_QUAL_MASK => X"FFFFFFFFFFFFFFFFFFFF",
      ES_SDATA_MASK => X"FFFFFFFFFF0000000000",
      ES_VERT_OFFSET => B"000000000",
      FTS_DESKEW_SEQ_ENABLE => B"1111",
      FTS_LANE_DESKEW_CFG => B"1111",
      FTS_LANE_DESKEW_EN => "FALSE",
      GEARBOX_MODE => B"000",
      IS_CPLLLOCKDETCLK_INVERTED => '0',
      IS_DRPCLK_INVERTED => '0',
      IS_GTGREFCLK_INVERTED => '0',
      IS_RXUSRCLK2_INVERTED => '0',
      IS_RXUSRCLK_INVERTED => '0',
      IS_TXPHDLYTSTCLK_INVERTED => '0',
      IS_TXUSRCLK2_INVERTED => '0',
      IS_TXUSRCLK_INVERTED => '0',
      OUTREFCLK_SEL_INV => B"11",
      PCS_PCIE_EN => "FALSE",
      PCS_RSVD_ATTR => X"000000000000",
      PD_TRANS_TIME_FROM_P2 => X"03C",
      PD_TRANS_TIME_NONE_P2 => X"3C",
      PD_TRANS_TIME_TO_P2 => X"64",
      PMA_RSV => X"001E7080",
      PMA_RSV2 => X"2070",
      PMA_RSV3 => B"00",
      PMA_RSV4 => X"00000000",
      RXBUFRESET_TIME => B"00001",
      RXBUF_ADDR_MODE => "FAST",
      RXBUF_EIDLE_HI_CNT => B"1000",
      RXBUF_EIDLE_LO_CNT => B"0000",
      RXBUF_EN => "TRUE",
      RXBUF_RESET_ON_CB_CHANGE => "TRUE",
      RXBUF_RESET_ON_COMMAALIGN => "FALSE",
      RXBUF_RESET_ON_EIDLE => "FALSE",
      RXBUF_RESET_ON_RATE_CHANGE => "TRUE",
      RXBUF_THRESH_OVFLW => 57,
      RXBUF_THRESH_OVRD => "TRUE",
      RXBUF_THRESH_UNDFLW => 3,
      RXCDRFREQRESET_TIME => B"00001",
      RXCDRPHRESET_TIME => B"00001",
      RXCDR_CFG => X"0B000023FF10400020",
      RXCDR_FR_RESET_ON_EIDLE => '0',
      RXCDR_HOLD_DURING_EIDLE => '0',
      RXCDR_LOCK_CFG => B"010101",
      RXCDR_PH_RESET_ON_EIDLE => '0',
      RXDFELPMRESET_TIME => B"0001111",
      RXDLY_CFG => X"001F",
      RXDLY_LCFG => X"030",
      RXDLY_TAP_CFG => X"0000",
      RXGEARBOX_EN => "FALSE",
      RXISCANRESET_TIME => B"00001",
      RXLPM_HF_CFG => B"00000011110000",
      RXLPM_LF_CFG => B"00000011110000",
      RXOOB_CFG => B"0000110",
      RXOUT_DIV => 1,
      RXPCSRESET_TIME => B"00001",
      RXPHDLY_CFG => X"084020",
      RXPH_CFG => X"000000",
      RXPH_MONITOR_SEL => B"00000",
      RXPMARESET_TIME => B"00011",
      RXPRBS_ERR_LOOPBACK => '0',
      RXSLIDE_AUTO_WAIT => 7,
      RXSLIDE_MODE => "OFF",
      RX_BIAS_CFG => B"000000000100",
      RX_BUFFER_CFG => B"000000",
      RX_CLK25_DIV => 20,
      RX_CLKMUX_PD => '1',
      RX_CM_SEL => B"11",
      RX_CM_TRIM => B"010",
      RX_DATA_WIDTH => 40,
      RX_DDI_SEL => B"000000",
      RX_DEBUG_CFG => B"000000000000",
      RX_DEFER_RESET_BUF_EN => "TRUE",
      RX_DFE_GAIN_CFG => X"020FEA",
      RX_DFE_H2_CFG => B"000000000000",
      RX_DFE_H3_CFG => B"000001000000",
      RX_DFE_H4_CFG => B"00011110000",
      RX_DFE_H5_CFG => B"00011100000",
      RX_DFE_KL_CFG => B"0000011111110",
      RX_DFE_KL_CFG2 => X"301148AC",
      RX_DFE_LPM_CFG => X"0104",
      RX_DFE_LPM_HOLD_DURING_EIDLE => '0',
      RX_DFE_UT_CFG => B"10001111000000000",
      RX_DFE_VP_CFG => B"00011111100000011",
      RX_DFE_XYD_CFG => B"0000000000000",
      RX_DISPERR_SEQ_MATCH => "TRUE",
      RX_INT_DATAWIDTH => 1,
      RX_OS_CFG => B"0000010000000",
      RX_SIG_VALID_DLY => 10,
      RX_XCLK_SEL => "RXREC",
      SAS_MAX_COM => 64,
      SAS_MIN_COM => 36,
      SATA_BURST_SEQ_LEN => B"0101",
      SATA_BURST_VAL => B"111",
      SATA_CPLL_CFG => "VCO_3000MHZ",
      SATA_EIDLE_VAL => B"111",
      SATA_MAX_BURST => 8,
      SATA_MAX_INIT => 21,
      SATA_MAX_WAKE => 7,
      SATA_MIN_BURST => 4,
      SATA_MIN_INIT => 12,
      SATA_MIN_WAKE => 4,
      SHOW_REALIGN_COMMA => "TRUE",
      SIM_CPLLREFCLK_SEL => B"001",
      SIM_RECEIVER_DETECT_PASS => "TRUE",
      SIM_RESET_SPEEDUP => "TRUE",
      SIM_TX_EIDLE_DRIVE_LEVEL => "X",
      SIM_VERSION => "4.0",
      TERM_RCAL_CFG => B"10000",
      TERM_RCAL_OVRD => '0',
      TRANS_TIME_RATE => X"0E",
      TST_RSV => X"00000000",
      TXBUF_EN => "TRUE",
      TXBUF_RESET_ON_RATE_CHANGE => "TRUE",
      TXDLY_CFG => X"001F",
      TXDLY_LCFG => X"030",
      TXDLY_TAP_CFG => X"0000",
      TXGEARBOX_EN => "FALSE",
      TXOUT_DIV => 1,
      TXPCSRESET_TIME => B"00001",
      TXPHDLY_CFG => X"084020",
      TXPH_CFG => X"0780",
      TXPH_MONITOR_SEL => B"00000",
      TXPMARESET_TIME => B"00001",
      TX_CLK25_DIV => 20,
      TX_CLKMUX_PD => '1',
      TX_DATA_WIDTH => 40,
      TX_DEEMPH0 => B"00000",
      TX_DEEMPH1 => B"00000",
      TX_DRIVE_MODE => "DIRECT",
      TX_EIDLE_ASSERT_DELAY => B"110",
      TX_EIDLE_DEASSERT_DELAY => B"100",
      TX_INT_DATAWIDTH => 1,
      TX_LOOPBACK_DRIVE_HIZ => "FALSE",
      TX_MAINCURSOR_SEL => '0',
      TX_MARGIN_FULL_0 => B"1001110",
      TX_MARGIN_FULL_1 => B"1001001",
      TX_MARGIN_FULL_2 => B"1000101",
      TX_MARGIN_FULL_3 => B"1000010",
      TX_MARGIN_FULL_4 => B"1000000",
      TX_MARGIN_LOW_0 => B"1000110",
      TX_MARGIN_LOW_1 => B"1000100",
      TX_MARGIN_LOW_2 => B"1000010",
      TX_MARGIN_LOW_3 => B"1000000",
      TX_MARGIN_LOW_4 => B"1000000",
      TX_PREDRIVER_MODE => '0',
      TX_QPI_STATUS_EN => '0',
      TX_RXDETECT_CFG => X"1832",
      TX_RXDETECT_REF => B"100",
      TX_XCLK_SEL => "TXOUT",
      UCODEER_CLR => '0'
    )
        port map (
      CFGRESET => '0',
      CLKRSVD(3 downto 0) => B"0000",
      CPLLFBCLKLOST => NLW_i_gtxe2_channel_CPLLFBCLKLOST_UNCONNECTED,
      CPLLLOCK => cpll_locked_s,
      CPLLLOCKDETCLK => up_clk,
      CPLLLOCKEN => '1',
      CPLLPD => '0',
      CPLLREFCLKLOST => NLW_i_gtxe2_channel_CPLLREFCLKLOST_UNCONNECTED,
      CPLLREFCLKSEL(2 downto 0) => B"001",
      CPLLRESET => up_cpll_rst_3,
      DMONITOROUT(7 downto 0) => NLW_i_gtxe2_channel_DMONITOROUT_UNCONNECTED(7 downto 0),
      DRPADDR(8 downto 0) => up_addr_int(8 downto 0),
      DRPCLK => up_clk,
      DRPDI(15 downto 0) => up_wdata_int(15 downto 0),
      DRPDO(15 downto 0) => up_rdata_s(15 downto 0),
      DRPEN => up_enb_int,
      DRPRDY => up_ready_s,
      DRPWE => up_wr_int,
      EYESCANDATAERROR => NLW_i_gtxe2_channel_EYESCANDATAERROR_UNCONNECTED,
      EYESCANMODE => '0',
      EYESCANRESET => '0',
      EYESCANTRIGGER => '0',
      GTGREFCLK => '0',
      GTNORTHREFCLK0 => '0',
      GTNORTHREFCLK1 => '0',
      GTREFCLK0 => cpll_ref_clk_3,
      GTREFCLK1 => '0',
      GTREFCLKMONITOR => NLW_i_gtxe2_channel_GTREFCLKMONITOR_UNCONNECTED,
      GTRESETSEL => '0',
      GTRSVD(15 downto 0) => B"0000000000000000",
      GTRXRESET => up_rx_rst_3,
      GTSOUTHREFCLK0 => '0',
      GTSOUTHREFCLK1 => '0',
      GTTXRESET => up_tx_rst_3,
      GTXRXN => rx_3_n,
      GTXRXP => rx_3_p,
      GTXTXN => tx_3_n,
      GTXTXP => tx_3_p,
      LOOPBACK(2 downto 0) => B"000",
      PCSRSVDIN(15 downto 0) => B"0000000000000000",
      PCSRSVDIN2(4 downto 0) => B"00000",
      PCSRSVDOUT(15 downto 0) => NLW_i_gtxe2_channel_PCSRSVDOUT_UNCONNECTED(15 downto 0),
      PHYSTATUS => NLW_i_gtxe2_channel_PHYSTATUS_UNCONNECTED,
      PMARSVDIN(4 downto 0) => B"00000",
      PMARSVDIN2(4 downto 0) => B"00000",
      QPLLCLK => qpll2ch_clk,
      QPLLREFCLK => qpll2ch_ref_clk,
      RESETOVRD => '0',
      RX8B10BEN => '1',
      RXBUFRESET => '0',
      RXBUFSTATUS(2 downto 0) => NLW_i_gtxe2_channel_RXBUFSTATUS_UNCONNECTED(2 downto 0),
      RXBYTEISALIGNED => NLW_i_gtxe2_channel_RXBYTEISALIGNED_UNCONNECTED,
      RXBYTEREALIGN => NLW_i_gtxe2_channel_RXBYTEREALIGN_UNCONNECTED,
      RXCDRFREQRESET => '0',
      RXCDRHOLD => '0',
      RXCDRLOCK => NLW_i_gtxe2_channel_RXCDRLOCK_UNCONNECTED,
      RXCDROVRDEN => '0',
      RXCDRRESET => '0',
      RXCDRRESETRSV => '0',
      RXCHANBONDSEQ => NLW_i_gtxe2_channel_RXCHANBONDSEQ_UNCONNECTED,
      RXCHANISALIGNED => NLW_i_gtxe2_channel_RXCHANISALIGNED_UNCONNECTED,
      RXCHANREALIGN => NLW_i_gtxe2_channel_RXCHANREALIGN_UNCONNECTED,
      RXCHARISCOMMA(7 downto 0) => NLW_i_gtxe2_channel_RXCHARISCOMMA_UNCONNECTED(7 downto 0),
      RXCHARISK(7 downto 4) => NLW_i_gtxe2_channel_RXCHARISK_UNCONNECTED(7 downto 4),
      RXCHARISK(3 downto 0) => rx_charisk_3(3 downto 0),
      RXCHBONDEN => '0',
      RXCHBONDI(4 downto 0) => B"00000",
      RXCHBONDLEVEL(2 downto 0) => B"000",
      RXCHBONDMASTER => '1',
      RXCHBONDO(4 downto 0) => NLW_i_gtxe2_channel_RXCHBONDO_UNCONNECTED(4 downto 0),
      RXCHBONDSLAVE => '0',
      RXCLKCORCNT(1 downto 0) => NLW_i_gtxe2_channel_RXCLKCORCNT_UNCONNECTED(1 downto 0),
      RXCOMINITDET => NLW_i_gtxe2_channel_RXCOMINITDET_UNCONNECTED,
      RXCOMMADET => NLW_i_gtxe2_channel_RXCOMMADET_UNCONNECTED,
      RXCOMMADETEN => '1',
      RXCOMSASDET => NLW_i_gtxe2_channel_RXCOMSASDET_UNCONNECTED,
      RXCOMWAKEDET => NLW_i_gtxe2_channel_RXCOMWAKEDET_UNCONNECTED,
      RXDATA(63 downto 32) => NLW_i_gtxe2_channel_RXDATA_UNCONNECTED(63 downto 32),
      RXDATA(31 downto 0) => rx_data_3(31 downto 0),
      RXDATAVALID => NLW_i_gtxe2_channel_RXDATAVALID_UNCONNECTED,
      RXDDIEN => '0',
      RXDFEAGCHOLD => '0',
      RXDFEAGCOVRDEN => '0',
      RXDFECM1EN => '0',
      RXDFELFHOLD => '0',
      RXDFELFOVRDEN => '0',
      RXDFELPMRESET => '0',
      RXDFETAP2HOLD => '0',
      RXDFETAP2OVRDEN => '0',
      RXDFETAP3HOLD => '0',
      RXDFETAP3OVRDEN => '0',
      RXDFETAP4HOLD => '0',
      RXDFETAP4OVRDEN => '0',
      RXDFETAP5HOLD => '0',
      RXDFETAP5OVRDEN => '0',
      RXDFEUTHOLD => '0',
      RXDFEUTOVRDEN => '0',
      RXDFEVPHOLD => '0',
      RXDFEVPOVRDEN => '0',
      RXDFEVSEN => '0',
      RXDFEXYDEN => '1',
      RXDFEXYDHOLD => '0',
      RXDFEXYDOVRDEN => '0',
      RXDISPERR(7 downto 4) => NLW_i_gtxe2_channel_RXDISPERR_UNCONNECTED(7 downto 4),
      RXDISPERR(3 downto 0) => rx_disperr_3(3 downto 0),
      RXDLYBYPASS => '1',
      RXDLYEN => '0',
      RXDLYOVRDEN => '0',
      RXDLYSRESET => '0',
      RXDLYSRESETDONE => NLW_i_gtxe2_channel_RXDLYSRESETDONE_UNCONNECTED,
      RXELECIDLE => NLW_i_gtxe2_channel_RXELECIDLE_UNCONNECTED,
      RXELECIDLEMODE(1 downto 0) => B"11",
      RXGEARBOXSLIP => '0',
      RXHEADER(2 downto 0) => NLW_i_gtxe2_channel_RXHEADER_UNCONNECTED(2 downto 0),
      RXHEADERVALID => NLW_i_gtxe2_channel_RXHEADERVALID_UNCONNECTED,
      RXLPMEN => up_rx_lpm_dfe_n_3,
      RXLPMHFHOLD => '0',
      RXLPMHFOVRDEN => '0',
      RXLPMLFHOLD => '0',
      RXLPMLFKLOVRDEN => '0',
      RXMCOMMAALIGNEN => rx_calign_3,
      RXMONITOROUT(6 downto 0) => NLW_i_gtxe2_channel_RXMONITOROUT_UNCONNECTED(6 downto 0),
      RXMONITORSEL(1 downto 0) => B"00",
      RXNOTINTABLE(7 downto 4) => NLW_i_gtxe2_channel_RXNOTINTABLE_UNCONNECTED(7 downto 4),
      RXNOTINTABLE(3 downto 0) => rx_notintable_3(3 downto 0),
      RXOOBRESET => '0',
      RXOSHOLD => '0',
      RXOSOVRDEN => '0',
      RXOUTCLK => rx_out_clk_s,
      RXOUTCLKFABRIC => NLW_i_gtxe2_channel_RXOUTCLKFABRIC_UNCONNECTED,
      RXOUTCLKPCS => NLW_i_gtxe2_channel_RXOUTCLKPCS_UNCONNECTED,
      RXOUTCLKSEL(2 downto 0) => up_rx_out_clk_sel_3(2 downto 0),
      RXPCOMMAALIGNEN => rx_calign_3,
      RXPCSRESET => '0',
      RXPD(1 downto 0) => B"00",
      RXPHALIGN => '0',
      RXPHALIGNDONE => NLW_i_gtxe2_channel_RXPHALIGNDONE_UNCONNECTED,
      RXPHALIGNEN => '0',
      RXPHDLYPD => '0',
      RXPHDLYRESET => '0',
      RXPHMONITOR(4 downto 0) => NLW_i_gtxe2_channel_RXPHMONITOR_UNCONNECTED(4 downto 0),
      RXPHOVRDEN => '0',
      RXPHSLIPMONITOR(4 downto 0) => NLW_i_gtxe2_channel_RXPHSLIPMONITOR_UNCONNECTED(4 downto 0),
      RXPMARESET => '0',
      RXPOLARITY => '0',
      RXPRBSCNTRESET => '0',
      RXPRBSERR => NLW_i_gtxe2_channel_RXPRBSERR_UNCONNECTED,
      RXPRBSSEL(2 downto 0) => B"000",
      RXQPIEN => '0',
      RXQPISENN => NLW_i_gtxe2_channel_RXQPISENN_UNCONNECTED,
      RXQPISENP => NLW_i_gtxe2_channel_RXQPISENP_UNCONNECTED,
      RXRATE(2 downto 0) => rx_rate_m2(2 downto 0),
      RXRATEDONE => NLW_i_gtxe2_channel_RXRATEDONE_UNCONNECTED,
      RXRESETDONE => rx_rst_done_s,
      RXSLIDE => '0',
      RXSTARTOFSEQ => NLW_i_gtxe2_channel_RXSTARTOFSEQ_UNCONNECTED,
      RXSTATUS(2 downto 0) => NLW_i_gtxe2_channel_RXSTATUS_UNCONNECTED(2 downto 0),
      RXSYSCLKSEL(1 downto 0) => up_rx_sys_clk_sel_3(1 downto 0),
      RXUSERRDY => up_rx_user_ready_3,
      RXUSRCLK => rx_clk_3,
      RXUSRCLK2 => rx_clk_3,
      RXVALID => NLW_i_gtxe2_channel_RXVALID_UNCONNECTED,
      SETERRSTATUS => '0',
      TSTIN(19 downto 0) => B"11111111111111111111",
      TSTOUT(9 downto 0) => NLW_i_gtxe2_channel_TSTOUT_UNCONNECTED(9 downto 0),
      TX8B10BBYPASS(7 downto 0) => B"00000000",
      TX8B10BEN => '1',
      TXBUFDIFFCTRL(2 downto 0) => B"100",
      TXBUFSTATUS(1 downto 0) => NLW_i_gtxe2_channel_TXBUFSTATUS_UNCONNECTED(1 downto 0),
      TXCHARDISPMODE(7 downto 0) => B"00000000",
      TXCHARDISPVAL(7 downto 0) => B"00000000",
      TXCHARISK(7 downto 4) => B"0000",
      TXCHARISK(3 downto 0) => tx_charisk_3(3 downto 0),
      TXCOMFINISH => NLW_i_gtxe2_channel_TXCOMFINISH_UNCONNECTED,
      TXCOMINIT => '0',
      TXCOMSAS => '0',
      TXCOMWAKE => '0',
      TXDATA(63 downto 32) => B"00000000000000000000000000000000",
      TXDATA(31 downto 0) => tx_data_3(31 downto 0),
      TXDEEMPH => '0',
      TXDETECTRX => '0',
      TXDIFFCTRL(3 downto 0) => up_tx_diffctrl_3(3 downto 0),
      TXDIFFPD => '0',
      TXDLYBYPASS => '1',
      TXDLYEN => '0',
      TXDLYHOLD => '0',
      TXDLYOVRDEN => '0',
      TXDLYSRESET => '0',
      TXDLYSRESETDONE => NLW_i_gtxe2_channel_TXDLYSRESETDONE_UNCONNECTED,
      TXDLYUPDOWN => '0',
      TXELECIDLE => '0',
      TXGEARBOXREADY => NLW_i_gtxe2_channel_TXGEARBOXREADY_UNCONNECTED,
      TXHEADER(2 downto 0) => B"000",
      TXINHIBIT => '0',
      TXMAINCURSOR(6 downto 0) => B"0000000",
      TXMARGIN(2 downto 0) => B"000",
      TXOUTCLK => tx_out_clk_s,
      TXOUTCLKFABRIC => NLW_i_gtxe2_channel_TXOUTCLKFABRIC_UNCONNECTED,
      TXOUTCLKPCS => NLW_i_gtxe2_channel_TXOUTCLKPCS_UNCONNECTED,
      TXOUTCLKSEL(2 downto 0) => up_tx_out_clk_sel_3(2 downto 0),
      TXPCSRESET => '0',
      TXPD(1 downto 0) => B"00",
      TXPDELECIDLEMODE => '0',
      TXPHALIGN => '0',
      TXPHALIGNDONE => NLW_i_gtxe2_channel_TXPHALIGNDONE_UNCONNECTED,
      TXPHALIGNEN => '0',
      TXPHDLYPD => '0',
      TXPHDLYRESET => '0',
      TXPHDLYTSTCLK => '0',
      TXPHINIT => '0',
      TXPHINITDONE => NLW_i_gtxe2_channel_TXPHINITDONE_UNCONNECTED,
      TXPHOVRDEN => '0',
      TXPISOPD => '0',
      TXPMARESET => '0',
      TXPOLARITY => '0',
      TXPOSTCURSOR(4 downto 0) => up_tx_postcursor_3(4 downto 0),
      TXPOSTCURSORINV => '0',
      TXPRBSFORCEERR => '0',
      TXPRBSSEL(2 downto 0) => B"000",
      TXPRECURSOR(4 downto 0) => up_tx_precursor_3(4 downto 0),
      TXPRECURSORINV => '0',
      TXQPIBIASEN => '0',
      TXQPISENN => NLW_i_gtxe2_channel_TXQPISENN_UNCONNECTED,
      TXQPISENP => NLW_i_gtxe2_channel_TXQPISENP_UNCONNECTED,
      TXQPISTRONGPDOWN => '0',
      TXQPIWEAKPUP => '0',
      TXRATE(2 downto 0) => tx_rate_m2(2 downto 0),
      TXRATEDONE => NLW_i_gtxe2_channel_TXRATEDONE_UNCONNECTED,
      TXRESETDONE => tx_rst_done_s,
      TXSEQUENCE(6 downto 0) => B"0000000",
      TXSTARTSEQ => '0',
      TXSWING => '0',
      TXSYSCLKSEL(1 downto 0) => up_tx_sys_clk_sel_3(1 downto 0),
      TXUSERRDY => up_tx_user_ready_3,
      TXUSRCLK => tx_clk_3,
      TXUSRCLK2 => tx_clk_3
    );
i_rx_bufg: unisim.vcomponents.BUFG
     port map (
      I => rx_out_clk_s,
      O => rx_out_clk_3
    );
i_tx_bufg: unisim.vcomponents.BUFG
     port map (
      I => tx_out_clk_s,
      O => tx_out_clk_3
    );
\rx_rate_m1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_3,
      CE => '1',
      D => up_rx_rate_3(0),
      Q => rx_rate_m1(0),
      R => '0'
    );
\rx_rate_m1_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_3,
      CE => '1',
      D => up_rx_rate_3(1),
      Q => rx_rate_m1(1),
      R => '0'
    );
\rx_rate_m1_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_3,
      CE => '1',
      D => up_rx_rate_3(2),
      Q => rx_rate_m1(2),
      R => '0'
    );
\rx_rate_m2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_3,
      CE => '1',
      D => rx_rate_m1(0),
      Q => rx_rate_m2(0),
      R => '0'
    );
\rx_rate_m2_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_3,
      CE => '1',
      D => rx_rate_m1(1),
      Q => rx_rate_m2(1),
      R => '0'
    );
\rx_rate_m2_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_3,
      CE => '1',
      D => rx_rate_m1(2),
      Q => rx_rate_m2(2),
      R => '0'
    );
\tx_rate_m1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_3,
      CE => '1',
      D => up_tx_rate_3(0),
      Q => tx_rate_m1(0),
      R => '0'
    );
\tx_rate_m1_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_3,
      CE => '1',
      D => up_tx_rate_3(1),
      Q => tx_rate_m1(1),
      R => '0'
    );
\tx_rate_m1_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_3,
      CE => '1',
      D => up_tx_rate_3(2),
      Q => tx_rate_m1(2),
      R => '0'
    );
\tx_rate_m2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_3,
      CE => '1',
      D => tx_rate_m1(0),
      Q => tx_rate_m2(0),
      R => '0'
    );
\tx_rate_m2_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_3,
      CE => '1',
      D => tx_rate_m1(1),
      Q => tx_rate_m2(1),
      R => '0'
    );
\tx_rate_m2_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_3,
      CE => '1',
      D => tx_rate_m1(2),
      Q => tx_rate_m2(2),
      R => '0'
    );
\up_addr_int[0]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_3(0),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_3(0),
      I4 => up_es_addr_3(0),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_addr_int[0]_i_1__2_n_0\
    );
\up_addr_int[1]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_3(1),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_3(1),
      I4 => up_es_addr_3(1),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_addr_int[1]_i_1__2_n_0\
    );
\up_addr_int[2]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_3(2),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_3(2),
      I4 => up_es_addr_3(2),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_addr_int[2]_i_1__2_n_0\
    );
\up_addr_int[3]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_3(3),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_3(3),
      I4 => up_es_addr_3(3),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_addr_int[3]_i_1__2_n_0\
    );
\up_addr_int[4]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_3(4),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_3(4),
      I4 => up_es_addr_3(4),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_addr_int[4]_i_1__2_n_0\
    );
\up_addr_int[5]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_3(5),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_3(5),
      I4 => up_es_addr_3(5),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_addr_int[5]_i_1__2_n_0\
    );
\up_addr_int[6]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_3(6),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_3(6),
      I4 => up_es_addr_3(6),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_addr_int[6]_i_1__2_n_0\
    );
\up_addr_int[7]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_3(7),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_3(7),
      I4 => up_es_addr_3(7),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_addr_int[7]_i_1__2_n_0\
    );
\up_addr_int[8]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_3(8),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_3(8),
      I4 => up_es_addr_3(8),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_addr_int[8]_i_1__2_n_0\
    );
\up_addr_int[8]_i_2__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => up_rx_enb_3,
      I1 => up_tx_enb_3,
      I2 => up_es_enb_3,
      I3 => p_0_in,
      O => up_sel_int(1)
    );
\up_addr_int[8]_i_3__2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => up_es_enb_3,
      I1 => p_0_in,
      I2 => up_rx_enb_3,
      O => up_sel_int(0)
    );
\up_addr_int[8]_i_4__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => up_es_enb_3,
      I1 => p_0_in,
      O => \up_addr_int[8]_i_4__2_n_0\
    );
\up_addr_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_addr_int[0]_i_1__2_n_0\,
      Q => up_addr_int(0)
    );
\up_addr_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_addr_int[1]_i_1__2_n_0\,
      Q => up_addr_int(1)
    );
\up_addr_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_addr_int[2]_i_1__2_n_0\,
      Q => up_addr_int(2)
    );
\up_addr_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_addr_int[3]_i_1__2_n_0\,
      Q => up_addr_int(3)
    );
\up_addr_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_addr_int[4]_i_1__2_n_0\,
      Q => up_addr_int(4)
    );
\up_addr_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_addr_int[5]_i_1__2_n_0\,
      Q => up_addr_int(5)
    );
\up_addr_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_addr_int[6]_i_1__2_n_0\,
      Q => up_addr_int(6)
    );
\up_addr_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_addr_int[7]_i_1__2_n_0\,
      Q => up_addr_int(7)
    );
\up_addr_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_addr_int[8]_i_1__2_n_0\,
      Q => up_addr_int(8)
    );
\up_enb_int_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0F0E"
    )
        port map (
      I0 => up_tx_enb_3,
      I1 => up_rx_enb_3,
      I2 => p_0_in,
      I3 => up_es_enb_3,
      O => up_enb_int1_out
    );
up_enb_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => up_enb_int1_out,
      Q => up_enb_int
    );
\up_es_rdata_int[0]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(0),
      O => \p_0_in__0\(0)
    );
\up_es_rdata_int[10]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(10),
      O => \p_0_in__0\(10)
    );
\up_es_rdata_int[11]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(11),
      O => \p_0_in__0\(11)
    );
\up_es_rdata_int[12]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(12),
      O => \p_0_in__0\(12)
    );
\up_es_rdata_int[13]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(13),
      O => \p_0_in__0\(13)
    );
\up_es_rdata_int[14]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(14),
      O => \p_0_in__0\(14)
    );
\up_es_rdata_int[15]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(15),
      O => \p_0_in__0\(15)
    );
\up_es_rdata_int[1]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(1),
      O => \p_0_in__0\(1)
    );
\up_es_rdata_int[2]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(2),
      O => \p_0_in__0\(2)
    );
\up_es_rdata_int[3]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(3),
      O => \p_0_in__0\(3)
    );
\up_es_rdata_int[4]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(4),
      O => \p_0_in__0\(4)
    );
\up_es_rdata_int[5]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(5),
      O => \p_0_in__0\(5)
    );
\up_es_rdata_int[6]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(6),
      O => \p_0_in__0\(6)
    );
\up_es_rdata_int[7]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(7),
      O => \p_0_in__0\(7)
    );
\up_es_rdata_int[8]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(8),
      O => \p_0_in__0\(8)
    );
\up_es_rdata_int[9]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(9),
      O => \p_0_in__0\(9)
    );
\up_es_rdata_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \p_0_in__0\(0),
      Q => up_es_rdata_3(0)
    );
\up_es_rdata_int_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \p_0_in__0\(10),
      Q => up_es_rdata_3(10)
    );
\up_es_rdata_int_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \p_0_in__0\(11),
      Q => up_es_rdata_3(11)
    );
\up_es_rdata_int_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \p_0_in__0\(12),
      Q => up_es_rdata_3(12)
    );
\up_es_rdata_int_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \p_0_in__0\(13),
      Q => up_es_rdata_3(13)
    );
\up_es_rdata_int_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \p_0_in__0\(14),
      Q => up_es_rdata_3(14)
    );
\up_es_rdata_int_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \p_0_in__0\(15),
      Q => up_es_rdata_3(15)
    );
\up_es_rdata_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \p_0_in__0\(1),
      Q => up_es_rdata_3(1)
    );
\up_es_rdata_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \p_0_in__0\(2),
      Q => up_es_rdata_3(2)
    );
\up_es_rdata_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \p_0_in__0\(3),
      Q => up_es_rdata_3(3)
    );
\up_es_rdata_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \p_0_in__0\(4),
      Q => up_es_rdata_3(4)
    );
\up_es_rdata_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \p_0_in__0\(5),
      Q => up_es_rdata_3(5)
    );
\up_es_rdata_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \p_0_in__0\(6),
      Q => up_es_rdata_3(6)
    );
\up_es_rdata_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \p_0_in__0\(7),
      Q => up_es_rdata_3(7)
    );
\up_es_rdata_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \p_0_in__0\(8),
      Q => up_es_rdata_3(8)
    );
\up_es_rdata_int_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \p_0_in__0\(9),
      Q => up_es_rdata_3(9)
    );
\up_es_ready_int_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_ready_s,
      O => \up_es_ready_int_i_1__2_n_0\
    );
up_es_ready_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_es_ready_int_i_1__2_n_0\,
      Q => up_es_ready_3
    );
\up_rdata_int[15]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => up_rstn,
      O => \^up_rstn_0\
    );
\up_rx_rdata_int[0]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(0),
      O => \up_rx_rdata_int[0]_i_1__2_n_0\
    );
\up_rx_rdata_int[10]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(10),
      O => \up_rx_rdata_int[10]_i_1__2_n_0\
    );
\up_rx_rdata_int[11]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(11),
      O => \up_rx_rdata_int[11]_i_1__2_n_0\
    );
\up_rx_rdata_int[12]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(12),
      O => \up_rx_rdata_int[12]_i_1__2_n_0\
    );
\up_rx_rdata_int[13]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(13),
      O => \up_rx_rdata_int[13]_i_1__2_n_0\
    );
\up_rx_rdata_int[14]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(14),
      O => \up_rx_rdata_int[14]_i_1__2_n_0\
    );
\up_rx_rdata_int[15]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(15),
      O => \up_rx_rdata_int[15]_i_1__2_n_0\
    );
\up_rx_rdata_int[1]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(1),
      O => \up_rx_rdata_int[1]_i_1__2_n_0\
    );
\up_rx_rdata_int[2]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(2),
      O => \up_rx_rdata_int[2]_i_1__2_n_0\
    );
\up_rx_rdata_int[3]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(3),
      O => \up_rx_rdata_int[3]_i_1__2_n_0\
    );
\up_rx_rdata_int[4]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(4),
      O => \up_rx_rdata_int[4]_i_1__2_n_0\
    );
\up_rx_rdata_int[5]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(5),
      O => \up_rx_rdata_int[5]_i_1__2_n_0\
    );
\up_rx_rdata_int[6]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(6),
      O => \up_rx_rdata_int[6]_i_1__2_n_0\
    );
\up_rx_rdata_int[7]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(7),
      O => \up_rx_rdata_int[7]_i_1__2_n_0\
    );
\up_rx_rdata_int[8]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(8),
      O => \up_rx_rdata_int[8]_i_1__2_n_0\
    );
\up_rx_rdata_int[9]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(9),
      O => \up_rx_rdata_int[9]_i_1__2_n_0\
    );
\up_rx_rdata_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_rx_rdata_int[0]_i_1__2_n_0\,
      Q => up_rx_rdata_3(0)
    );
\up_rx_rdata_int_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_rx_rdata_int[10]_i_1__2_n_0\,
      Q => up_rx_rdata_3(10)
    );
\up_rx_rdata_int_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_rx_rdata_int[11]_i_1__2_n_0\,
      Q => up_rx_rdata_3(11)
    );
\up_rx_rdata_int_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_rx_rdata_int[12]_i_1__2_n_0\,
      Q => up_rx_rdata_3(12)
    );
\up_rx_rdata_int_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_rx_rdata_int[13]_i_1__2_n_0\,
      Q => up_rx_rdata_3(13)
    );
\up_rx_rdata_int_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_rx_rdata_int[14]_i_1__2_n_0\,
      Q => up_rx_rdata_3(14)
    );
\up_rx_rdata_int_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_rx_rdata_int[15]_i_1__2_n_0\,
      Q => up_rx_rdata_3(15)
    );
\up_rx_rdata_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_rx_rdata_int[1]_i_1__2_n_0\,
      Q => up_rx_rdata_3(1)
    );
\up_rx_rdata_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_rx_rdata_int[2]_i_1__2_n_0\,
      Q => up_rx_rdata_3(2)
    );
\up_rx_rdata_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_rx_rdata_int[3]_i_1__2_n_0\,
      Q => up_rx_rdata_3(3)
    );
\up_rx_rdata_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_rx_rdata_int[4]_i_1__2_n_0\,
      Q => up_rx_rdata_3(4)
    );
\up_rx_rdata_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_rx_rdata_int[5]_i_1__2_n_0\,
      Q => up_rx_rdata_3(5)
    );
\up_rx_rdata_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_rx_rdata_int[6]_i_1__2_n_0\,
      Q => up_rx_rdata_3(6)
    );
\up_rx_rdata_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_rx_rdata_int[7]_i_1__2_n_0\,
      Q => up_rx_rdata_3(7)
    );
\up_rx_rdata_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_rx_rdata_int[8]_i_1__2_n_0\,
      Q => up_rx_rdata_3(8)
    );
\up_rx_rdata_int_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_rx_rdata_int[9]_i_1__2_n_0\,
      Q => up_rx_rdata_3(9)
    );
\up_rx_ready_int_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_ready_s,
      O => \up_rx_ready_int_i_1__2_n_0\
    );
up_rx_ready_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_rx_ready_int_i_1__2_n_0\,
      Q => up_rx_ready_3
    );
up_rx_rst_done_m1_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => rx_rst_done_s,
      Q => up_rx_rst_done_m1
    );
up_rx_rst_done_m2_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => up_rx_rst_done_m1,
      Q => up_rx_rst_done_3
    );
\up_sel_int[0]_i_1__2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0F440044"
    )
        port map (
      I0 => up_es_enb_3,
      I1 => up_rx_enb_3,
      I2 => up_ready_s,
      I3 => p_0_in,
      I4 => \up_sel_int_reg_n_0_[0]\,
      O => \up_sel_int[0]_i_1__2_n_0\
    );
\up_sel_int[1]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00FF040400000404"
    )
        port map (
      I0 => up_rx_enb_3,
      I1 => up_tx_enb_3,
      I2 => up_es_enb_3,
      I3 => up_ready_s,
      I4 => p_0_in,
      I5 => \up_sel_int_reg_n_0_[1]\,
      O => \up_sel_int[1]_i_1__2_n_0\
    );
\up_sel_int[2]_i_1__2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00FFFEFE"
    )
        port map (
      I0 => up_tx_enb_3,
      I1 => up_rx_enb_3,
      I2 => up_es_enb_3,
      I3 => up_ready_s,
      I4 => p_0_in,
      O => \up_sel_int[2]_i_1__2_n_0\
    );
\up_sel_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_sel_int[0]_i_1__2_n_0\,
      Q => \up_sel_int_reg_n_0_[0]\
    );
\up_sel_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_sel_int[1]_i_1__2_n_0\,
      Q => \up_sel_int_reg_n_0_[1]\
    );
\up_sel_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_sel_int[2]_i_1__2_n_0\,
      Q => p_0_in
    );
\up_tx_rdata_int[0]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(0),
      O => \up_tx_rdata_int[0]_i_1__2_n_0\
    );
\up_tx_rdata_int[10]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(10),
      O => \up_tx_rdata_int[10]_i_1__2_n_0\
    );
\up_tx_rdata_int[11]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(11),
      O => \up_tx_rdata_int[11]_i_1__2_n_0\
    );
\up_tx_rdata_int[12]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(12),
      O => \up_tx_rdata_int[12]_i_1__2_n_0\
    );
\up_tx_rdata_int[13]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(13),
      O => \up_tx_rdata_int[13]_i_1__2_n_0\
    );
\up_tx_rdata_int[14]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(14),
      O => \up_tx_rdata_int[14]_i_1__2_n_0\
    );
\up_tx_rdata_int[15]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(15),
      O => \up_tx_rdata_int[15]_i_1__2_n_0\
    );
\up_tx_rdata_int[1]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(1),
      O => \up_tx_rdata_int[1]_i_1__2_n_0\
    );
\up_tx_rdata_int[2]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(2),
      O => \up_tx_rdata_int[2]_i_1__2_n_0\
    );
\up_tx_rdata_int[3]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(3),
      O => \up_tx_rdata_int[3]_i_1__2_n_0\
    );
\up_tx_rdata_int[4]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(4),
      O => \up_tx_rdata_int[4]_i_1__2_n_0\
    );
\up_tx_rdata_int[5]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(5),
      O => \up_tx_rdata_int[5]_i_1__2_n_0\
    );
\up_tx_rdata_int[6]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(6),
      O => \up_tx_rdata_int[6]_i_1__2_n_0\
    );
\up_tx_rdata_int[7]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(7),
      O => \up_tx_rdata_int[7]_i_1__2_n_0\
    );
\up_tx_rdata_int[8]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(8),
      O => \up_tx_rdata_int[8]_i_1__2_n_0\
    );
\up_tx_rdata_int[9]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(9),
      O => \up_tx_rdata_int[9]_i_1__2_n_0\
    );
\up_tx_rdata_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_tx_rdata_int[0]_i_1__2_n_0\,
      Q => up_tx_rdata_3(0)
    );
\up_tx_rdata_int_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_tx_rdata_int[10]_i_1__2_n_0\,
      Q => up_tx_rdata_3(10)
    );
\up_tx_rdata_int_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_tx_rdata_int[11]_i_1__2_n_0\,
      Q => up_tx_rdata_3(11)
    );
\up_tx_rdata_int_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_tx_rdata_int[12]_i_1__2_n_0\,
      Q => up_tx_rdata_3(12)
    );
\up_tx_rdata_int_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_tx_rdata_int[13]_i_1__2_n_0\,
      Q => up_tx_rdata_3(13)
    );
\up_tx_rdata_int_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_tx_rdata_int[14]_i_1__2_n_0\,
      Q => up_tx_rdata_3(14)
    );
\up_tx_rdata_int_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_tx_rdata_int[15]_i_1__2_n_0\,
      Q => up_tx_rdata_3(15)
    );
\up_tx_rdata_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_tx_rdata_int[1]_i_1__2_n_0\,
      Q => up_tx_rdata_3(1)
    );
\up_tx_rdata_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_tx_rdata_int[2]_i_1__2_n_0\,
      Q => up_tx_rdata_3(2)
    );
\up_tx_rdata_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_tx_rdata_int[3]_i_1__2_n_0\,
      Q => up_tx_rdata_3(3)
    );
\up_tx_rdata_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_tx_rdata_int[4]_i_1__2_n_0\,
      Q => up_tx_rdata_3(4)
    );
\up_tx_rdata_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_tx_rdata_int[5]_i_1__2_n_0\,
      Q => up_tx_rdata_3(5)
    );
\up_tx_rdata_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_tx_rdata_int[6]_i_1__2_n_0\,
      Q => up_tx_rdata_3(6)
    );
\up_tx_rdata_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_tx_rdata_int[7]_i_1__2_n_0\,
      Q => up_tx_rdata_3(7)
    );
\up_tx_rdata_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_tx_rdata_int[8]_i_1__2_n_0\,
      Q => up_tx_rdata_3(8)
    );
\up_tx_rdata_int_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_tx_rdata_int[9]_i_1__2_n_0\,
      Q => up_tx_rdata_3(9)
    );
\up_tx_ready_int_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_ready_s,
      O => \up_tx_ready_int_i_1__2_n_0\
    );
up_tx_ready_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_tx_ready_int_i_1__2_n_0\,
      Q => up_tx_ready_3
    );
up_tx_rst_done_m1_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => tx_rst_done_s,
      Q => up_tx_rst_done_m1
    );
up_tx_rst_done_m2_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => up_tx_rst_done_m1,
      Q => up_tx_rst_done_3
    );
\up_wdata_int[0]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_3(0),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_3(0),
      I4 => up_es_wdata_3(0),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_wdata_int[0]_i_1__2_n_0\
    );
\up_wdata_int[10]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_3(10),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_3(10),
      I4 => up_es_wdata_3(10),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_wdata_int[10]_i_1__2_n_0\
    );
\up_wdata_int[11]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_3(11),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_3(11),
      I4 => up_es_wdata_3(11),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_wdata_int[11]_i_1__2_n_0\
    );
\up_wdata_int[12]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_3(12),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_3(12),
      I4 => up_es_wdata_3(12),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_wdata_int[12]_i_1__2_n_0\
    );
\up_wdata_int[13]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_3(13),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_3(13),
      I4 => up_es_wdata_3(13),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_wdata_int[13]_i_1__2_n_0\
    );
\up_wdata_int[14]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_3(14),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_3(14),
      I4 => up_es_wdata_3(14),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_wdata_int[14]_i_1__2_n_0\
    );
\up_wdata_int[15]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_3(15),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_3(15),
      I4 => up_es_wdata_3(15),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_wdata_int[15]_i_1__2_n_0\
    );
\up_wdata_int[1]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_3(1),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_3(1),
      I4 => up_es_wdata_3(1),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_wdata_int[1]_i_1__2_n_0\
    );
\up_wdata_int[2]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_3(2),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_3(2),
      I4 => up_es_wdata_3(2),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_wdata_int[2]_i_1__2_n_0\
    );
\up_wdata_int[3]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_3(3),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_3(3),
      I4 => up_es_wdata_3(3),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_wdata_int[3]_i_1__2_n_0\
    );
\up_wdata_int[4]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_3(4),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_3(4),
      I4 => up_es_wdata_3(4),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_wdata_int[4]_i_1__2_n_0\
    );
\up_wdata_int[5]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_3(5),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_3(5),
      I4 => up_es_wdata_3(5),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_wdata_int[5]_i_1__2_n_0\
    );
\up_wdata_int[6]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_3(6),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_3(6),
      I4 => up_es_wdata_3(6),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_wdata_int[6]_i_1__2_n_0\
    );
\up_wdata_int[7]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_3(7),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_3(7),
      I4 => up_es_wdata_3(7),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_wdata_int[7]_i_1__2_n_0\
    );
\up_wdata_int[8]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_3(8),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_3(8),
      I4 => up_es_wdata_3(8),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_wdata_int[8]_i_1__2_n_0\
    );
\up_wdata_int[9]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_3(9),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_3(9),
      I4 => up_es_wdata_3(9),
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => \up_wdata_int[9]_i_1__2_n_0\
    );
\up_wdata_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_wdata_int[0]_i_1__2_n_0\,
      Q => up_wdata_int(0)
    );
\up_wdata_int_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_wdata_int[10]_i_1__2_n_0\,
      Q => up_wdata_int(10)
    );
\up_wdata_int_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_wdata_int[11]_i_1__2_n_0\,
      Q => up_wdata_int(11)
    );
\up_wdata_int_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_wdata_int[12]_i_1__2_n_0\,
      Q => up_wdata_int(12)
    );
\up_wdata_int_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_wdata_int[13]_i_1__2_n_0\,
      Q => up_wdata_int(13)
    );
\up_wdata_int_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_wdata_int[14]_i_1__2_n_0\,
      Q => up_wdata_int(14)
    );
\up_wdata_int_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_wdata_int[15]_i_1__2_n_0\,
      Q => up_wdata_int(15)
    );
\up_wdata_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_wdata_int[1]_i_1__2_n_0\,
      Q => up_wdata_int(1)
    );
\up_wdata_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_wdata_int[2]_i_1__2_n_0\,
      Q => up_wdata_int(2)
    );
\up_wdata_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_wdata_int[3]_i_1__2_n_0\,
      Q => up_wdata_int(3)
    );
\up_wdata_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_wdata_int[4]_i_1__2_n_0\,
      Q => up_wdata_int(4)
    );
\up_wdata_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_wdata_int[5]_i_1__2_n_0\,
      Q => up_wdata_int(5)
    );
\up_wdata_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_wdata_int[6]_i_1__2_n_0\,
      Q => up_wdata_int(6)
    );
\up_wdata_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_wdata_int[7]_i_1__2_n_0\,
      Q => up_wdata_int(7)
    );
\up_wdata_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_wdata_int[8]_i_1__2_n_0\,
      Q => up_wdata_int(8)
    );
\up_wdata_int_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => \up_wdata_int[9]_i_1__2_n_0\,
      Q => up_wdata_int(9)
    );
\up_wr_int_i_1__3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wr_3,
      I2 => up_sel_int(0),
      I3 => up_rx_wr_3,
      I4 => up_es_wr_3,
      I5 => \up_addr_int[8]_i_4__2_n_0\,
      O => up_wr_int2_out
    );
up_wr_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \^up_rstn_0\,
      D => up_wr_int2_out,
      Q => up_wr_int
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \util_adxcvr_0_util_adxcvr_xch__xdcDup__1\ is
  port (
    rx_out_clk_0 : out STD_LOGIC;
    tx_out_clk_0 : out STD_LOGIC;
    tx_0_n : out STD_LOGIC;
    tx_0_p : out STD_LOGIC;
    rx_data_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_charisk_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    up_es_ready_0 : out STD_LOGIC;
    up_rx_rst_done_0 : out STD_LOGIC;
    up_rx_ready_0 : out STD_LOGIC;
    up_tx_rst_done_0 : out STD_LOGIC;
    up_tx_ready_0 : out STD_LOGIC;
    up_rx_pll_locked_0 : out STD_LOGIC;
    up_tx_pll_locked_0 : out STD_LOGIC;
    up_es_rdata_0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_clk : in STD_LOGIC;
    up_cpll_rst_0 : in STD_LOGIC;
    cpll_ref_clk_0 : in STD_LOGIC;
    up_rx_rst_0 : in STD_LOGIC;
    up_tx_rst_0 : in STD_LOGIC;
    rx_0_n : in STD_LOGIC;
    rx_0_p : in STD_LOGIC;
    qpll2ch_clk : in STD_LOGIC;
    qpll2ch_ref_clk : in STD_LOGIC;
    up_rx_lpm_dfe_n_0 : in STD_LOGIC;
    rx_calign_0 : in STD_LOGIC;
    up_rx_user_ready_0 : in STD_LOGIC;
    rx_clk_0 : in STD_LOGIC;
    up_tx_user_ready_0 : in STD_LOGIC;
    tx_clk_0 : in STD_LOGIC;
    up_rx_sys_clk_sel_0 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_sys_clk_sel_0 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_0 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_out_clk_sel_0 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_0 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    up_tx_postcursor_0 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_0 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    tx_data_0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    tx_charisk_0 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    up_wr_int_reg_0 : in STD_LOGIC;
    qpll2ch_locked : in STD_LOGIC;
    up_tx_enb_0 : in STD_LOGIC;
    up_rx_enb_0 : in STD_LOGIC;
    up_es_enb_0 : in STD_LOGIC;
    up_rx_rate_0 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_rate_0 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_wdata_0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_wdata_0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_wdata_0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_addr_0 : in STD_LOGIC_VECTOR ( 8 downto 0 );
    up_rx_addr_0 : in STD_LOGIC_VECTOR ( 8 downto 0 );
    up_es_addr_0 : in STD_LOGIC_VECTOR ( 8 downto 0 );
    up_tx_wr_0 : in STD_LOGIC;
    up_rx_wr_0 : in STD_LOGIC;
    up_es_wr_0 : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \util_adxcvr_0_util_adxcvr_xch__xdcDup__1\ : entity is "util_adxcvr_xch";
end \util_adxcvr_0_util_adxcvr_xch__xdcDup__1\;

architecture STRUCTURE of \util_adxcvr_0_util_adxcvr_xch__xdcDup__1\ is
  signal cpll_locked_s : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal \p_0_in__0\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal rx_out_clk_s : STD_LOGIC;
  signal rx_rate_m1 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal rx_rate_m2 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal rx_rst_done_s : STD_LOGIC;
  signal tx_out_clk_s : STD_LOGIC;
  signal tx_rate_m1 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal tx_rate_m2 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal tx_rst_done_s : STD_LOGIC;
  signal up_addr_int : STD_LOGIC_VECTOR ( 8 downto 0 );
  signal \up_addr_int[0]_i_1_n_0\ : STD_LOGIC;
  signal \up_addr_int[1]_i_1_n_0\ : STD_LOGIC;
  signal \up_addr_int[2]_i_1_n_0\ : STD_LOGIC;
  signal \up_addr_int[3]_i_1_n_0\ : STD_LOGIC;
  signal \up_addr_int[4]_i_1_n_0\ : STD_LOGIC;
  signal \up_addr_int[5]_i_1_n_0\ : STD_LOGIC;
  signal \up_addr_int[6]_i_1_n_0\ : STD_LOGIC;
  signal \up_addr_int[7]_i_1_n_0\ : STD_LOGIC;
  signal \up_addr_int[8]_i_1_n_0\ : STD_LOGIC;
  signal \up_addr_int[8]_i_4_n_0\ : STD_LOGIC;
  signal up_enb_int : STD_LOGIC;
  signal up_enb_int1_out : STD_LOGIC;
  signal up_es_ready_int_i_1_n_0 : STD_LOGIC;
  signal up_rdata_s : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal up_ready_s : STD_LOGIC;
  signal \up_rx_rdata_int[0]_i_1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[10]_i_1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[11]_i_1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[12]_i_1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[13]_i_1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[14]_i_1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[15]_i_1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[1]_i_1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[2]_i_1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[3]_i_1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[4]_i_1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[5]_i_1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[6]_i_1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[7]_i_1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[8]_i_1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[9]_i_1_n_0\ : STD_LOGIC;
  signal up_rx_ready_int_i_1_n_0 : STD_LOGIC;
  signal up_rx_rst_done_m1 : STD_LOGIC;
  signal up_sel_int : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \up_sel_int[0]_i_1_n_0\ : STD_LOGIC;
  signal \up_sel_int[1]_i_1_n_0\ : STD_LOGIC;
  signal \up_sel_int[2]_i_1_n_0\ : STD_LOGIC;
  signal \up_sel_int_reg_n_0_[0]\ : STD_LOGIC;
  signal \up_sel_int_reg_n_0_[1]\ : STD_LOGIC;
  signal \up_tx_rdata_int[0]_i_1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[10]_i_1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[11]_i_1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[12]_i_1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[13]_i_1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[14]_i_1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[15]_i_1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[1]_i_1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[2]_i_1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[3]_i_1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[4]_i_1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[5]_i_1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[6]_i_1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[7]_i_1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[8]_i_1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[9]_i_1_n_0\ : STD_LOGIC;
  signal up_tx_ready_int_i_1_n_0 : STD_LOGIC;
  signal up_tx_rst_done_m1 : STD_LOGIC;
  signal up_wdata_int : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \up_wdata_int[0]_i_1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[10]_i_1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[11]_i_1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[12]_i_1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[13]_i_1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[14]_i_1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[15]_i_1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[1]_i_1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[2]_i_1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[3]_i_1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[4]_i_1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[5]_i_1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[6]_i_1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[7]_i_1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[8]_i_1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[9]_i_1_n_0\ : STD_LOGIC;
  signal up_wr_int : STD_LOGIC;
  signal up_wr_int2_out : STD_LOGIC;
  signal NLW_i_gtxe2_channel_CPLLFBCLKLOST_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_CPLLREFCLKLOST_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_EYESCANDATAERROR_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_GTREFCLKMONITOR_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_PHYSTATUS_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXBYTEISALIGNED_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXBYTEREALIGN_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCDRLOCK_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCHANBONDSEQ_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCHANISALIGNED_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCHANREALIGN_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCOMINITDET_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCOMMADET_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCOMSASDET_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCOMWAKEDET_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXDATAVALID_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXDLYSRESETDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXELECIDLE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXHEADERVALID_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXOUTCLKFABRIC_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXOUTCLKPCS_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXPHALIGNDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXPRBSERR_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXQPISENN_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXQPISENP_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXRATEDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXSTARTOFSEQ_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXVALID_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXCOMFINISH_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXDLYSRESETDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXGEARBOXREADY_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXOUTCLKFABRIC_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXOUTCLKPCS_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXPHALIGNDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXPHINITDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXQPISENN_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXQPISENP_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXRATEDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_DMONITOROUT_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_i_gtxe2_channel_PCSRSVDOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_i_gtxe2_channel_RXBUFSTATUS_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_i_gtxe2_channel_RXCHARISCOMMA_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_i_gtxe2_channel_RXCHARISK_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal NLW_i_gtxe2_channel_RXCHBONDO_UNCONNECTED : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal NLW_i_gtxe2_channel_RXCLKCORCNT_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_i_gtxe2_channel_RXDATA_UNCONNECTED : STD_LOGIC_VECTOR ( 63 downto 32 );
  signal NLW_i_gtxe2_channel_RXDISPERR_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal NLW_i_gtxe2_channel_RXHEADER_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_i_gtxe2_channel_RXMONITOROUT_UNCONNECTED : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal NLW_i_gtxe2_channel_RXNOTINTABLE_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal NLW_i_gtxe2_channel_RXPHMONITOR_UNCONNECTED : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal NLW_i_gtxe2_channel_RXPHSLIPMONITOR_UNCONNECTED : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal NLW_i_gtxe2_channel_RXSTATUS_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_i_gtxe2_channel_TSTOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal NLW_i_gtxe2_channel_TXBUFSTATUS_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute BOX_TYPE : string;
  attribute BOX_TYPE of i_gtxe2_channel : label is "PRIMITIVE";
  attribute BOX_TYPE of i_rx_bufg : label is "PRIMITIVE";
  attribute BOX_TYPE of i_tx_bufg : label is "PRIMITIVE";
  attribute ASYNC_REG : boolean;
  attribute ASYNC_REG of \rx_rate_m1_reg[0]\ : label is std.standard.true;
  attribute ASYNC_REG of \rx_rate_m1_reg[1]\ : label is std.standard.true;
  attribute ASYNC_REG of \rx_rate_m1_reg[2]\ : label is std.standard.true;
  attribute ASYNC_REG of \rx_rate_m2_reg[0]\ : label is std.standard.true;
  attribute ASYNC_REG of \rx_rate_m2_reg[1]\ : label is std.standard.true;
  attribute ASYNC_REG of \rx_rate_m2_reg[2]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m1_reg[0]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m1_reg[1]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m1_reg[2]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m2_reg[0]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m2_reg[1]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m2_reg[2]\ : label is std.standard.true;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \up_addr_int[8]_i_2\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \up_addr_int[8]_i_3\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \up_addr_int[8]_i_4\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of up_enb_int_i_1 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \up_es_rdata_int[0]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \up_es_rdata_int[10]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \up_es_rdata_int[11]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \up_es_rdata_int[12]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \up_es_rdata_int[13]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \up_es_rdata_int[14]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \up_es_rdata_int[15]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \up_es_rdata_int[1]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \up_es_rdata_int[2]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \up_es_rdata_int[3]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \up_es_rdata_int[4]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \up_es_rdata_int[5]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \up_es_rdata_int[6]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \up_es_rdata_int[7]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \up_es_rdata_int[8]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \up_es_rdata_int[9]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of up_es_ready_int_i_1 : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[0]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[10]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[11]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[12]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[13]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[14]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[15]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[1]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[2]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[3]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[4]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[5]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[6]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[7]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[8]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[9]_i_1\ : label is "soft_lutpair25";
  attribute ASYNC_REG of up_rx_rst_done_m1_reg : label is std.standard.true;
  attribute ASYNC_REG of up_rx_rst_done_m2_reg : label is std.standard.true;
  attribute SOFT_HLUTNM of \up_sel_int[0]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \up_sel_int[2]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[0]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[10]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[11]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[12]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[13]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[14]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[15]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[1]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[2]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[3]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[4]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[5]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[6]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[7]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[8]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[9]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of up_tx_ready_int_i_1 : label is "soft_lutpair19";
  attribute ASYNC_REG of up_tx_rst_done_m1_reg : label is std.standard.true;
  attribute ASYNC_REG of up_tx_rst_done_m2_reg : label is std.standard.true;
begin
\/i_\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => up_rx_sys_clk_sel_0(0),
      I1 => qpll2ch_locked,
      I2 => up_rx_sys_clk_sel_0(1),
      I3 => cpll_locked_s,
      O => up_rx_pll_locked_0
    );
\/i___0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => up_tx_sys_clk_sel_0(0),
      I1 => qpll2ch_locked,
      I2 => up_tx_sys_clk_sel_0(1),
      I3 => cpll_locked_s,
      O => up_tx_pll_locked_0
    );
i_gtxe2_channel: unisim.vcomponents.GTXE2_CHANNEL
    generic map(
      ALIGN_COMMA_DOUBLE => "FALSE",
      ALIGN_COMMA_ENABLE => B"1111111111",
      ALIGN_COMMA_WORD => 4,
      ALIGN_MCOMMA_DET => "TRUE",
      ALIGN_MCOMMA_VALUE => B"1010000011",
      ALIGN_PCOMMA_DET => "TRUE",
      ALIGN_PCOMMA_VALUE => B"0101111100",
      CBCC_DATA_SOURCE_SEL => "DECODED",
      CHAN_BOND_KEEP_ALIGN => "FALSE",
      CHAN_BOND_MAX_SKEW => 1,
      CHAN_BOND_SEQ_1_1 => B"0000000000",
      CHAN_BOND_SEQ_1_2 => B"0000000000",
      CHAN_BOND_SEQ_1_3 => B"0000000000",
      CHAN_BOND_SEQ_1_4 => B"0000000000",
      CHAN_BOND_SEQ_1_ENABLE => B"1111",
      CHAN_BOND_SEQ_2_1 => B"0000000000",
      CHAN_BOND_SEQ_2_2 => B"0000000000",
      CHAN_BOND_SEQ_2_3 => B"0000000000",
      CHAN_BOND_SEQ_2_4 => B"0000000000",
      CHAN_BOND_SEQ_2_ENABLE => B"1111",
      CHAN_BOND_SEQ_2_USE => "FALSE",
      CHAN_BOND_SEQ_LEN => 1,
      CLK_CORRECT_USE => "FALSE",
      CLK_COR_KEEP_IDLE => "FALSE",
      CLK_COR_MAX_LAT => 12,
      CLK_COR_MIN_LAT => 8,
      CLK_COR_PRECEDENCE => "TRUE",
      CLK_COR_REPEAT_WAIT => 0,
      CLK_COR_SEQ_1_1 => B"0100000000",
      CLK_COR_SEQ_1_2 => B"0000000000",
      CLK_COR_SEQ_1_3 => B"0000000000",
      CLK_COR_SEQ_1_4 => B"0000000000",
      CLK_COR_SEQ_1_ENABLE => B"1111",
      CLK_COR_SEQ_2_1 => B"0100000000",
      CLK_COR_SEQ_2_2 => B"0000000000",
      CLK_COR_SEQ_2_3 => B"0000000000",
      CLK_COR_SEQ_2_4 => B"0000000000",
      CLK_COR_SEQ_2_ENABLE => B"1111",
      CLK_COR_SEQ_2_USE => "FALSE",
      CLK_COR_SEQ_LEN => 1,
      CPLL_CFG => X"BC07DC",
      CPLL_FBDIV => 2,
      CPLL_FBDIV_45 => 5,
      CPLL_INIT_CFG => X"00001E",
      CPLL_LOCK_CFG => X"01E8",
      CPLL_REFCLK_DIV => 1,
      DEC_MCOMMA_DETECT => "TRUE",
      DEC_PCOMMA_DETECT => "TRUE",
      DEC_VALID_COMMA_ONLY => "FALSE",
      DMONITOR_CFG => X"000A00",
      ES_CONTROL => B"000000",
      ES_ERRDET_EN => "TRUE",
      ES_EYE_SCAN_EN => "TRUE",
      ES_HORZ_OFFSET => X"000",
      ES_PMA_CFG => B"0000000000",
      ES_PRESCALE => B"00000",
      ES_QUALIFIER => X"00000000000000000000",
      ES_QUAL_MASK => X"FFFFFFFFFFFFFFFFFFFF",
      ES_SDATA_MASK => X"FFFFFFFFFF0000000000",
      ES_VERT_OFFSET => B"000000000",
      FTS_DESKEW_SEQ_ENABLE => B"1111",
      FTS_LANE_DESKEW_CFG => B"1111",
      FTS_LANE_DESKEW_EN => "FALSE",
      GEARBOX_MODE => B"000",
      IS_CPLLLOCKDETCLK_INVERTED => '0',
      IS_DRPCLK_INVERTED => '0',
      IS_GTGREFCLK_INVERTED => '0',
      IS_RXUSRCLK2_INVERTED => '0',
      IS_RXUSRCLK_INVERTED => '0',
      IS_TXPHDLYTSTCLK_INVERTED => '0',
      IS_TXUSRCLK2_INVERTED => '0',
      IS_TXUSRCLK_INVERTED => '0',
      OUTREFCLK_SEL_INV => B"11",
      PCS_PCIE_EN => "FALSE",
      PCS_RSVD_ATTR => X"000000000000",
      PD_TRANS_TIME_FROM_P2 => X"03C",
      PD_TRANS_TIME_NONE_P2 => X"3C",
      PD_TRANS_TIME_TO_P2 => X"64",
      PMA_RSV => X"001E7080",
      PMA_RSV2 => X"2070",
      PMA_RSV3 => B"00",
      PMA_RSV4 => X"00000000",
      RXBUFRESET_TIME => B"00001",
      RXBUF_ADDR_MODE => "FAST",
      RXBUF_EIDLE_HI_CNT => B"1000",
      RXBUF_EIDLE_LO_CNT => B"0000",
      RXBUF_EN => "TRUE",
      RXBUF_RESET_ON_CB_CHANGE => "TRUE",
      RXBUF_RESET_ON_COMMAALIGN => "FALSE",
      RXBUF_RESET_ON_EIDLE => "FALSE",
      RXBUF_RESET_ON_RATE_CHANGE => "TRUE",
      RXBUF_THRESH_OVFLW => 57,
      RXBUF_THRESH_OVRD => "TRUE",
      RXBUF_THRESH_UNDFLW => 3,
      RXCDRFREQRESET_TIME => B"00001",
      RXCDRPHRESET_TIME => B"00001",
      RXCDR_CFG => X"0B000023FF10400020",
      RXCDR_FR_RESET_ON_EIDLE => '0',
      RXCDR_HOLD_DURING_EIDLE => '0',
      RXCDR_LOCK_CFG => B"010101",
      RXCDR_PH_RESET_ON_EIDLE => '0',
      RXDFELPMRESET_TIME => B"0001111",
      RXDLY_CFG => X"001F",
      RXDLY_LCFG => X"030",
      RXDLY_TAP_CFG => X"0000",
      RXGEARBOX_EN => "FALSE",
      RXISCANRESET_TIME => B"00001",
      RXLPM_HF_CFG => B"00000011110000",
      RXLPM_LF_CFG => B"00000011110000",
      RXOOB_CFG => B"0000110",
      RXOUT_DIV => 1,
      RXPCSRESET_TIME => B"00001",
      RXPHDLY_CFG => X"084020",
      RXPH_CFG => X"000000",
      RXPH_MONITOR_SEL => B"00000",
      RXPMARESET_TIME => B"00011",
      RXPRBS_ERR_LOOPBACK => '0',
      RXSLIDE_AUTO_WAIT => 7,
      RXSLIDE_MODE => "OFF",
      RX_BIAS_CFG => B"000000000100",
      RX_BUFFER_CFG => B"000000",
      RX_CLK25_DIV => 20,
      RX_CLKMUX_PD => '1',
      RX_CM_SEL => B"11",
      RX_CM_TRIM => B"010",
      RX_DATA_WIDTH => 40,
      RX_DDI_SEL => B"000000",
      RX_DEBUG_CFG => B"000000000000",
      RX_DEFER_RESET_BUF_EN => "TRUE",
      RX_DFE_GAIN_CFG => X"020FEA",
      RX_DFE_H2_CFG => B"000000000000",
      RX_DFE_H3_CFG => B"000001000000",
      RX_DFE_H4_CFG => B"00011110000",
      RX_DFE_H5_CFG => B"00011100000",
      RX_DFE_KL_CFG => B"0000011111110",
      RX_DFE_KL_CFG2 => X"301148AC",
      RX_DFE_LPM_CFG => X"0104",
      RX_DFE_LPM_HOLD_DURING_EIDLE => '0',
      RX_DFE_UT_CFG => B"10001111000000000",
      RX_DFE_VP_CFG => B"00011111100000011",
      RX_DFE_XYD_CFG => B"0000000000000",
      RX_DISPERR_SEQ_MATCH => "TRUE",
      RX_INT_DATAWIDTH => 1,
      RX_OS_CFG => B"0000010000000",
      RX_SIG_VALID_DLY => 10,
      RX_XCLK_SEL => "RXREC",
      SAS_MAX_COM => 64,
      SAS_MIN_COM => 36,
      SATA_BURST_SEQ_LEN => B"0101",
      SATA_BURST_VAL => B"111",
      SATA_CPLL_CFG => "VCO_3000MHZ",
      SATA_EIDLE_VAL => B"111",
      SATA_MAX_BURST => 8,
      SATA_MAX_INIT => 21,
      SATA_MAX_WAKE => 7,
      SATA_MIN_BURST => 4,
      SATA_MIN_INIT => 12,
      SATA_MIN_WAKE => 4,
      SHOW_REALIGN_COMMA => "TRUE",
      SIM_CPLLREFCLK_SEL => B"001",
      SIM_RECEIVER_DETECT_PASS => "TRUE",
      SIM_RESET_SPEEDUP => "TRUE",
      SIM_TX_EIDLE_DRIVE_LEVEL => "X",
      SIM_VERSION => "4.0",
      TERM_RCAL_CFG => B"10000",
      TERM_RCAL_OVRD => '0',
      TRANS_TIME_RATE => X"0E",
      TST_RSV => X"00000000",
      TXBUF_EN => "TRUE",
      TXBUF_RESET_ON_RATE_CHANGE => "TRUE",
      TXDLY_CFG => X"001F",
      TXDLY_LCFG => X"030",
      TXDLY_TAP_CFG => X"0000",
      TXGEARBOX_EN => "FALSE",
      TXOUT_DIV => 1,
      TXPCSRESET_TIME => B"00001",
      TXPHDLY_CFG => X"084020",
      TXPH_CFG => X"0780",
      TXPH_MONITOR_SEL => B"00000",
      TXPMARESET_TIME => B"00001",
      TX_CLK25_DIV => 20,
      TX_CLKMUX_PD => '1',
      TX_DATA_WIDTH => 40,
      TX_DEEMPH0 => B"00000",
      TX_DEEMPH1 => B"00000",
      TX_DRIVE_MODE => "DIRECT",
      TX_EIDLE_ASSERT_DELAY => B"110",
      TX_EIDLE_DEASSERT_DELAY => B"100",
      TX_INT_DATAWIDTH => 1,
      TX_LOOPBACK_DRIVE_HIZ => "FALSE",
      TX_MAINCURSOR_SEL => '0',
      TX_MARGIN_FULL_0 => B"1001110",
      TX_MARGIN_FULL_1 => B"1001001",
      TX_MARGIN_FULL_2 => B"1000101",
      TX_MARGIN_FULL_3 => B"1000010",
      TX_MARGIN_FULL_4 => B"1000000",
      TX_MARGIN_LOW_0 => B"1000110",
      TX_MARGIN_LOW_1 => B"1000100",
      TX_MARGIN_LOW_2 => B"1000010",
      TX_MARGIN_LOW_3 => B"1000000",
      TX_MARGIN_LOW_4 => B"1000000",
      TX_PREDRIVER_MODE => '0',
      TX_QPI_STATUS_EN => '0',
      TX_RXDETECT_CFG => X"1832",
      TX_RXDETECT_REF => B"100",
      TX_XCLK_SEL => "TXOUT",
      UCODEER_CLR => '0'
    )
        port map (
      CFGRESET => '0',
      CLKRSVD(3 downto 0) => B"0000",
      CPLLFBCLKLOST => NLW_i_gtxe2_channel_CPLLFBCLKLOST_UNCONNECTED,
      CPLLLOCK => cpll_locked_s,
      CPLLLOCKDETCLK => up_clk,
      CPLLLOCKEN => '1',
      CPLLPD => '0',
      CPLLREFCLKLOST => NLW_i_gtxe2_channel_CPLLREFCLKLOST_UNCONNECTED,
      CPLLREFCLKSEL(2 downto 0) => B"001",
      CPLLRESET => up_cpll_rst_0,
      DMONITOROUT(7 downto 0) => NLW_i_gtxe2_channel_DMONITOROUT_UNCONNECTED(7 downto 0),
      DRPADDR(8 downto 0) => up_addr_int(8 downto 0),
      DRPCLK => up_clk,
      DRPDI(15 downto 0) => up_wdata_int(15 downto 0),
      DRPDO(15 downto 0) => up_rdata_s(15 downto 0),
      DRPEN => up_enb_int,
      DRPRDY => up_ready_s,
      DRPWE => up_wr_int,
      EYESCANDATAERROR => NLW_i_gtxe2_channel_EYESCANDATAERROR_UNCONNECTED,
      EYESCANMODE => '0',
      EYESCANRESET => '0',
      EYESCANTRIGGER => '0',
      GTGREFCLK => '0',
      GTNORTHREFCLK0 => '0',
      GTNORTHREFCLK1 => '0',
      GTREFCLK0 => cpll_ref_clk_0,
      GTREFCLK1 => '0',
      GTREFCLKMONITOR => NLW_i_gtxe2_channel_GTREFCLKMONITOR_UNCONNECTED,
      GTRESETSEL => '0',
      GTRSVD(15 downto 0) => B"0000000000000000",
      GTRXRESET => up_rx_rst_0,
      GTSOUTHREFCLK0 => '0',
      GTSOUTHREFCLK1 => '0',
      GTTXRESET => up_tx_rst_0,
      GTXRXN => rx_0_n,
      GTXRXP => rx_0_p,
      GTXTXN => tx_0_n,
      GTXTXP => tx_0_p,
      LOOPBACK(2 downto 0) => B"000",
      PCSRSVDIN(15 downto 0) => B"0000000000000000",
      PCSRSVDIN2(4 downto 0) => B"00000",
      PCSRSVDOUT(15 downto 0) => NLW_i_gtxe2_channel_PCSRSVDOUT_UNCONNECTED(15 downto 0),
      PHYSTATUS => NLW_i_gtxe2_channel_PHYSTATUS_UNCONNECTED,
      PMARSVDIN(4 downto 0) => B"00000",
      PMARSVDIN2(4 downto 0) => B"00000",
      QPLLCLK => qpll2ch_clk,
      QPLLREFCLK => qpll2ch_ref_clk,
      RESETOVRD => '0',
      RX8B10BEN => '1',
      RXBUFRESET => '0',
      RXBUFSTATUS(2 downto 0) => NLW_i_gtxe2_channel_RXBUFSTATUS_UNCONNECTED(2 downto 0),
      RXBYTEISALIGNED => NLW_i_gtxe2_channel_RXBYTEISALIGNED_UNCONNECTED,
      RXBYTEREALIGN => NLW_i_gtxe2_channel_RXBYTEREALIGN_UNCONNECTED,
      RXCDRFREQRESET => '0',
      RXCDRHOLD => '0',
      RXCDRLOCK => NLW_i_gtxe2_channel_RXCDRLOCK_UNCONNECTED,
      RXCDROVRDEN => '0',
      RXCDRRESET => '0',
      RXCDRRESETRSV => '0',
      RXCHANBONDSEQ => NLW_i_gtxe2_channel_RXCHANBONDSEQ_UNCONNECTED,
      RXCHANISALIGNED => NLW_i_gtxe2_channel_RXCHANISALIGNED_UNCONNECTED,
      RXCHANREALIGN => NLW_i_gtxe2_channel_RXCHANREALIGN_UNCONNECTED,
      RXCHARISCOMMA(7 downto 0) => NLW_i_gtxe2_channel_RXCHARISCOMMA_UNCONNECTED(7 downto 0),
      RXCHARISK(7 downto 4) => NLW_i_gtxe2_channel_RXCHARISK_UNCONNECTED(7 downto 4),
      RXCHARISK(3 downto 0) => rx_charisk_0(3 downto 0),
      RXCHBONDEN => '0',
      RXCHBONDI(4 downto 0) => B"00000",
      RXCHBONDLEVEL(2 downto 0) => B"000",
      RXCHBONDMASTER => '1',
      RXCHBONDO(4 downto 0) => NLW_i_gtxe2_channel_RXCHBONDO_UNCONNECTED(4 downto 0),
      RXCHBONDSLAVE => '0',
      RXCLKCORCNT(1 downto 0) => NLW_i_gtxe2_channel_RXCLKCORCNT_UNCONNECTED(1 downto 0),
      RXCOMINITDET => NLW_i_gtxe2_channel_RXCOMINITDET_UNCONNECTED,
      RXCOMMADET => NLW_i_gtxe2_channel_RXCOMMADET_UNCONNECTED,
      RXCOMMADETEN => '1',
      RXCOMSASDET => NLW_i_gtxe2_channel_RXCOMSASDET_UNCONNECTED,
      RXCOMWAKEDET => NLW_i_gtxe2_channel_RXCOMWAKEDET_UNCONNECTED,
      RXDATA(63 downto 32) => NLW_i_gtxe2_channel_RXDATA_UNCONNECTED(63 downto 32),
      RXDATA(31 downto 0) => rx_data_0(31 downto 0),
      RXDATAVALID => NLW_i_gtxe2_channel_RXDATAVALID_UNCONNECTED,
      RXDDIEN => '0',
      RXDFEAGCHOLD => '0',
      RXDFEAGCOVRDEN => '0',
      RXDFECM1EN => '0',
      RXDFELFHOLD => '0',
      RXDFELFOVRDEN => '0',
      RXDFELPMRESET => '0',
      RXDFETAP2HOLD => '0',
      RXDFETAP2OVRDEN => '0',
      RXDFETAP3HOLD => '0',
      RXDFETAP3OVRDEN => '0',
      RXDFETAP4HOLD => '0',
      RXDFETAP4OVRDEN => '0',
      RXDFETAP5HOLD => '0',
      RXDFETAP5OVRDEN => '0',
      RXDFEUTHOLD => '0',
      RXDFEUTOVRDEN => '0',
      RXDFEVPHOLD => '0',
      RXDFEVPOVRDEN => '0',
      RXDFEVSEN => '0',
      RXDFEXYDEN => '1',
      RXDFEXYDHOLD => '0',
      RXDFEXYDOVRDEN => '0',
      RXDISPERR(7 downto 4) => NLW_i_gtxe2_channel_RXDISPERR_UNCONNECTED(7 downto 4),
      RXDISPERR(3 downto 0) => rx_disperr_0(3 downto 0),
      RXDLYBYPASS => '1',
      RXDLYEN => '0',
      RXDLYOVRDEN => '0',
      RXDLYSRESET => '0',
      RXDLYSRESETDONE => NLW_i_gtxe2_channel_RXDLYSRESETDONE_UNCONNECTED,
      RXELECIDLE => NLW_i_gtxe2_channel_RXELECIDLE_UNCONNECTED,
      RXELECIDLEMODE(1 downto 0) => B"11",
      RXGEARBOXSLIP => '0',
      RXHEADER(2 downto 0) => NLW_i_gtxe2_channel_RXHEADER_UNCONNECTED(2 downto 0),
      RXHEADERVALID => NLW_i_gtxe2_channel_RXHEADERVALID_UNCONNECTED,
      RXLPMEN => up_rx_lpm_dfe_n_0,
      RXLPMHFHOLD => '0',
      RXLPMHFOVRDEN => '0',
      RXLPMLFHOLD => '0',
      RXLPMLFKLOVRDEN => '0',
      RXMCOMMAALIGNEN => rx_calign_0,
      RXMONITOROUT(6 downto 0) => NLW_i_gtxe2_channel_RXMONITOROUT_UNCONNECTED(6 downto 0),
      RXMONITORSEL(1 downto 0) => B"00",
      RXNOTINTABLE(7 downto 4) => NLW_i_gtxe2_channel_RXNOTINTABLE_UNCONNECTED(7 downto 4),
      RXNOTINTABLE(3 downto 0) => rx_notintable_0(3 downto 0),
      RXOOBRESET => '0',
      RXOSHOLD => '0',
      RXOSOVRDEN => '0',
      RXOUTCLK => rx_out_clk_s,
      RXOUTCLKFABRIC => NLW_i_gtxe2_channel_RXOUTCLKFABRIC_UNCONNECTED,
      RXOUTCLKPCS => NLW_i_gtxe2_channel_RXOUTCLKPCS_UNCONNECTED,
      RXOUTCLKSEL(2 downto 0) => up_rx_out_clk_sel_0(2 downto 0),
      RXPCOMMAALIGNEN => rx_calign_0,
      RXPCSRESET => '0',
      RXPD(1 downto 0) => B"00",
      RXPHALIGN => '0',
      RXPHALIGNDONE => NLW_i_gtxe2_channel_RXPHALIGNDONE_UNCONNECTED,
      RXPHALIGNEN => '0',
      RXPHDLYPD => '0',
      RXPHDLYRESET => '0',
      RXPHMONITOR(4 downto 0) => NLW_i_gtxe2_channel_RXPHMONITOR_UNCONNECTED(4 downto 0),
      RXPHOVRDEN => '0',
      RXPHSLIPMONITOR(4 downto 0) => NLW_i_gtxe2_channel_RXPHSLIPMONITOR_UNCONNECTED(4 downto 0),
      RXPMARESET => '0',
      RXPOLARITY => '0',
      RXPRBSCNTRESET => '0',
      RXPRBSERR => NLW_i_gtxe2_channel_RXPRBSERR_UNCONNECTED,
      RXPRBSSEL(2 downto 0) => B"000",
      RXQPIEN => '0',
      RXQPISENN => NLW_i_gtxe2_channel_RXQPISENN_UNCONNECTED,
      RXQPISENP => NLW_i_gtxe2_channel_RXQPISENP_UNCONNECTED,
      RXRATE(2 downto 0) => rx_rate_m2(2 downto 0),
      RXRATEDONE => NLW_i_gtxe2_channel_RXRATEDONE_UNCONNECTED,
      RXRESETDONE => rx_rst_done_s,
      RXSLIDE => '0',
      RXSTARTOFSEQ => NLW_i_gtxe2_channel_RXSTARTOFSEQ_UNCONNECTED,
      RXSTATUS(2 downto 0) => NLW_i_gtxe2_channel_RXSTATUS_UNCONNECTED(2 downto 0),
      RXSYSCLKSEL(1 downto 0) => up_rx_sys_clk_sel_0(1 downto 0),
      RXUSERRDY => up_rx_user_ready_0,
      RXUSRCLK => rx_clk_0,
      RXUSRCLK2 => rx_clk_0,
      RXVALID => NLW_i_gtxe2_channel_RXVALID_UNCONNECTED,
      SETERRSTATUS => '0',
      TSTIN(19 downto 0) => B"11111111111111111111",
      TSTOUT(9 downto 0) => NLW_i_gtxe2_channel_TSTOUT_UNCONNECTED(9 downto 0),
      TX8B10BBYPASS(7 downto 0) => B"00000000",
      TX8B10BEN => '1',
      TXBUFDIFFCTRL(2 downto 0) => B"100",
      TXBUFSTATUS(1 downto 0) => NLW_i_gtxe2_channel_TXBUFSTATUS_UNCONNECTED(1 downto 0),
      TXCHARDISPMODE(7 downto 0) => B"00000000",
      TXCHARDISPVAL(7 downto 0) => B"00000000",
      TXCHARISK(7 downto 4) => B"0000",
      TXCHARISK(3 downto 0) => tx_charisk_0(3 downto 0),
      TXCOMFINISH => NLW_i_gtxe2_channel_TXCOMFINISH_UNCONNECTED,
      TXCOMINIT => '0',
      TXCOMSAS => '0',
      TXCOMWAKE => '0',
      TXDATA(63 downto 32) => B"00000000000000000000000000000000",
      TXDATA(31 downto 0) => tx_data_0(31 downto 0),
      TXDEEMPH => '0',
      TXDETECTRX => '0',
      TXDIFFCTRL(3 downto 0) => up_tx_diffctrl_0(3 downto 0),
      TXDIFFPD => '0',
      TXDLYBYPASS => '1',
      TXDLYEN => '0',
      TXDLYHOLD => '0',
      TXDLYOVRDEN => '0',
      TXDLYSRESET => '0',
      TXDLYSRESETDONE => NLW_i_gtxe2_channel_TXDLYSRESETDONE_UNCONNECTED,
      TXDLYUPDOWN => '0',
      TXELECIDLE => '0',
      TXGEARBOXREADY => NLW_i_gtxe2_channel_TXGEARBOXREADY_UNCONNECTED,
      TXHEADER(2 downto 0) => B"000",
      TXINHIBIT => '0',
      TXMAINCURSOR(6 downto 0) => B"0000000",
      TXMARGIN(2 downto 0) => B"000",
      TXOUTCLK => tx_out_clk_s,
      TXOUTCLKFABRIC => NLW_i_gtxe2_channel_TXOUTCLKFABRIC_UNCONNECTED,
      TXOUTCLKPCS => NLW_i_gtxe2_channel_TXOUTCLKPCS_UNCONNECTED,
      TXOUTCLKSEL(2 downto 0) => up_tx_out_clk_sel_0(2 downto 0),
      TXPCSRESET => '0',
      TXPD(1 downto 0) => B"00",
      TXPDELECIDLEMODE => '0',
      TXPHALIGN => '0',
      TXPHALIGNDONE => NLW_i_gtxe2_channel_TXPHALIGNDONE_UNCONNECTED,
      TXPHALIGNEN => '0',
      TXPHDLYPD => '0',
      TXPHDLYRESET => '0',
      TXPHDLYTSTCLK => '0',
      TXPHINIT => '0',
      TXPHINITDONE => NLW_i_gtxe2_channel_TXPHINITDONE_UNCONNECTED,
      TXPHOVRDEN => '0',
      TXPISOPD => '0',
      TXPMARESET => '0',
      TXPOLARITY => '0',
      TXPOSTCURSOR(4 downto 0) => up_tx_postcursor_0(4 downto 0),
      TXPOSTCURSORINV => '0',
      TXPRBSFORCEERR => '0',
      TXPRBSSEL(2 downto 0) => B"000",
      TXPRECURSOR(4 downto 0) => up_tx_precursor_0(4 downto 0),
      TXPRECURSORINV => '0',
      TXQPIBIASEN => '0',
      TXQPISENN => NLW_i_gtxe2_channel_TXQPISENN_UNCONNECTED,
      TXQPISENP => NLW_i_gtxe2_channel_TXQPISENP_UNCONNECTED,
      TXQPISTRONGPDOWN => '0',
      TXQPIWEAKPUP => '0',
      TXRATE(2 downto 0) => tx_rate_m2(2 downto 0),
      TXRATEDONE => NLW_i_gtxe2_channel_TXRATEDONE_UNCONNECTED,
      TXRESETDONE => tx_rst_done_s,
      TXSEQUENCE(6 downto 0) => B"0000000",
      TXSTARTSEQ => '0',
      TXSWING => '0',
      TXSYSCLKSEL(1 downto 0) => up_tx_sys_clk_sel_0(1 downto 0),
      TXUSERRDY => up_tx_user_ready_0,
      TXUSRCLK => tx_clk_0,
      TXUSRCLK2 => tx_clk_0
    );
i_rx_bufg: unisim.vcomponents.BUFG
     port map (
      I => rx_out_clk_s,
      O => rx_out_clk_0
    );
i_tx_bufg: unisim.vcomponents.BUFG
     port map (
      I => tx_out_clk_s,
      O => tx_out_clk_0
    );
\rx_rate_m1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_0,
      CE => '1',
      D => up_rx_rate_0(0),
      Q => rx_rate_m1(0),
      R => '0'
    );
\rx_rate_m1_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_0,
      CE => '1',
      D => up_rx_rate_0(1),
      Q => rx_rate_m1(1),
      R => '0'
    );
\rx_rate_m1_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_0,
      CE => '1',
      D => up_rx_rate_0(2),
      Q => rx_rate_m1(2),
      R => '0'
    );
\rx_rate_m2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_0,
      CE => '1',
      D => rx_rate_m1(0),
      Q => rx_rate_m2(0),
      R => '0'
    );
\rx_rate_m2_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_0,
      CE => '1',
      D => rx_rate_m1(1),
      Q => rx_rate_m2(1),
      R => '0'
    );
\rx_rate_m2_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_0,
      CE => '1',
      D => rx_rate_m1(2),
      Q => rx_rate_m2(2),
      R => '0'
    );
\tx_rate_m1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_0,
      CE => '1',
      D => up_tx_rate_0(0),
      Q => tx_rate_m1(0),
      R => '0'
    );
\tx_rate_m1_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_0,
      CE => '1',
      D => up_tx_rate_0(1),
      Q => tx_rate_m1(1),
      R => '0'
    );
\tx_rate_m1_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_0,
      CE => '1',
      D => up_tx_rate_0(2),
      Q => tx_rate_m1(2),
      R => '0'
    );
\tx_rate_m2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_0,
      CE => '1',
      D => tx_rate_m1(0),
      Q => tx_rate_m2(0),
      R => '0'
    );
\tx_rate_m2_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_0,
      CE => '1',
      D => tx_rate_m1(1),
      Q => tx_rate_m2(1),
      R => '0'
    );
\tx_rate_m2_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_0,
      CE => '1',
      D => tx_rate_m1(2),
      Q => tx_rate_m2(2),
      R => '0'
    );
\up_addr_int[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_0(0),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_0(0),
      I4 => up_es_addr_0(0),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_addr_int[0]_i_1_n_0\
    );
\up_addr_int[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_0(1),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_0(1),
      I4 => up_es_addr_0(1),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_addr_int[1]_i_1_n_0\
    );
\up_addr_int[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_0(2),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_0(2),
      I4 => up_es_addr_0(2),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_addr_int[2]_i_1_n_0\
    );
\up_addr_int[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_0(3),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_0(3),
      I4 => up_es_addr_0(3),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_addr_int[3]_i_1_n_0\
    );
\up_addr_int[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_0(4),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_0(4),
      I4 => up_es_addr_0(4),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_addr_int[4]_i_1_n_0\
    );
\up_addr_int[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_0(5),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_0(5),
      I4 => up_es_addr_0(5),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_addr_int[5]_i_1_n_0\
    );
\up_addr_int[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_0(6),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_0(6),
      I4 => up_es_addr_0(6),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_addr_int[6]_i_1_n_0\
    );
\up_addr_int[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_0(7),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_0(7),
      I4 => up_es_addr_0(7),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_addr_int[7]_i_1_n_0\
    );
\up_addr_int[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_0(8),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_0(8),
      I4 => up_es_addr_0(8),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_addr_int[8]_i_1_n_0\
    );
\up_addr_int[8]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => up_rx_enb_0,
      I1 => up_tx_enb_0,
      I2 => up_es_enb_0,
      I3 => p_0_in,
      O => up_sel_int(1)
    );
\up_addr_int[8]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => up_es_enb_0,
      I1 => p_0_in,
      I2 => up_rx_enb_0,
      O => up_sel_int(0)
    );
\up_addr_int[8]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => up_es_enb_0,
      I1 => p_0_in,
      O => \up_addr_int[8]_i_4_n_0\
    );
\up_addr_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_addr_int[0]_i_1_n_0\,
      Q => up_addr_int(0)
    );
\up_addr_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_addr_int[1]_i_1_n_0\,
      Q => up_addr_int(1)
    );
\up_addr_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_addr_int[2]_i_1_n_0\,
      Q => up_addr_int(2)
    );
\up_addr_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_addr_int[3]_i_1_n_0\,
      Q => up_addr_int(3)
    );
\up_addr_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_addr_int[4]_i_1_n_0\,
      Q => up_addr_int(4)
    );
\up_addr_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_addr_int[5]_i_1_n_0\,
      Q => up_addr_int(5)
    );
\up_addr_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_addr_int[6]_i_1_n_0\,
      Q => up_addr_int(6)
    );
\up_addr_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_addr_int[7]_i_1_n_0\,
      Q => up_addr_int(7)
    );
\up_addr_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_addr_int[8]_i_1_n_0\,
      Q => up_addr_int(8)
    );
up_enb_int_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0F0E"
    )
        port map (
      I0 => up_tx_enb_0,
      I1 => up_rx_enb_0,
      I2 => p_0_in,
      I3 => up_es_enb_0,
      O => up_enb_int1_out
    );
up_enb_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => up_enb_int1_out,
      Q => up_enb_int
    );
\up_es_rdata_int[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(0),
      O => \p_0_in__0\(0)
    );
\up_es_rdata_int[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(10),
      O => \p_0_in__0\(10)
    );
\up_es_rdata_int[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(11),
      O => \p_0_in__0\(11)
    );
\up_es_rdata_int[12]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(12),
      O => \p_0_in__0\(12)
    );
\up_es_rdata_int[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(13),
      O => \p_0_in__0\(13)
    );
\up_es_rdata_int[14]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(14),
      O => \p_0_in__0\(14)
    );
\up_es_rdata_int[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(15),
      O => \p_0_in__0\(15)
    );
\up_es_rdata_int[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(1),
      O => \p_0_in__0\(1)
    );
\up_es_rdata_int[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(2),
      O => \p_0_in__0\(2)
    );
\up_es_rdata_int[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(3),
      O => \p_0_in__0\(3)
    );
\up_es_rdata_int[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(4),
      O => \p_0_in__0\(4)
    );
\up_es_rdata_int[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(5),
      O => \p_0_in__0\(5)
    );
\up_es_rdata_int[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(6),
      O => \p_0_in__0\(6)
    );
\up_es_rdata_int[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(7),
      O => \p_0_in__0\(7)
    );
\up_es_rdata_int[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(8),
      O => \p_0_in__0\(8)
    );
\up_es_rdata_int[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(9),
      O => \p_0_in__0\(9)
    );
\up_es_rdata_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(0),
      Q => up_es_rdata_0(0)
    );
\up_es_rdata_int_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(10),
      Q => up_es_rdata_0(10)
    );
\up_es_rdata_int_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(11),
      Q => up_es_rdata_0(11)
    );
\up_es_rdata_int_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(12),
      Q => up_es_rdata_0(12)
    );
\up_es_rdata_int_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(13),
      Q => up_es_rdata_0(13)
    );
\up_es_rdata_int_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(14),
      Q => up_es_rdata_0(14)
    );
\up_es_rdata_int_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(15),
      Q => up_es_rdata_0(15)
    );
\up_es_rdata_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(1),
      Q => up_es_rdata_0(1)
    );
\up_es_rdata_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(2),
      Q => up_es_rdata_0(2)
    );
\up_es_rdata_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(3),
      Q => up_es_rdata_0(3)
    );
\up_es_rdata_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(4),
      Q => up_es_rdata_0(4)
    );
\up_es_rdata_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(5),
      Q => up_es_rdata_0(5)
    );
\up_es_rdata_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(6),
      Q => up_es_rdata_0(6)
    );
\up_es_rdata_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(7),
      Q => up_es_rdata_0(7)
    );
\up_es_rdata_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(8),
      Q => up_es_rdata_0(8)
    );
\up_es_rdata_int_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(9),
      Q => up_es_rdata_0(9)
    );
up_es_ready_int_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_ready_s,
      O => up_es_ready_int_i_1_n_0
    );
up_es_ready_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => up_es_ready_int_i_1_n_0,
      Q => up_es_ready_0
    );
\up_rx_rdata_int[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(0),
      O => \up_rx_rdata_int[0]_i_1_n_0\
    );
\up_rx_rdata_int[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(10),
      O => \up_rx_rdata_int[10]_i_1_n_0\
    );
\up_rx_rdata_int[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(11),
      O => \up_rx_rdata_int[11]_i_1_n_0\
    );
\up_rx_rdata_int[12]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(12),
      O => \up_rx_rdata_int[12]_i_1_n_0\
    );
\up_rx_rdata_int[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(13),
      O => \up_rx_rdata_int[13]_i_1_n_0\
    );
\up_rx_rdata_int[14]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(14),
      O => \up_rx_rdata_int[14]_i_1_n_0\
    );
\up_rx_rdata_int[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(15),
      O => \up_rx_rdata_int[15]_i_1_n_0\
    );
\up_rx_rdata_int[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(1),
      O => \up_rx_rdata_int[1]_i_1_n_0\
    );
\up_rx_rdata_int[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(2),
      O => \up_rx_rdata_int[2]_i_1_n_0\
    );
\up_rx_rdata_int[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(3),
      O => \up_rx_rdata_int[3]_i_1_n_0\
    );
\up_rx_rdata_int[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(4),
      O => \up_rx_rdata_int[4]_i_1_n_0\
    );
\up_rx_rdata_int[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(5),
      O => \up_rx_rdata_int[5]_i_1_n_0\
    );
\up_rx_rdata_int[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(6),
      O => \up_rx_rdata_int[6]_i_1_n_0\
    );
\up_rx_rdata_int[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(7),
      O => \up_rx_rdata_int[7]_i_1_n_0\
    );
\up_rx_rdata_int[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(8),
      O => \up_rx_rdata_int[8]_i_1_n_0\
    );
\up_rx_rdata_int[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(9),
      O => \up_rx_rdata_int[9]_i_1_n_0\
    );
\up_rx_rdata_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[0]_i_1_n_0\,
      Q => up_rx_rdata_0(0)
    );
\up_rx_rdata_int_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[10]_i_1_n_0\,
      Q => up_rx_rdata_0(10)
    );
\up_rx_rdata_int_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[11]_i_1_n_0\,
      Q => up_rx_rdata_0(11)
    );
\up_rx_rdata_int_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[12]_i_1_n_0\,
      Q => up_rx_rdata_0(12)
    );
\up_rx_rdata_int_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[13]_i_1_n_0\,
      Q => up_rx_rdata_0(13)
    );
\up_rx_rdata_int_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[14]_i_1_n_0\,
      Q => up_rx_rdata_0(14)
    );
\up_rx_rdata_int_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[15]_i_1_n_0\,
      Q => up_rx_rdata_0(15)
    );
\up_rx_rdata_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[1]_i_1_n_0\,
      Q => up_rx_rdata_0(1)
    );
\up_rx_rdata_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[2]_i_1_n_0\,
      Q => up_rx_rdata_0(2)
    );
\up_rx_rdata_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[3]_i_1_n_0\,
      Q => up_rx_rdata_0(3)
    );
\up_rx_rdata_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[4]_i_1_n_0\,
      Q => up_rx_rdata_0(4)
    );
\up_rx_rdata_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[5]_i_1_n_0\,
      Q => up_rx_rdata_0(5)
    );
\up_rx_rdata_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[6]_i_1_n_0\,
      Q => up_rx_rdata_0(6)
    );
\up_rx_rdata_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[7]_i_1_n_0\,
      Q => up_rx_rdata_0(7)
    );
\up_rx_rdata_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[8]_i_1_n_0\,
      Q => up_rx_rdata_0(8)
    );
\up_rx_rdata_int_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[9]_i_1_n_0\,
      Q => up_rx_rdata_0(9)
    );
up_rx_ready_int_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_ready_s,
      O => up_rx_ready_int_i_1_n_0
    );
up_rx_ready_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => up_rx_ready_int_i_1_n_0,
      Q => up_rx_ready_0
    );
up_rx_rst_done_m1_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => rx_rst_done_s,
      Q => up_rx_rst_done_m1
    );
up_rx_rst_done_m2_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => up_rx_rst_done_m1,
      Q => up_rx_rst_done_0
    );
\up_sel_int[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0F440044"
    )
        port map (
      I0 => up_es_enb_0,
      I1 => up_rx_enb_0,
      I2 => up_ready_s,
      I3 => p_0_in,
      I4 => \up_sel_int_reg_n_0_[0]\,
      O => \up_sel_int[0]_i_1_n_0\
    );
\up_sel_int[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00FF040400000404"
    )
        port map (
      I0 => up_rx_enb_0,
      I1 => up_tx_enb_0,
      I2 => up_es_enb_0,
      I3 => up_ready_s,
      I4 => p_0_in,
      I5 => \up_sel_int_reg_n_0_[1]\,
      O => \up_sel_int[1]_i_1_n_0\
    );
\up_sel_int[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00FFFEFE"
    )
        port map (
      I0 => up_tx_enb_0,
      I1 => up_rx_enb_0,
      I2 => up_es_enb_0,
      I3 => up_ready_s,
      I4 => p_0_in,
      O => \up_sel_int[2]_i_1_n_0\
    );
\up_sel_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_sel_int[0]_i_1_n_0\,
      Q => \up_sel_int_reg_n_0_[0]\
    );
\up_sel_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_sel_int[1]_i_1_n_0\,
      Q => \up_sel_int_reg_n_0_[1]\
    );
\up_sel_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_sel_int[2]_i_1_n_0\,
      Q => p_0_in
    );
\up_tx_rdata_int[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(0),
      O => \up_tx_rdata_int[0]_i_1_n_0\
    );
\up_tx_rdata_int[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(10),
      O => \up_tx_rdata_int[10]_i_1_n_0\
    );
\up_tx_rdata_int[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(11),
      O => \up_tx_rdata_int[11]_i_1_n_0\
    );
\up_tx_rdata_int[12]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(12),
      O => \up_tx_rdata_int[12]_i_1_n_0\
    );
\up_tx_rdata_int[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(13),
      O => \up_tx_rdata_int[13]_i_1_n_0\
    );
\up_tx_rdata_int[14]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(14),
      O => \up_tx_rdata_int[14]_i_1_n_0\
    );
\up_tx_rdata_int[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(15),
      O => \up_tx_rdata_int[15]_i_1_n_0\
    );
\up_tx_rdata_int[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(1),
      O => \up_tx_rdata_int[1]_i_1_n_0\
    );
\up_tx_rdata_int[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(2),
      O => \up_tx_rdata_int[2]_i_1_n_0\
    );
\up_tx_rdata_int[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(3),
      O => \up_tx_rdata_int[3]_i_1_n_0\
    );
\up_tx_rdata_int[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(4),
      O => \up_tx_rdata_int[4]_i_1_n_0\
    );
\up_tx_rdata_int[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(5),
      O => \up_tx_rdata_int[5]_i_1_n_0\
    );
\up_tx_rdata_int[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(6),
      O => \up_tx_rdata_int[6]_i_1_n_0\
    );
\up_tx_rdata_int[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(7),
      O => \up_tx_rdata_int[7]_i_1_n_0\
    );
\up_tx_rdata_int[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(8),
      O => \up_tx_rdata_int[8]_i_1_n_0\
    );
\up_tx_rdata_int[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(9),
      O => \up_tx_rdata_int[9]_i_1_n_0\
    );
\up_tx_rdata_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[0]_i_1_n_0\,
      Q => up_tx_rdata_0(0)
    );
\up_tx_rdata_int_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[10]_i_1_n_0\,
      Q => up_tx_rdata_0(10)
    );
\up_tx_rdata_int_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[11]_i_1_n_0\,
      Q => up_tx_rdata_0(11)
    );
\up_tx_rdata_int_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[12]_i_1_n_0\,
      Q => up_tx_rdata_0(12)
    );
\up_tx_rdata_int_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[13]_i_1_n_0\,
      Q => up_tx_rdata_0(13)
    );
\up_tx_rdata_int_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[14]_i_1_n_0\,
      Q => up_tx_rdata_0(14)
    );
\up_tx_rdata_int_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[15]_i_1_n_0\,
      Q => up_tx_rdata_0(15)
    );
\up_tx_rdata_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[1]_i_1_n_0\,
      Q => up_tx_rdata_0(1)
    );
\up_tx_rdata_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[2]_i_1_n_0\,
      Q => up_tx_rdata_0(2)
    );
\up_tx_rdata_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[3]_i_1_n_0\,
      Q => up_tx_rdata_0(3)
    );
\up_tx_rdata_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[4]_i_1_n_0\,
      Q => up_tx_rdata_0(4)
    );
\up_tx_rdata_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[5]_i_1_n_0\,
      Q => up_tx_rdata_0(5)
    );
\up_tx_rdata_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[6]_i_1_n_0\,
      Q => up_tx_rdata_0(6)
    );
\up_tx_rdata_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[7]_i_1_n_0\,
      Q => up_tx_rdata_0(7)
    );
\up_tx_rdata_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[8]_i_1_n_0\,
      Q => up_tx_rdata_0(8)
    );
\up_tx_rdata_int_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[9]_i_1_n_0\,
      Q => up_tx_rdata_0(9)
    );
up_tx_ready_int_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_ready_s,
      O => up_tx_ready_int_i_1_n_0
    );
up_tx_ready_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => up_tx_ready_int_i_1_n_0,
      Q => up_tx_ready_0
    );
up_tx_rst_done_m1_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => tx_rst_done_s,
      Q => up_tx_rst_done_m1
    );
up_tx_rst_done_m2_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => up_tx_rst_done_m1,
      Q => up_tx_rst_done_0
    );
\up_wdata_int[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_0(0),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_0(0),
      I4 => up_es_wdata_0(0),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_wdata_int[0]_i_1_n_0\
    );
\up_wdata_int[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_0(10),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_0(10),
      I4 => up_es_wdata_0(10),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_wdata_int[10]_i_1_n_0\
    );
\up_wdata_int[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_0(11),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_0(11),
      I4 => up_es_wdata_0(11),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_wdata_int[11]_i_1_n_0\
    );
\up_wdata_int[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_0(12),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_0(12),
      I4 => up_es_wdata_0(12),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_wdata_int[12]_i_1_n_0\
    );
\up_wdata_int[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_0(13),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_0(13),
      I4 => up_es_wdata_0(13),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_wdata_int[13]_i_1_n_0\
    );
\up_wdata_int[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_0(14),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_0(14),
      I4 => up_es_wdata_0(14),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_wdata_int[14]_i_1_n_0\
    );
\up_wdata_int[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_0(15),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_0(15),
      I4 => up_es_wdata_0(15),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_wdata_int[15]_i_1_n_0\
    );
\up_wdata_int[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_0(1),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_0(1),
      I4 => up_es_wdata_0(1),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_wdata_int[1]_i_1_n_0\
    );
\up_wdata_int[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_0(2),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_0(2),
      I4 => up_es_wdata_0(2),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_wdata_int[2]_i_1_n_0\
    );
\up_wdata_int[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_0(3),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_0(3),
      I4 => up_es_wdata_0(3),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_wdata_int[3]_i_1_n_0\
    );
\up_wdata_int[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_0(4),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_0(4),
      I4 => up_es_wdata_0(4),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_wdata_int[4]_i_1_n_0\
    );
\up_wdata_int[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_0(5),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_0(5),
      I4 => up_es_wdata_0(5),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_wdata_int[5]_i_1_n_0\
    );
\up_wdata_int[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_0(6),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_0(6),
      I4 => up_es_wdata_0(6),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_wdata_int[6]_i_1_n_0\
    );
\up_wdata_int[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_0(7),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_0(7),
      I4 => up_es_wdata_0(7),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_wdata_int[7]_i_1_n_0\
    );
\up_wdata_int[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_0(8),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_0(8),
      I4 => up_es_wdata_0(8),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_wdata_int[8]_i_1_n_0\
    );
\up_wdata_int[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_0(9),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_0(9),
      I4 => up_es_wdata_0(9),
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => \up_wdata_int[9]_i_1_n_0\
    );
\up_wdata_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[0]_i_1_n_0\,
      Q => up_wdata_int(0)
    );
\up_wdata_int_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[10]_i_1_n_0\,
      Q => up_wdata_int(10)
    );
\up_wdata_int_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[11]_i_1_n_0\,
      Q => up_wdata_int(11)
    );
\up_wdata_int_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[12]_i_1_n_0\,
      Q => up_wdata_int(12)
    );
\up_wdata_int_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[13]_i_1_n_0\,
      Q => up_wdata_int(13)
    );
\up_wdata_int_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[14]_i_1_n_0\,
      Q => up_wdata_int(14)
    );
\up_wdata_int_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[15]_i_1_n_0\,
      Q => up_wdata_int(15)
    );
\up_wdata_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[1]_i_1_n_0\,
      Q => up_wdata_int(1)
    );
\up_wdata_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[2]_i_1_n_0\,
      Q => up_wdata_int(2)
    );
\up_wdata_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[3]_i_1_n_0\,
      Q => up_wdata_int(3)
    );
\up_wdata_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[4]_i_1_n_0\,
      Q => up_wdata_int(4)
    );
\up_wdata_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[5]_i_1_n_0\,
      Q => up_wdata_int(5)
    );
\up_wdata_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[6]_i_1_n_0\,
      Q => up_wdata_int(6)
    );
\up_wdata_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[7]_i_1_n_0\,
      Q => up_wdata_int(7)
    );
\up_wdata_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[8]_i_1_n_0\,
      Q => up_wdata_int(8)
    );
\up_wdata_int_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[9]_i_1_n_0\,
      Q => up_wdata_int(9)
    );
\up_wr_int_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wr_0,
      I2 => up_sel_int(0),
      I3 => up_rx_wr_0,
      I4 => up_es_wr_0,
      I5 => \up_addr_int[8]_i_4_n_0\,
      O => up_wr_int2_out
    );
up_wr_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => up_wr_int2_out,
      Q => up_wr_int
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \util_adxcvr_0_util_adxcvr_xch__xdcDup__2\ is
  port (
    rx_out_clk_1 : out STD_LOGIC;
    tx_out_clk_1 : out STD_LOGIC;
    tx_1_n : out STD_LOGIC;
    tx_1_p : out STD_LOGIC;
    rx_data_1 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_charisk_1 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_1 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_1 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    up_es_ready_1 : out STD_LOGIC;
    up_rx_rst_done_1 : out STD_LOGIC;
    up_rx_ready_1 : out STD_LOGIC;
    up_tx_rst_done_1 : out STD_LOGIC;
    up_tx_ready_1 : out STD_LOGIC;
    up_rx_pll_locked_1 : out STD_LOGIC;
    up_tx_pll_locked_1 : out STD_LOGIC;
    up_es_rdata_1 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_1 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_1 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_clk : in STD_LOGIC;
    up_cpll_rst_1 : in STD_LOGIC;
    cpll_ref_clk_1 : in STD_LOGIC;
    up_rx_rst_1 : in STD_LOGIC;
    up_tx_rst_1 : in STD_LOGIC;
    rx_1_n : in STD_LOGIC;
    rx_1_p : in STD_LOGIC;
    qpll2ch_clk : in STD_LOGIC;
    qpll2ch_ref_clk : in STD_LOGIC;
    up_rx_lpm_dfe_n_1 : in STD_LOGIC;
    rx_calign_1 : in STD_LOGIC;
    up_rx_user_ready_1 : in STD_LOGIC;
    rx_clk_1 : in STD_LOGIC;
    up_tx_user_ready_1 : in STD_LOGIC;
    tx_clk_1 : in STD_LOGIC;
    up_rx_sys_clk_sel_1 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_sys_clk_sel_1 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_1 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_out_clk_sel_1 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_1 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    up_tx_postcursor_1 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_1 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    tx_data_1 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    tx_charisk_1 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    up_enb_int_reg_0 : in STD_LOGIC;
    qpll2ch_locked : in STD_LOGIC;
    up_tx_enb_1 : in STD_LOGIC;
    up_rx_enb_1 : in STD_LOGIC;
    up_es_enb_1 : in STD_LOGIC;
    up_rx_rate_1 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_rate_1 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_wdata_1 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_wdata_1 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_wdata_1 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_addr_1 : in STD_LOGIC_VECTOR ( 8 downto 0 );
    up_rx_addr_1 : in STD_LOGIC_VECTOR ( 8 downto 0 );
    up_es_addr_1 : in STD_LOGIC_VECTOR ( 8 downto 0 );
    up_tx_wr_1 : in STD_LOGIC;
    up_rx_wr_1 : in STD_LOGIC;
    up_es_wr_1 : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \util_adxcvr_0_util_adxcvr_xch__xdcDup__2\ : entity is "util_adxcvr_xch";
end \util_adxcvr_0_util_adxcvr_xch__xdcDup__2\;

architecture STRUCTURE of \util_adxcvr_0_util_adxcvr_xch__xdcDup__2\ is
  signal cpll_locked_s : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal \p_0_in__0\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal rx_out_clk_s : STD_LOGIC;
  signal rx_rate_m1 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal rx_rate_m2 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal rx_rst_done_s : STD_LOGIC;
  signal tx_out_clk_s : STD_LOGIC;
  signal tx_rate_m1 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal tx_rate_m2 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal tx_rst_done_s : STD_LOGIC;
  signal up_addr_int : STD_LOGIC_VECTOR ( 8 downto 0 );
  signal \up_addr_int[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_addr_int[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_addr_int[2]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_addr_int[3]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_addr_int[4]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_addr_int[5]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_addr_int[6]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_addr_int[7]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_addr_int[8]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_addr_int[8]_i_4__0_n_0\ : STD_LOGIC;
  signal up_enb_int : STD_LOGIC;
  signal up_enb_int1_out : STD_LOGIC;
  signal \up_es_ready_int_i_1__0_n_0\ : STD_LOGIC;
  signal up_rdata_s : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal up_ready_s : STD_LOGIC;
  signal \up_rx_rdata_int[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[10]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[11]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[12]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[13]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[14]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[15]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[2]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[3]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[4]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[5]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[6]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[7]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[8]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[9]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_rx_ready_int_i_1__0_n_0\ : STD_LOGIC;
  signal up_rx_rst_done_m1 : STD_LOGIC;
  signal up_sel_int : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \up_sel_int[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_sel_int[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_sel_int[2]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_sel_int_reg_n_0_[0]\ : STD_LOGIC;
  signal \up_sel_int_reg_n_0_[1]\ : STD_LOGIC;
  signal \up_tx_rdata_int[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[10]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[11]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[12]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[13]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[14]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[15]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[2]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[3]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[4]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[5]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[6]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[7]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[8]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[9]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_tx_ready_int_i_1__0_n_0\ : STD_LOGIC;
  signal up_tx_rst_done_m1 : STD_LOGIC;
  signal up_wdata_int : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \up_wdata_int[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_wdata_int[10]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_wdata_int[11]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_wdata_int[12]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_wdata_int[13]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_wdata_int[14]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_wdata_int[15]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_wdata_int[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_wdata_int[2]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_wdata_int[3]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_wdata_int[4]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_wdata_int[5]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_wdata_int[6]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_wdata_int[7]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_wdata_int[8]_i_1__0_n_0\ : STD_LOGIC;
  signal \up_wdata_int[9]_i_1__0_n_0\ : STD_LOGIC;
  signal up_wr_int : STD_LOGIC;
  signal up_wr_int2_out : STD_LOGIC;
  signal NLW_i_gtxe2_channel_CPLLFBCLKLOST_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_CPLLREFCLKLOST_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_EYESCANDATAERROR_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_GTREFCLKMONITOR_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_PHYSTATUS_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXBYTEISALIGNED_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXBYTEREALIGN_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCDRLOCK_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCHANBONDSEQ_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCHANISALIGNED_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCHANREALIGN_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCOMINITDET_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCOMMADET_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCOMSASDET_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCOMWAKEDET_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXDATAVALID_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXDLYSRESETDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXELECIDLE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXHEADERVALID_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXOUTCLKFABRIC_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXOUTCLKPCS_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXPHALIGNDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXPRBSERR_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXQPISENN_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXQPISENP_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXRATEDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXSTARTOFSEQ_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXVALID_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXCOMFINISH_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXDLYSRESETDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXGEARBOXREADY_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXOUTCLKFABRIC_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXOUTCLKPCS_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXPHALIGNDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXPHINITDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXQPISENN_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXQPISENP_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXRATEDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_DMONITOROUT_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_i_gtxe2_channel_PCSRSVDOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_i_gtxe2_channel_RXBUFSTATUS_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_i_gtxe2_channel_RXCHARISCOMMA_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_i_gtxe2_channel_RXCHARISK_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal NLW_i_gtxe2_channel_RXCHBONDO_UNCONNECTED : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal NLW_i_gtxe2_channel_RXCLKCORCNT_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_i_gtxe2_channel_RXDATA_UNCONNECTED : STD_LOGIC_VECTOR ( 63 downto 32 );
  signal NLW_i_gtxe2_channel_RXDISPERR_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal NLW_i_gtxe2_channel_RXHEADER_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_i_gtxe2_channel_RXMONITOROUT_UNCONNECTED : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal NLW_i_gtxe2_channel_RXNOTINTABLE_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal NLW_i_gtxe2_channel_RXPHMONITOR_UNCONNECTED : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal NLW_i_gtxe2_channel_RXPHSLIPMONITOR_UNCONNECTED : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal NLW_i_gtxe2_channel_RXSTATUS_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_i_gtxe2_channel_TSTOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal NLW_i_gtxe2_channel_TXBUFSTATUS_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute BOX_TYPE : string;
  attribute BOX_TYPE of i_gtxe2_channel : label is "PRIMITIVE";
  attribute BOX_TYPE of i_rx_bufg : label is "PRIMITIVE";
  attribute BOX_TYPE of i_tx_bufg : label is "PRIMITIVE";
  attribute ASYNC_REG : boolean;
  attribute ASYNC_REG of \rx_rate_m1_reg[0]\ : label is std.standard.true;
  attribute ASYNC_REG of \rx_rate_m1_reg[1]\ : label is std.standard.true;
  attribute ASYNC_REG of \rx_rate_m1_reg[2]\ : label is std.standard.true;
  attribute ASYNC_REG of \rx_rate_m2_reg[0]\ : label is std.standard.true;
  attribute ASYNC_REG of \rx_rate_m2_reg[1]\ : label is std.standard.true;
  attribute ASYNC_REG of \rx_rate_m2_reg[2]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m1_reg[0]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m1_reg[1]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m1_reg[2]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m2_reg[0]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m2_reg[1]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m2_reg[2]\ : label is std.standard.true;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \up_addr_int[8]_i_2__0\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \up_addr_int[8]_i_3__0\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \up_addr_int[8]_i_4__0\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \up_enb_int_i_1__0\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \up_es_rdata_int[0]_i_1__0\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \up_es_rdata_int[10]_i_1__0\ : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \up_es_rdata_int[11]_i_1__0\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \up_es_rdata_int[12]_i_1__0\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \up_es_rdata_int[13]_i_1__0\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \up_es_rdata_int[14]_i_1__0\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \up_es_rdata_int[15]_i_1__0\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \up_es_rdata_int[1]_i_1__0\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \up_es_rdata_int[2]_i_1__0\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \up_es_rdata_int[3]_i_1__0\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \up_es_rdata_int[4]_i_1__0\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \up_es_rdata_int[5]_i_1__0\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \up_es_rdata_int[6]_i_1__0\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \up_es_rdata_int[7]_i_1__0\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \up_es_rdata_int[8]_i_1__0\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \up_es_rdata_int[9]_i_1__0\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \up_es_ready_int_i_1__0\ : label is "soft_lutpair47";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[0]_i_1__0\ : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[10]_i_1__0\ : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[11]_i_1__0\ : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[12]_i_1__0\ : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[13]_i_1__0\ : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[14]_i_1__0\ : label is "soft_lutpair55";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[15]_i_1__0\ : label is "soft_lutpair55";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[1]_i_1__0\ : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[2]_i_1__0\ : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[3]_i_1__0\ : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[4]_i_1__0\ : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[5]_i_1__0\ : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[6]_i_1__0\ : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[7]_i_1__0\ : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[8]_i_1__0\ : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[9]_i_1__0\ : label is "soft_lutpair53";
  attribute ASYNC_REG of up_rx_rst_done_m1_reg : label is std.standard.true;
  attribute ASYNC_REG of up_rx_rst_done_m2_reg : label is std.standard.true;
  attribute SOFT_HLUTNM of \up_sel_int[0]_i_1__0\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \up_sel_int[2]_i_1__0\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[0]_i_1__0\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[10]_i_1__0\ : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[11]_i_1__0\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[12]_i_1__0\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[13]_i_1__0\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[14]_i_1__0\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[15]_i_1__0\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[1]_i_1__0\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[2]_i_1__0\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[3]_i_1__0\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[4]_i_1__0\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[5]_i_1__0\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[6]_i_1__0\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[7]_i_1__0\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[8]_i_1__0\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[9]_i_1__0\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \up_tx_ready_int_i_1__0\ : label is "soft_lutpair47";
  attribute ASYNC_REG of up_tx_rst_done_m1_reg : label is std.standard.true;
  attribute ASYNC_REG of up_tx_rst_done_m2_reg : label is std.standard.true;
begin
\/i_\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => up_rx_sys_clk_sel_1(0),
      I1 => qpll2ch_locked,
      I2 => up_rx_sys_clk_sel_1(1),
      I3 => cpll_locked_s,
      O => up_rx_pll_locked_1
    );
\/i___0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => up_tx_sys_clk_sel_1(0),
      I1 => qpll2ch_locked,
      I2 => up_tx_sys_clk_sel_1(1),
      I3 => cpll_locked_s,
      O => up_tx_pll_locked_1
    );
i_gtxe2_channel: unisim.vcomponents.GTXE2_CHANNEL
    generic map(
      ALIGN_COMMA_DOUBLE => "FALSE",
      ALIGN_COMMA_ENABLE => B"1111111111",
      ALIGN_COMMA_WORD => 4,
      ALIGN_MCOMMA_DET => "TRUE",
      ALIGN_MCOMMA_VALUE => B"1010000011",
      ALIGN_PCOMMA_DET => "TRUE",
      ALIGN_PCOMMA_VALUE => B"0101111100",
      CBCC_DATA_SOURCE_SEL => "DECODED",
      CHAN_BOND_KEEP_ALIGN => "FALSE",
      CHAN_BOND_MAX_SKEW => 1,
      CHAN_BOND_SEQ_1_1 => B"0000000000",
      CHAN_BOND_SEQ_1_2 => B"0000000000",
      CHAN_BOND_SEQ_1_3 => B"0000000000",
      CHAN_BOND_SEQ_1_4 => B"0000000000",
      CHAN_BOND_SEQ_1_ENABLE => B"1111",
      CHAN_BOND_SEQ_2_1 => B"0000000000",
      CHAN_BOND_SEQ_2_2 => B"0000000000",
      CHAN_BOND_SEQ_2_3 => B"0000000000",
      CHAN_BOND_SEQ_2_4 => B"0000000000",
      CHAN_BOND_SEQ_2_ENABLE => B"1111",
      CHAN_BOND_SEQ_2_USE => "FALSE",
      CHAN_BOND_SEQ_LEN => 1,
      CLK_CORRECT_USE => "FALSE",
      CLK_COR_KEEP_IDLE => "FALSE",
      CLK_COR_MAX_LAT => 12,
      CLK_COR_MIN_LAT => 8,
      CLK_COR_PRECEDENCE => "TRUE",
      CLK_COR_REPEAT_WAIT => 0,
      CLK_COR_SEQ_1_1 => B"0100000000",
      CLK_COR_SEQ_1_2 => B"0000000000",
      CLK_COR_SEQ_1_3 => B"0000000000",
      CLK_COR_SEQ_1_4 => B"0000000000",
      CLK_COR_SEQ_1_ENABLE => B"1111",
      CLK_COR_SEQ_2_1 => B"0100000000",
      CLK_COR_SEQ_2_2 => B"0000000000",
      CLK_COR_SEQ_2_3 => B"0000000000",
      CLK_COR_SEQ_2_4 => B"0000000000",
      CLK_COR_SEQ_2_ENABLE => B"1111",
      CLK_COR_SEQ_2_USE => "FALSE",
      CLK_COR_SEQ_LEN => 1,
      CPLL_CFG => X"BC07DC",
      CPLL_FBDIV => 2,
      CPLL_FBDIV_45 => 5,
      CPLL_INIT_CFG => X"00001E",
      CPLL_LOCK_CFG => X"01E8",
      CPLL_REFCLK_DIV => 1,
      DEC_MCOMMA_DETECT => "TRUE",
      DEC_PCOMMA_DETECT => "TRUE",
      DEC_VALID_COMMA_ONLY => "FALSE",
      DMONITOR_CFG => X"000A00",
      ES_CONTROL => B"000000",
      ES_ERRDET_EN => "TRUE",
      ES_EYE_SCAN_EN => "TRUE",
      ES_HORZ_OFFSET => X"000",
      ES_PMA_CFG => B"0000000000",
      ES_PRESCALE => B"00000",
      ES_QUALIFIER => X"00000000000000000000",
      ES_QUAL_MASK => X"FFFFFFFFFFFFFFFFFFFF",
      ES_SDATA_MASK => X"FFFFFFFFFF0000000000",
      ES_VERT_OFFSET => B"000000000",
      FTS_DESKEW_SEQ_ENABLE => B"1111",
      FTS_LANE_DESKEW_CFG => B"1111",
      FTS_LANE_DESKEW_EN => "FALSE",
      GEARBOX_MODE => B"000",
      IS_CPLLLOCKDETCLK_INVERTED => '0',
      IS_DRPCLK_INVERTED => '0',
      IS_GTGREFCLK_INVERTED => '0',
      IS_RXUSRCLK2_INVERTED => '0',
      IS_RXUSRCLK_INVERTED => '0',
      IS_TXPHDLYTSTCLK_INVERTED => '0',
      IS_TXUSRCLK2_INVERTED => '0',
      IS_TXUSRCLK_INVERTED => '0',
      OUTREFCLK_SEL_INV => B"11",
      PCS_PCIE_EN => "FALSE",
      PCS_RSVD_ATTR => X"000000000000",
      PD_TRANS_TIME_FROM_P2 => X"03C",
      PD_TRANS_TIME_NONE_P2 => X"3C",
      PD_TRANS_TIME_TO_P2 => X"64",
      PMA_RSV => X"001E7080",
      PMA_RSV2 => X"2070",
      PMA_RSV3 => B"00",
      PMA_RSV4 => X"00000000",
      RXBUFRESET_TIME => B"00001",
      RXBUF_ADDR_MODE => "FAST",
      RXBUF_EIDLE_HI_CNT => B"1000",
      RXBUF_EIDLE_LO_CNT => B"0000",
      RXBUF_EN => "TRUE",
      RXBUF_RESET_ON_CB_CHANGE => "TRUE",
      RXBUF_RESET_ON_COMMAALIGN => "FALSE",
      RXBUF_RESET_ON_EIDLE => "FALSE",
      RXBUF_RESET_ON_RATE_CHANGE => "TRUE",
      RXBUF_THRESH_OVFLW => 57,
      RXBUF_THRESH_OVRD => "TRUE",
      RXBUF_THRESH_UNDFLW => 3,
      RXCDRFREQRESET_TIME => B"00001",
      RXCDRPHRESET_TIME => B"00001",
      RXCDR_CFG => X"0B000023FF10400020",
      RXCDR_FR_RESET_ON_EIDLE => '0',
      RXCDR_HOLD_DURING_EIDLE => '0',
      RXCDR_LOCK_CFG => B"010101",
      RXCDR_PH_RESET_ON_EIDLE => '0',
      RXDFELPMRESET_TIME => B"0001111",
      RXDLY_CFG => X"001F",
      RXDLY_LCFG => X"030",
      RXDLY_TAP_CFG => X"0000",
      RXGEARBOX_EN => "FALSE",
      RXISCANRESET_TIME => B"00001",
      RXLPM_HF_CFG => B"00000011110000",
      RXLPM_LF_CFG => B"00000011110000",
      RXOOB_CFG => B"0000110",
      RXOUT_DIV => 1,
      RXPCSRESET_TIME => B"00001",
      RXPHDLY_CFG => X"084020",
      RXPH_CFG => X"000000",
      RXPH_MONITOR_SEL => B"00000",
      RXPMARESET_TIME => B"00011",
      RXPRBS_ERR_LOOPBACK => '0',
      RXSLIDE_AUTO_WAIT => 7,
      RXSLIDE_MODE => "OFF",
      RX_BIAS_CFG => B"000000000100",
      RX_BUFFER_CFG => B"000000",
      RX_CLK25_DIV => 20,
      RX_CLKMUX_PD => '1',
      RX_CM_SEL => B"11",
      RX_CM_TRIM => B"010",
      RX_DATA_WIDTH => 40,
      RX_DDI_SEL => B"000000",
      RX_DEBUG_CFG => B"000000000000",
      RX_DEFER_RESET_BUF_EN => "TRUE",
      RX_DFE_GAIN_CFG => X"020FEA",
      RX_DFE_H2_CFG => B"000000000000",
      RX_DFE_H3_CFG => B"000001000000",
      RX_DFE_H4_CFG => B"00011110000",
      RX_DFE_H5_CFG => B"00011100000",
      RX_DFE_KL_CFG => B"0000011111110",
      RX_DFE_KL_CFG2 => X"301148AC",
      RX_DFE_LPM_CFG => X"0104",
      RX_DFE_LPM_HOLD_DURING_EIDLE => '0',
      RX_DFE_UT_CFG => B"10001111000000000",
      RX_DFE_VP_CFG => B"00011111100000011",
      RX_DFE_XYD_CFG => B"0000000000000",
      RX_DISPERR_SEQ_MATCH => "TRUE",
      RX_INT_DATAWIDTH => 1,
      RX_OS_CFG => B"0000010000000",
      RX_SIG_VALID_DLY => 10,
      RX_XCLK_SEL => "RXREC",
      SAS_MAX_COM => 64,
      SAS_MIN_COM => 36,
      SATA_BURST_SEQ_LEN => B"0101",
      SATA_BURST_VAL => B"111",
      SATA_CPLL_CFG => "VCO_3000MHZ",
      SATA_EIDLE_VAL => B"111",
      SATA_MAX_BURST => 8,
      SATA_MAX_INIT => 21,
      SATA_MAX_WAKE => 7,
      SATA_MIN_BURST => 4,
      SATA_MIN_INIT => 12,
      SATA_MIN_WAKE => 4,
      SHOW_REALIGN_COMMA => "TRUE",
      SIM_CPLLREFCLK_SEL => B"001",
      SIM_RECEIVER_DETECT_PASS => "TRUE",
      SIM_RESET_SPEEDUP => "TRUE",
      SIM_TX_EIDLE_DRIVE_LEVEL => "X",
      SIM_VERSION => "4.0",
      TERM_RCAL_CFG => B"10000",
      TERM_RCAL_OVRD => '0',
      TRANS_TIME_RATE => X"0E",
      TST_RSV => X"00000000",
      TXBUF_EN => "TRUE",
      TXBUF_RESET_ON_RATE_CHANGE => "TRUE",
      TXDLY_CFG => X"001F",
      TXDLY_LCFG => X"030",
      TXDLY_TAP_CFG => X"0000",
      TXGEARBOX_EN => "FALSE",
      TXOUT_DIV => 1,
      TXPCSRESET_TIME => B"00001",
      TXPHDLY_CFG => X"084020",
      TXPH_CFG => X"0780",
      TXPH_MONITOR_SEL => B"00000",
      TXPMARESET_TIME => B"00001",
      TX_CLK25_DIV => 20,
      TX_CLKMUX_PD => '1',
      TX_DATA_WIDTH => 40,
      TX_DEEMPH0 => B"00000",
      TX_DEEMPH1 => B"00000",
      TX_DRIVE_MODE => "DIRECT",
      TX_EIDLE_ASSERT_DELAY => B"110",
      TX_EIDLE_DEASSERT_DELAY => B"100",
      TX_INT_DATAWIDTH => 1,
      TX_LOOPBACK_DRIVE_HIZ => "FALSE",
      TX_MAINCURSOR_SEL => '0',
      TX_MARGIN_FULL_0 => B"1001110",
      TX_MARGIN_FULL_1 => B"1001001",
      TX_MARGIN_FULL_2 => B"1000101",
      TX_MARGIN_FULL_3 => B"1000010",
      TX_MARGIN_FULL_4 => B"1000000",
      TX_MARGIN_LOW_0 => B"1000110",
      TX_MARGIN_LOW_1 => B"1000100",
      TX_MARGIN_LOW_2 => B"1000010",
      TX_MARGIN_LOW_3 => B"1000000",
      TX_MARGIN_LOW_4 => B"1000000",
      TX_PREDRIVER_MODE => '0',
      TX_QPI_STATUS_EN => '0',
      TX_RXDETECT_CFG => X"1832",
      TX_RXDETECT_REF => B"100",
      TX_XCLK_SEL => "TXOUT",
      UCODEER_CLR => '0'
    )
        port map (
      CFGRESET => '0',
      CLKRSVD(3 downto 0) => B"0000",
      CPLLFBCLKLOST => NLW_i_gtxe2_channel_CPLLFBCLKLOST_UNCONNECTED,
      CPLLLOCK => cpll_locked_s,
      CPLLLOCKDETCLK => up_clk,
      CPLLLOCKEN => '1',
      CPLLPD => '0',
      CPLLREFCLKLOST => NLW_i_gtxe2_channel_CPLLREFCLKLOST_UNCONNECTED,
      CPLLREFCLKSEL(2 downto 0) => B"001",
      CPLLRESET => up_cpll_rst_1,
      DMONITOROUT(7 downto 0) => NLW_i_gtxe2_channel_DMONITOROUT_UNCONNECTED(7 downto 0),
      DRPADDR(8 downto 0) => up_addr_int(8 downto 0),
      DRPCLK => up_clk,
      DRPDI(15 downto 0) => up_wdata_int(15 downto 0),
      DRPDO(15 downto 0) => up_rdata_s(15 downto 0),
      DRPEN => up_enb_int,
      DRPRDY => up_ready_s,
      DRPWE => up_wr_int,
      EYESCANDATAERROR => NLW_i_gtxe2_channel_EYESCANDATAERROR_UNCONNECTED,
      EYESCANMODE => '0',
      EYESCANRESET => '0',
      EYESCANTRIGGER => '0',
      GTGREFCLK => '0',
      GTNORTHREFCLK0 => '0',
      GTNORTHREFCLK1 => '0',
      GTREFCLK0 => cpll_ref_clk_1,
      GTREFCLK1 => '0',
      GTREFCLKMONITOR => NLW_i_gtxe2_channel_GTREFCLKMONITOR_UNCONNECTED,
      GTRESETSEL => '0',
      GTRSVD(15 downto 0) => B"0000000000000000",
      GTRXRESET => up_rx_rst_1,
      GTSOUTHREFCLK0 => '0',
      GTSOUTHREFCLK1 => '0',
      GTTXRESET => up_tx_rst_1,
      GTXRXN => rx_1_n,
      GTXRXP => rx_1_p,
      GTXTXN => tx_1_n,
      GTXTXP => tx_1_p,
      LOOPBACK(2 downto 0) => B"000",
      PCSRSVDIN(15 downto 0) => B"0000000000000000",
      PCSRSVDIN2(4 downto 0) => B"00000",
      PCSRSVDOUT(15 downto 0) => NLW_i_gtxe2_channel_PCSRSVDOUT_UNCONNECTED(15 downto 0),
      PHYSTATUS => NLW_i_gtxe2_channel_PHYSTATUS_UNCONNECTED,
      PMARSVDIN(4 downto 0) => B"00000",
      PMARSVDIN2(4 downto 0) => B"00000",
      QPLLCLK => qpll2ch_clk,
      QPLLREFCLK => qpll2ch_ref_clk,
      RESETOVRD => '0',
      RX8B10BEN => '1',
      RXBUFRESET => '0',
      RXBUFSTATUS(2 downto 0) => NLW_i_gtxe2_channel_RXBUFSTATUS_UNCONNECTED(2 downto 0),
      RXBYTEISALIGNED => NLW_i_gtxe2_channel_RXBYTEISALIGNED_UNCONNECTED,
      RXBYTEREALIGN => NLW_i_gtxe2_channel_RXBYTEREALIGN_UNCONNECTED,
      RXCDRFREQRESET => '0',
      RXCDRHOLD => '0',
      RXCDRLOCK => NLW_i_gtxe2_channel_RXCDRLOCK_UNCONNECTED,
      RXCDROVRDEN => '0',
      RXCDRRESET => '0',
      RXCDRRESETRSV => '0',
      RXCHANBONDSEQ => NLW_i_gtxe2_channel_RXCHANBONDSEQ_UNCONNECTED,
      RXCHANISALIGNED => NLW_i_gtxe2_channel_RXCHANISALIGNED_UNCONNECTED,
      RXCHANREALIGN => NLW_i_gtxe2_channel_RXCHANREALIGN_UNCONNECTED,
      RXCHARISCOMMA(7 downto 0) => NLW_i_gtxe2_channel_RXCHARISCOMMA_UNCONNECTED(7 downto 0),
      RXCHARISK(7 downto 4) => NLW_i_gtxe2_channel_RXCHARISK_UNCONNECTED(7 downto 4),
      RXCHARISK(3 downto 0) => rx_charisk_1(3 downto 0),
      RXCHBONDEN => '0',
      RXCHBONDI(4 downto 0) => B"00000",
      RXCHBONDLEVEL(2 downto 0) => B"000",
      RXCHBONDMASTER => '1',
      RXCHBONDO(4 downto 0) => NLW_i_gtxe2_channel_RXCHBONDO_UNCONNECTED(4 downto 0),
      RXCHBONDSLAVE => '0',
      RXCLKCORCNT(1 downto 0) => NLW_i_gtxe2_channel_RXCLKCORCNT_UNCONNECTED(1 downto 0),
      RXCOMINITDET => NLW_i_gtxe2_channel_RXCOMINITDET_UNCONNECTED,
      RXCOMMADET => NLW_i_gtxe2_channel_RXCOMMADET_UNCONNECTED,
      RXCOMMADETEN => '1',
      RXCOMSASDET => NLW_i_gtxe2_channel_RXCOMSASDET_UNCONNECTED,
      RXCOMWAKEDET => NLW_i_gtxe2_channel_RXCOMWAKEDET_UNCONNECTED,
      RXDATA(63 downto 32) => NLW_i_gtxe2_channel_RXDATA_UNCONNECTED(63 downto 32),
      RXDATA(31 downto 0) => rx_data_1(31 downto 0),
      RXDATAVALID => NLW_i_gtxe2_channel_RXDATAVALID_UNCONNECTED,
      RXDDIEN => '0',
      RXDFEAGCHOLD => '0',
      RXDFEAGCOVRDEN => '0',
      RXDFECM1EN => '0',
      RXDFELFHOLD => '0',
      RXDFELFOVRDEN => '0',
      RXDFELPMRESET => '0',
      RXDFETAP2HOLD => '0',
      RXDFETAP2OVRDEN => '0',
      RXDFETAP3HOLD => '0',
      RXDFETAP3OVRDEN => '0',
      RXDFETAP4HOLD => '0',
      RXDFETAP4OVRDEN => '0',
      RXDFETAP5HOLD => '0',
      RXDFETAP5OVRDEN => '0',
      RXDFEUTHOLD => '0',
      RXDFEUTOVRDEN => '0',
      RXDFEVPHOLD => '0',
      RXDFEVPOVRDEN => '0',
      RXDFEVSEN => '0',
      RXDFEXYDEN => '1',
      RXDFEXYDHOLD => '0',
      RXDFEXYDOVRDEN => '0',
      RXDISPERR(7 downto 4) => NLW_i_gtxe2_channel_RXDISPERR_UNCONNECTED(7 downto 4),
      RXDISPERR(3 downto 0) => rx_disperr_1(3 downto 0),
      RXDLYBYPASS => '1',
      RXDLYEN => '0',
      RXDLYOVRDEN => '0',
      RXDLYSRESET => '0',
      RXDLYSRESETDONE => NLW_i_gtxe2_channel_RXDLYSRESETDONE_UNCONNECTED,
      RXELECIDLE => NLW_i_gtxe2_channel_RXELECIDLE_UNCONNECTED,
      RXELECIDLEMODE(1 downto 0) => B"11",
      RXGEARBOXSLIP => '0',
      RXHEADER(2 downto 0) => NLW_i_gtxe2_channel_RXHEADER_UNCONNECTED(2 downto 0),
      RXHEADERVALID => NLW_i_gtxe2_channel_RXHEADERVALID_UNCONNECTED,
      RXLPMEN => up_rx_lpm_dfe_n_1,
      RXLPMHFHOLD => '0',
      RXLPMHFOVRDEN => '0',
      RXLPMLFHOLD => '0',
      RXLPMLFKLOVRDEN => '0',
      RXMCOMMAALIGNEN => rx_calign_1,
      RXMONITOROUT(6 downto 0) => NLW_i_gtxe2_channel_RXMONITOROUT_UNCONNECTED(6 downto 0),
      RXMONITORSEL(1 downto 0) => B"00",
      RXNOTINTABLE(7 downto 4) => NLW_i_gtxe2_channel_RXNOTINTABLE_UNCONNECTED(7 downto 4),
      RXNOTINTABLE(3 downto 0) => rx_notintable_1(3 downto 0),
      RXOOBRESET => '0',
      RXOSHOLD => '0',
      RXOSOVRDEN => '0',
      RXOUTCLK => rx_out_clk_s,
      RXOUTCLKFABRIC => NLW_i_gtxe2_channel_RXOUTCLKFABRIC_UNCONNECTED,
      RXOUTCLKPCS => NLW_i_gtxe2_channel_RXOUTCLKPCS_UNCONNECTED,
      RXOUTCLKSEL(2 downto 0) => up_rx_out_clk_sel_1(2 downto 0),
      RXPCOMMAALIGNEN => rx_calign_1,
      RXPCSRESET => '0',
      RXPD(1 downto 0) => B"00",
      RXPHALIGN => '0',
      RXPHALIGNDONE => NLW_i_gtxe2_channel_RXPHALIGNDONE_UNCONNECTED,
      RXPHALIGNEN => '0',
      RXPHDLYPD => '0',
      RXPHDLYRESET => '0',
      RXPHMONITOR(4 downto 0) => NLW_i_gtxe2_channel_RXPHMONITOR_UNCONNECTED(4 downto 0),
      RXPHOVRDEN => '0',
      RXPHSLIPMONITOR(4 downto 0) => NLW_i_gtxe2_channel_RXPHSLIPMONITOR_UNCONNECTED(4 downto 0),
      RXPMARESET => '0',
      RXPOLARITY => '0',
      RXPRBSCNTRESET => '0',
      RXPRBSERR => NLW_i_gtxe2_channel_RXPRBSERR_UNCONNECTED,
      RXPRBSSEL(2 downto 0) => B"000",
      RXQPIEN => '0',
      RXQPISENN => NLW_i_gtxe2_channel_RXQPISENN_UNCONNECTED,
      RXQPISENP => NLW_i_gtxe2_channel_RXQPISENP_UNCONNECTED,
      RXRATE(2 downto 0) => rx_rate_m2(2 downto 0),
      RXRATEDONE => NLW_i_gtxe2_channel_RXRATEDONE_UNCONNECTED,
      RXRESETDONE => rx_rst_done_s,
      RXSLIDE => '0',
      RXSTARTOFSEQ => NLW_i_gtxe2_channel_RXSTARTOFSEQ_UNCONNECTED,
      RXSTATUS(2 downto 0) => NLW_i_gtxe2_channel_RXSTATUS_UNCONNECTED(2 downto 0),
      RXSYSCLKSEL(1 downto 0) => up_rx_sys_clk_sel_1(1 downto 0),
      RXUSERRDY => up_rx_user_ready_1,
      RXUSRCLK => rx_clk_1,
      RXUSRCLK2 => rx_clk_1,
      RXVALID => NLW_i_gtxe2_channel_RXVALID_UNCONNECTED,
      SETERRSTATUS => '0',
      TSTIN(19 downto 0) => B"11111111111111111111",
      TSTOUT(9 downto 0) => NLW_i_gtxe2_channel_TSTOUT_UNCONNECTED(9 downto 0),
      TX8B10BBYPASS(7 downto 0) => B"00000000",
      TX8B10BEN => '1',
      TXBUFDIFFCTRL(2 downto 0) => B"100",
      TXBUFSTATUS(1 downto 0) => NLW_i_gtxe2_channel_TXBUFSTATUS_UNCONNECTED(1 downto 0),
      TXCHARDISPMODE(7 downto 0) => B"00000000",
      TXCHARDISPVAL(7 downto 0) => B"00000000",
      TXCHARISK(7 downto 4) => B"0000",
      TXCHARISK(3 downto 0) => tx_charisk_1(3 downto 0),
      TXCOMFINISH => NLW_i_gtxe2_channel_TXCOMFINISH_UNCONNECTED,
      TXCOMINIT => '0',
      TXCOMSAS => '0',
      TXCOMWAKE => '0',
      TXDATA(63 downto 32) => B"00000000000000000000000000000000",
      TXDATA(31 downto 0) => tx_data_1(31 downto 0),
      TXDEEMPH => '0',
      TXDETECTRX => '0',
      TXDIFFCTRL(3 downto 0) => up_tx_diffctrl_1(3 downto 0),
      TXDIFFPD => '0',
      TXDLYBYPASS => '1',
      TXDLYEN => '0',
      TXDLYHOLD => '0',
      TXDLYOVRDEN => '0',
      TXDLYSRESET => '0',
      TXDLYSRESETDONE => NLW_i_gtxe2_channel_TXDLYSRESETDONE_UNCONNECTED,
      TXDLYUPDOWN => '0',
      TXELECIDLE => '0',
      TXGEARBOXREADY => NLW_i_gtxe2_channel_TXGEARBOXREADY_UNCONNECTED,
      TXHEADER(2 downto 0) => B"000",
      TXINHIBIT => '0',
      TXMAINCURSOR(6 downto 0) => B"0000000",
      TXMARGIN(2 downto 0) => B"000",
      TXOUTCLK => tx_out_clk_s,
      TXOUTCLKFABRIC => NLW_i_gtxe2_channel_TXOUTCLKFABRIC_UNCONNECTED,
      TXOUTCLKPCS => NLW_i_gtxe2_channel_TXOUTCLKPCS_UNCONNECTED,
      TXOUTCLKSEL(2 downto 0) => up_tx_out_clk_sel_1(2 downto 0),
      TXPCSRESET => '0',
      TXPD(1 downto 0) => B"00",
      TXPDELECIDLEMODE => '0',
      TXPHALIGN => '0',
      TXPHALIGNDONE => NLW_i_gtxe2_channel_TXPHALIGNDONE_UNCONNECTED,
      TXPHALIGNEN => '0',
      TXPHDLYPD => '0',
      TXPHDLYRESET => '0',
      TXPHDLYTSTCLK => '0',
      TXPHINIT => '0',
      TXPHINITDONE => NLW_i_gtxe2_channel_TXPHINITDONE_UNCONNECTED,
      TXPHOVRDEN => '0',
      TXPISOPD => '0',
      TXPMARESET => '0',
      TXPOLARITY => '0',
      TXPOSTCURSOR(4 downto 0) => up_tx_postcursor_1(4 downto 0),
      TXPOSTCURSORINV => '0',
      TXPRBSFORCEERR => '0',
      TXPRBSSEL(2 downto 0) => B"000",
      TXPRECURSOR(4 downto 0) => up_tx_precursor_1(4 downto 0),
      TXPRECURSORINV => '0',
      TXQPIBIASEN => '0',
      TXQPISENN => NLW_i_gtxe2_channel_TXQPISENN_UNCONNECTED,
      TXQPISENP => NLW_i_gtxe2_channel_TXQPISENP_UNCONNECTED,
      TXQPISTRONGPDOWN => '0',
      TXQPIWEAKPUP => '0',
      TXRATE(2 downto 0) => tx_rate_m2(2 downto 0),
      TXRATEDONE => NLW_i_gtxe2_channel_TXRATEDONE_UNCONNECTED,
      TXRESETDONE => tx_rst_done_s,
      TXSEQUENCE(6 downto 0) => B"0000000",
      TXSTARTSEQ => '0',
      TXSWING => '0',
      TXSYSCLKSEL(1 downto 0) => up_tx_sys_clk_sel_1(1 downto 0),
      TXUSERRDY => up_tx_user_ready_1,
      TXUSRCLK => tx_clk_1,
      TXUSRCLK2 => tx_clk_1
    );
i_rx_bufg: unisim.vcomponents.BUFG
     port map (
      I => rx_out_clk_s,
      O => rx_out_clk_1
    );
i_tx_bufg: unisim.vcomponents.BUFG
     port map (
      I => tx_out_clk_s,
      O => tx_out_clk_1
    );
\rx_rate_m1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_1,
      CE => '1',
      D => up_rx_rate_1(0),
      Q => rx_rate_m1(0),
      R => '0'
    );
\rx_rate_m1_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_1,
      CE => '1',
      D => up_rx_rate_1(1),
      Q => rx_rate_m1(1),
      R => '0'
    );
\rx_rate_m1_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_1,
      CE => '1',
      D => up_rx_rate_1(2),
      Q => rx_rate_m1(2),
      R => '0'
    );
\rx_rate_m2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_1,
      CE => '1',
      D => rx_rate_m1(0),
      Q => rx_rate_m2(0),
      R => '0'
    );
\rx_rate_m2_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_1,
      CE => '1',
      D => rx_rate_m1(1),
      Q => rx_rate_m2(1),
      R => '0'
    );
\rx_rate_m2_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_1,
      CE => '1',
      D => rx_rate_m1(2),
      Q => rx_rate_m2(2),
      R => '0'
    );
\tx_rate_m1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_1,
      CE => '1',
      D => up_tx_rate_1(0),
      Q => tx_rate_m1(0),
      R => '0'
    );
\tx_rate_m1_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_1,
      CE => '1',
      D => up_tx_rate_1(1),
      Q => tx_rate_m1(1),
      R => '0'
    );
\tx_rate_m1_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_1,
      CE => '1',
      D => up_tx_rate_1(2),
      Q => tx_rate_m1(2),
      R => '0'
    );
\tx_rate_m2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_1,
      CE => '1',
      D => tx_rate_m1(0),
      Q => tx_rate_m2(0),
      R => '0'
    );
\tx_rate_m2_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_1,
      CE => '1',
      D => tx_rate_m1(1),
      Q => tx_rate_m2(1),
      R => '0'
    );
\tx_rate_m2_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_1,
      CE => '1',
      D => tx_rate_m1(2),
      Q => tx_rate_m2(2),
      R => '0'
    );
\up_addr_int[0]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_1(0),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_1(0),
      I4 => up_es_addr_1(0),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_addr_int[0]_i_1__0_n_0\
    );
\up_addr_int[1]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_1(1),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_1(1),
      I4 => up_es_addr_1(1),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_addr_int[1]_i_1__0_n_0\
    );
\up_addr_int[2]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_1(2),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_1(2),
      I4 => up_es_addr_1(2),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_addr_int[2]_i_1__0_n_0\
    );
\up_addr_int[3]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_1(3),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_1(3),
      I4 => up_es_addr_1(3),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_addr_int[3]_i_1__0_n_0\
    );
\up_addr_int[4]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_1(4),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_1(4),
      I4 => up_es_addr_1(4),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_addr_int[4]_i_1__0_n_0\
    );
\up_addr_int[5]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_1(5),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_1(5),
      I4 => up_es_addr_1(5),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_addr_int[5]_i_1__0_n_0\
    );
\up_addr_int[6]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_1(6),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_1(6),
      I4 => up_es_addr_1(6),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_addr_int[6]_i_1__0_n_0\
    );
\up_addr_int[7]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_1(7),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_1(7),
      I4 => up_es_addr_1(7),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_addr_int[7]_i_1__0_n_0\
    );
\up_addr_int[8]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_1(8),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_1(8),
      I4 => up_es_addr_1(8),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_addr_int[8]_i_1__0_n_0\
    );
\up_addr_int[8]_i_2__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => up_rx_enb_1,
      I1 => up_tx_enb_1,
      I2 => up_es_enb_1,
      I3 => p_0_in,
      O => up_sel_int(1)
    );
\up_addr_int[8]_i_3__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => up_es_enb_1,
      I1 => p_0_in,
      I2 => up_rx_enb_1,
      O => up_sel_int(0)
    );
\up_addr_int[8]_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => up_es_enb_1,
      I1 => p_0_in,
      O => \up_addr_int[8]_i_4__0_n_0\
    );
\up_addr_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_addr_int[0]_i_1__0_n_0\,
      Q => up_addr_int(0)
    );
\up_addr_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_addr_int[1]_i_1__0_n_0\,
      Q => up_addr_int(1)
    );
\up_addr_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_addr_int[2]_i_1__0_n_0\,
      Q => up_addr_int(2)
    );
\up_addr_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_addr_int[3]_i_1__0_n_0\,
      Q => up_addr_int(3)
    );
\up_addr_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_addr_int[4]_i_1__0_n_0\,
      Q => up_addr_int(4)
    );
\up_addr_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_addr_int[5]_i_1__0_n_0\,
      Q => up_addr_int(5)
    );
\up_addr_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_addr_int[6]_i_1__0_n_0\,
      Q => up_addr_int(6)
    );
\up_addr_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_addr_int[7]_i_1__0_n_0\,
      Q => up_addr_int(7)
    );
\up_addr_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_addr_int[8]_i_1__0_n_0\,
      Q => up_addr_int(8)
    );
\up_enb_int_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0F0E"
    )
        port map (
      I0 => up_tx_enb_1,
      I1 => up_rx_enb_1,
      I2 => p_0_in,
      I3 => up_es_enb_1,
      O => up_enb_int1_out
    );
up_enb_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => up_enb_int1_out,
      Q => up_enb_int
    );
\up_es_rdata_int[0]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(0),
      O => \p_0_in__0\(0)
    );
\up_es_rdata_int[10]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(10),
      O => \p_0_in__0\(10)
    );
\up_es_rdata_int[11]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(11),
      O => \p_0_in__0\(11)
    );
\up_es_rdata_int[12]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(12),
      O => \p_0_in__0\(12)
    );
\up_es_rdata_int[13]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(13),
      O => \p_0_in__0\(13)
    );
\up_es_rdata_int[14]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(14),
      O => \p_0_in__0\(14)
    );
\up_es_rdata_int[15]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(15),
      O => \p_0_in__0\(15)
    );
\up_es_rdata_int[1]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(1),
      O => \p_0_in__0\(1)
    );
\up_es_rdata_int[2]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(2),
      O => \p_0_in__0\(2)
    );
\up_es_rdata_int[3]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(3),
      O => \p_0_in__0\(3)
    );
\up_es_rdata_int[4]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(4),
      O => \p_0_in__0\(4)
    );
\up_es_rdata_int[5]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(5),
      O => \p_0_in__0\(5)
    );
\up_es_rdata_int[6]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(6),
      O => \p_0_in__0\(6)
    );
\up_es_rdata_int[7]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(7),
      O => \p_0_in__0\(7)
    );
\up_es_rdata_int[8]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(8),
      O => \p_0_in__0\(8)
    );
\up_es_rdata_int[9]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(9),
      O => \p_0_in__0\(9)
    );
\up_es_rdata_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \p_0_in__0\(0),
      Q => up_es_rdata_1(0)
    );
\up_es_rdata_int_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \p_0_in__0\(10),
      Q => up_es_rdata_1(10)
    );
\up_es_rdata_int_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \p_0_in__0\(11),
      Q => up_es_rdata_1(11)
    );
\up_es_rdata_int_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \p_0_in__0\(12),
      Q => up_es_rdata_1(12)
    );
\up_es_rdata_int_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \p_0_in__0\(13),
      Q => up_es_rdata_1(13)
    );
\up_es_rdata_int_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \p_0_in__0\(14),
      Q => up_es_rdata_1(14)
    );
\up_es_rdata_int_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \p_0_in__0\(15),
      Q => up_es_rdata_1(15)
    );
\up_es_rdata_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \p_0_in__0\(1),
      Q => up_es_rdata_1(1)
    );
\up_es_rdata_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \p_0_in__0\(2),
      Q => up_es_rdata_1(2)
    );
\up_es_rdata_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \p_0_in__0\(3),
      Q => up_es_rdata_1(3)
    );
\up_es_rdata_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \p_0_in__0\(4),
      Q => up_es_rdata_1(4)
    );
\up_es_rdata_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \p_0_in__0\(5),
      Q => up_es_rdata_1(5)
    );
\up_es_rdata_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \p_0_in__0\(6),
      Q => up_es_rdata_1(6)
    );
\up_es_rdata_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \p_0_in__0\(7),
      Q => up_es_rdata_1(7)
    );
\up_es_rdata_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \p_0_in__0\(8),
      Q => up_es_rdata_1(8)
    );
\up_es_rdata_int_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \p_0_in__0\(9),
      Q => up_es_rdata_1(9)
    );
\up_es_ready_int_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_ready_s,
      O => \up_es_ready_int_i_1__0_n_0\
    );
up_es_ready_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_es_ready_int_i_1__0_n_0\,
      Q => up_es_ready_1
    );
\up_rx_rdata_int[0]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(0),
      O => \up_rx_rdata_int[0]_i_1__0_n_0\
    );
\up_rx_rdata_int[10]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(10),
      O => \up_rx_rdata_int[10]_i_1__0_n_0\
    );
\up_rx_rdata_int[11]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(11),
      O => \up_rx_rdata_int[11]_i_1__0_n_0\
    );
\up_rx_rdata_int[12]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(12),
      O => \up_rx_rdata_int[12]_i_1__0_n_0\
    );
\up_rx_rdata_int[13]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(13),
      O => \up_rx_rdata_int[13]_i_1__0_n_0\
    );
\up_rx_rdata_int[14]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(14),
      O => \up_rx_rdata_int[14]_i_1__0_n_0\
    );
\up_rx_rdata_int[15]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(15),
      O => \up_rx_rdata_int[15]_i_1__0_n_0\
    );
\up_rx_rdata_int[1]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(1),
      O => \up_rx_rdata_int[1]_i_1__0_n_0\
    );
\up_rx_rdata_int[2]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(2),
      O => \up_rx_rdata_int[2]_i_1__0_n_0\
    );
\up_rx_rdata_int[3]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(3),
      O => \up_rx_rdata_int[3]_i_1__0_n_0\
    );
\up_rx_rdata_int[4]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(4),
      O => \up_rx_rdata_int[4]_i_1__0_n_0\
    );
\up_rx_rdata_int[5]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(5),
      O => \up_rx_rdata_int[5]_i_1__0_n_0\
    );
\up_rx_rdata_int[6]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(6),
      O => \up_rx_rdata_int[6]_i_1__0_n_0\
    );
\up_rx_rdata_int[7]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(7),
      O => \up_rx_rdata_int[7]_i_1__0_n_0\
    );
\up_rx_rdata_int[8]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(8),
      O => \up_rx_rdata_int[8]_i_1__0_n_0\
    );
\up_rx_rdata_int[9]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(9),
      O => \up_rx_rdata_int[9]_i_1__0_n_0\
    );
\up_rx_rdata_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_rx_rdata_int[0]_i_1__0_n_0\,
      Q => up_rx_rdata_1(0)
    );
\up_rx_rdata_int_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_rx_rdata_int[10]_i_1__0_n_0\,
      Q => up_rx_rdata_1(10)
    );
\up_rx_rdata_int_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_rx_rdata_int[11]_i_1__0_n_0\,
      Q => up_rx_rdata_1(11)
    );
\up_rx_rdata_int_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_rx_rdata_int[12]_i_1__0_n_0\,
      Q => up_rx_rdata_1(12)
    );
\up_rx_rdata_int_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_rx_rdata_int[13]_i_1__0_n_0\,
      Q => up_rx_rdata_1(13)
    );
\up_rx_rdata_int_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_rx_rdata_int[14]_i_1__0_n_0\,
      Q => up_rx_rdata_1(14)
    );
\up_rx_rdata_int_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_rx_rdata_int[15]_i_1__0_n_0\,
      Q => up_rx_rdata_1(15)
    );
\up_rx_rdata_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_rx_rdata_int[1]_i_1__0_n_0\,
      Q => up_rx_rdata_1(1)
    );
\up_rx_rdata_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_rx_rdata_int[2]_i_1__0_n_0\,
      Q => up_rx_rdata_1(2)
    );
\up_rx_rdata_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_rx_rdata_int[3]_i_1__0_n_0\,
      Q => up_rx_rdata_1(3)
    );
\up_rx_rdata_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_rx_rdata_int[4]_i_1__0_n_0\,
      Q => up_rx_rdata_1(4)
    );
\up_rx_rdata_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_rx_rdata_int[5]_i_1__0_n_0\,
      Q => up_rx_rdata_1(5)
    );
\up_rx_rdata_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_rx_rdata_int[6]_i_1__0_n_0\,
      Q => up_rx_rdata_1(6)
    );
\up_rx_rdata_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_rx_rdata_int[7]_i_1__0_n_0\,
      Q => up_rx_rdata_1(7)
    );
\up_rx_rdata_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_rx_rdata_int[8]_i_1__0_n_0\,
      Q => up_rx_rdata_1(8)
    );
\up_rx_rdata_int_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_rx_rdata_int[9]_i_1__0_n_0\,
      Q => up_rx_rdata_1(9)
    );
\up_rx_ready_int_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_ready_s,
      O => \up_rx_ready_int_i_1__0_n_0\
    );
up_rx_ready_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_rx_ready_int_i_1__0_n_0\,
      Q => up_rx_ready_1
    );
up_rx_rst_done_m1_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => rx_rst_done_s,
      Q => up_rx_rst_done_m1
    );
up_rx_rst_done_m2_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => up_rx_rst_done_m1,
      Q => up_rx_rst_done_1
    );
\up_sel_int[0]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0F440044"
    )
        port map (
      I0 => up_es_enb_1,
      I1 => up_rx_enb_1,
      I2 => up_ready_s,
      I3 => p_0_in,
      I4 => \up_sel_int_reg_n_0_[0]\,
      O => \up_sel_int[0]_i_1__0_n_0\
    );
\up_sel_int[1]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00FF040400000404"
    )
        port map (
      I0 => up_rx_enb_1,
      I1 => up_tx_enb_1,
      I2 => up_es_enb_1,
      I3 => up_ready_s,
      I4 => p_0_in,
      I5 => \up_sel_int_reg_n_0_[1]\,
      O => \up_sel_int[1]_i_1__0_n_0\
    );
\up_sel_int[2]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00FFFEFE"
    )
        port map (
      I0 => up_tx_enb_1,
      I1 => up_rx_enb_1,
      I2 => up_es_enb_1,
      I3 => up_ready_s,
      I4 => p_0_in,
      O => \up_sel_int[2]_i_1__0_n_0\
    );
\up_sel_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_sel_int[0]_i_1__0_n_0\,
      Q => \up_sel_int_reg_n_0_[0]\
    );
\up_sel_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_sel_int[1]_i_1__0_n_0\,
      Q => \up_sel_int_reg_n_0_[1]\
    );
\up_sel_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_sel_int[2]_i_1__0_n_0\,
      Q => p_0_in
    );
\up_tx_rdata_int[0]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(0),
      O => \up_tx_rdata_int[0]_i_1__0_n_0\
    );
\up_tx_rdata_int[10]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(10),
      O => \up_tx_rdata_int[10]_i_1__0_n_0\
    );
\up_tx_rdata_int[11]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(11),
      O => \up_tx_rdata_int[11]_i_1__0_n_0\
    );
\up_tx_rdata_int[12]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(12),
      O => \up_tx_rdata_int[12]_i_1__0_n_0\
    );
\up_tx_rdata_int[13]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(13),
      O => \up_tx_rdata_int[13]_i_1__0_n_0\
    );
\up_tx_rdata_int[14]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(14),
      O => \up_tx_rdata_int[14]_i_1__0_n_0\
    );
\up_tx_rdata_int[15]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(15),
      O => \up_tx_rdata_int[15]_i_1__0_n_0\
    );
\up_tx_rdata_int[1]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(1),
      O => \up_tx_rdata_int[1]_i_1__0_n_0\
    );
\up_tx_rdata_int[2]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(2),
      O => \up_tx_rdata_int[2]_i_1__0_n_0\
    );
\up_tx_rdata_int[3]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(3),
      O => \up_tx_rdata_int[3]_i_1__0_n_0\
    );
\up_tx_rdata_int[4]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(4),
      O => \up_tx_rdata_int[4]_i_1__0_n_0\
    );
\up_tx_rdata_int[5]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(5),
      O => \up_tx_rdata_int[5]_i_1__0_n_0\
    );
\up_tx_rdata_int[6]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(6),
      O => \up_tx_rdata_int[6]_i_1__0_n_0\
    );
\up_tx_rdata_int[7]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(7),
      O => \up_tx_rdata_int[7]_i_1__0_n_0\
    );
\up_tx_rdata_int[8]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(8),
      O => \up_tx_rdata_int[8]_i_1__0_n_0\
    );
\up_tx_rdata_int[9]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(9),
      O => \up_tx_rdata_int[9]_i_1__0_n_0\
    );
\up_tx_rdata_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_tx_rdata_int[0]_i_1__0_n_0\,
      Q => up_tx_rdata_1(0)
    );
\up_tx_rdata_int_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_tx_rdata_int[10]_i_1__0_n_0\,
      Q => up_tx_rdata_1(10)
    );
\up_tx_rdata_int_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_tx_rdata_int[11]_i_1__0_n_0\,
      Q => up_tx_rdata_1(11)
    );
\up_tx_rdata_int_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_tx_rdata_int[12]_i_1__0_n_0\,
      Q => up_tx_rdata_1(12)
    );
\up_tx_rdata_int_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_tx_rdata_int[13]_i_1__0_n_0\,
      Q => up_tx_rdata_1(13)
    );
\up_tx_rdata_int_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_tx_rdata_int[14]_i_1__0_n_0\,
      Q => up_tx_rdata_1(14)
    );
\up_tx_rdata_int_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_tx_rdata_int[15]_i_1__0_n_0\,
      Q => up_tx_rdata_1(15)
    );
\up_tx_rdata_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_tx_rdata_int[1]_i_1__0_n_0\,
      Q => up_tx_rdata_1(1)
    );
\up_tx_rdata_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_tx_rdata_int[2]_i_1__0_n_0\,
      Q => up_tx_rdata_1(2)
    );
\up_tx_rdata_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_tx_rdata_int[3]_i_1__0_n_0\,
      Q => up_tx_rdata_1(3)
    );
\up_tx_rdata_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_tx_rdata_int[4]_i_1__0_n_0\,
      Q => up_tx_rdata_1(4)
    );
\up_tx_rdata_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_tx_rdata_int[5]_i_1__0_n_0\,
      Q => up_tx_rdata_1(5)
    );
\up_tx_rdata_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_tx_rdata_int[6]_i_1__0_n_0\,
      Q => up_tx_rdata_1(6)
    );
\up_tx_rdata_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_tx_rdata_int[7]_i_1__0_n_0\,
      Q => up_tx_rdata_1(7)
    );
\up_tx_rdata_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_tx_rdata_int[8]_i_1__0_n_0\,
      Q => up_tx_rdata_1(8)
    );
\up_tx_rdata_int_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_tx_rdata_int[9]_i_1__0_n_0\,
      Q => up_tx_rdata_1(9)
    );
\up_tx_ready_int_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_ready_s,
      O => \up_tx_ready_int_i_1__0_n_0\
    );
up_tx_ready_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_tx_ready_int_i_1__0_n_0\,
      Q => up_tx_ready_1
    );
up_tx_rst_done_m1_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => tx_rst_done_s,
      Q => up_tx_rst_done_m1
    );
up_tx_rst_done_m2_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => up_tx_rst_done_m1,
      Q => up_tx_rst_done_1
    );
\up_wdata_int[0]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_1(0),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_1(0),
      I4 => up_es_wdata_1(0),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_wdata_int[0]_i_1__0_n_0\
    );
\up_wdata_int[10]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_1(10),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_1(10),
      I4 => up_es_wdata_1(10),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_wdata_int[10]_i_1__0_n_0\
    );
\up_wdata_int[11]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_1(11),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_1(11),
      I4 => up_es_wdata_1(11),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_wdata_int[11]_i_1__0_n_0\
    );
\up_wdata_int[12]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_1(12),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_1(12),
      I4 => up_es_wdata_1(12),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_wdata_int[12]_i_1__0_n_0\
    );
\up_wdata_int[13]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_1(13),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_1(13),
      I4 => up_es_wdata_1(13),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_wdata_int[13]_i_1__0_n_0\
    );
\up_wdata_int[14]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_1(14),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_1(14),
      I4 => up_es_wdata_1(14),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_wdata_int[14]_i_1__0_n_0\
    );
\up_wdata_int[15]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_1(15),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_1(15),
      I4 => up_es_wdata_1(15),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_wdata_int[15]_i_1__0_n_0\
    );
\up_wdata_int[1]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_1(1),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_1(1),
      I4 => up_es_wdata_1(1),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_wdata_int[1]_i_1__0_n_0\
    );
\up_wdata_int[2]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_1(2),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_1(2),
      I4 => up_es_wdata_1(2),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_wdata_int[2]_i_1__0_n_0\
    );
\up_wdata_int[3]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_1(3),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_1(3),
      I4 => up_es_wdata_1(3),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_wdata_int[3]_i_1__0_n_0\
    );
\up_wdata_int[4]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_1(4),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_1(4),
      I4 => up_es_wdata_1(4),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_wdata_int[4]_i_1__0_n_0\
    );
\up_wdata_int[5]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_1(5),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_1(5),
      I4 => up_es_wdata_1(5),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_wdata_int[5]_i_1__0_n_0\
    );
\up_wdata_int[6]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_1(6),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_1(6),
      I4 => up_es_wdata_1(6),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_wdata_int[6]_i_1__0_n_0\
    );
\up_wdata_int[7]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_1(7),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_1(7),
      I4 => up_es_wdata_1(7),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_wdata_int[7]_i_1__0_n_0\
    );
\up_wdata_int[8]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_1(8),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_1(8),
      I4 => up_es_wdata_1(8),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_wdata_int[8]_i_1__0_n_0\
    );
\up_wdata_int[9]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_1(9),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_1(9),
      I4 => up_es_wdata_1(9),
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => \up_wdata_int[9]_i_1__0_n_0\
    );
\up_wdata_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_wdata_int[0]_i_1__0_n_0\,
      Q => up_wdata_int(0)
    );
\up_wdata_int_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_wdata_int[10]_i_1__0_n_0\,
      Q => up_wdata_int(10)
    );
\up_wdata_int_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_wdata_int[11]_i_1__0_n_0\,
      Q => up_wdata_int(11)
    );
\up_wdata_int_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_wdata_int[12]_i_1__0_n_0\,
      Q => up_wdata_int(12)
    );
\up_wdata_int_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_wdata_int[13]_i_1__0_n_0\,
      Q => up_wdata_int(13)
    );
\up_wdata_int_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_wdata_int[14]_i_1__0_n_0\,
      Q => up_wdata_int(14)
    );
\up_wdata_int_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_wdata_int[15]_i_1__0_n_0\,
      Q => up_wdata_int(15)
    );
\up_wdata_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_wdata_int[1]_i_1__0_n_0\,
      Q => up_wdata_int(1)
    );
\up_wdata_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_wdata_int[2]_i_1__0_n_0\,
      Q => up_wdata_int(2)
    );
\up_wdata_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_wdata_int[3]_i_1__0_n_0\,
      Q => up_wdata_int(3)
    );
\up_wdata_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_wdata_int[4]_i_1__0_n_0\,
      Q => up_wdata_int(4)
    );
\up_wdata_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_wdata_int[5]_i_1__0_n_0\,
      Q => up_wdata_int(5)
    );
\up_wdata_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_wdata_int[6]_i_1__0_n_0\,
      Q => up_wdata_int(6)
    );
\up_wdata_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_wdata_int[7]_i_1__0_n_0\,
      Q => up_wdata_int(7)
    );
\up_wdata_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_wdata_int[8]_i_1__0_n_0\,
      Q => up_wdata_int(8)
    );
\up_wdata_int_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => \up_wdata_int[9]_i_1__0_n_0\,
      Q => up_wdata_int(9)
    );
\up_wr_int_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wr_1,
      I2 => up_sel_int(0),
      I3 => up_rx_wr_1,
      I4 => up_es_wr_1,
      I5 => \up_addr_int[8]_i_4__0_n_0\,
      O => up_wr_int2_out
    );
up_wr_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_enb_int_reg_0,
      D => up_wr_int2_out,
      Q => up_wr_int
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \util_adxcvr_0_util_adxcvr_xch__xdcDup__3\ is
  port (
    rx_out_clk_2 : out STD_LOGIC;
    tx_out_clk_2 : out STD_LOGIC;
    tx_2_n : out STD_LOGIC;
    tx_2_p : out STD_LOGIC;
    rx_data_2 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_charisk_2 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_2 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_2 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    up_es_ready_2 : out STD_LOGIC;
    up_rx_rst_done_2 : out STD_LOGIC;
    up_rx_ready_2 : out STD_LOGIC;
    up_tx_rst_done_2 : out STD_LOGIC;
    up_tx_ready_2 : out STD_LOGIC;
    up_rx_pll_locked_2 : out STD_LOGIC;
    up_tx_pll_locked_2 : out STD_LOGIC;
    up_es_rdata_2 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_2 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_2 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_clk : in STD_LOGIC;
    up_cpll_rst_2 : in STD_LOGIC;
    cpll_ref_clk_2 : in STD_LOGIC;
    up_rx_rst_2 : in STD_LOGIC;
    up_tx_rst_2 : in STD_LOGIC;
    rx_2_n : in STD_LOGIC;
    rx_2_p : in STD_LOGIC;
    qpll2ch_clk : in STD_LOGIC;
    qpll2ch_ref_clk : in STD_LOGIC;
    up_rx_lpm_dfe_n_2 : in STD_LOGIC;
    rx_calign_2 : in STD_LOGIC;
    up_rx_user_ready_2 : in STD_LOGIC;
    rx_clk_2 : in STD_LOGIC;
    up_tx_user_ready_2 : in STD_LOGIC;
    tx_clk_2 : in STD_LOGIC;
    up_rx_sys_clk_sel_2 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_sys_clk_sel_2 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_2 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_out_clk_sel_2 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_2 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    up_tx_postcursor_2 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_2 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    tx_data_2 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    tx_charisk_2 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    up_wr_int_reg_0 : in STD_LOGIC;
    qpll2ch_locked : in STD_LOGIC;
    up_tx_enb_2 : in STD_LOGIC;
    up_rx_enb_2 : in STD_LOGIC;
    up_es_enb_2 : in STD_LOGIC;
    up_rx_rate_2 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_rate_2 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_wdata_2 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_wdata_2 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_wdata_2 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_addr_2 : in STD_LOGIC_VECTOR ( 8 downto 0 );
    up_rx_addr_2 : in STD_LOGIC_VECTOR ( 8 downto 0 );
    up_es_addr_2 : in STD_LOGIC_VECTOR ( 8 downto 0 );
    up_tx_wr_2 : in STD_LOGIC;
    up_rx_wr_2 : in STD_LOGIC;
    up_es_wr_2 : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \util_adxcvr_0_util_adxcvr_xch__xdcDup__3\ : entity is "util_adxcvr_xch";
end \util_adxcvr_0_util_adxcvr_xch__xdcDup__3\;

architecture STRUCTURE of \util_adxcvr_0_util_adxcvr_xch__xdcDup__3\ is
  signal cpll_locked_s : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal \p_0_in__0\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal rx_out_clk_s : STD_LOGIC;
  signal rx_rate_m1 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal rx_rate_m2 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal rx_rst_done_s : STD_LOGIC;
  signal tx_out_clk_s : STD_LOGIC;
  signal tx_rate_m1 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal tx_rate_m2 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal tx_rst_done_s : STD_LOGIC;
  signal up_addr_int : STD_LOGIC_VECTOR ( 8 downto 0 );
  signal \up_addr_int[0]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_addr_int[1]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_addr_int[2]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_addr_int[3]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_addr_int[4]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_addr_int[5]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_addr_int[6]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_addr_int[7]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_addr_int[8]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_addr_int[8]_i_4__1_n_0\ : STD_LOGIC;
  signal up_enb_int : STD_LOGIC;
  signal up_enb_int1_out : STD_LOGIC;
  signal \up_es_ready_int_i_1__1_n_0\ : STD_LOGIC;
  signal up_rdata_s : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal up_ready_s : STD_LOGIC;
  signal \up_rx_rdata_int[0]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[10]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[11]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[12]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[13]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[14]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[15]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[1]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[2]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[3]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[4]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[5]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[6]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[7]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[8]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_rx_rdata_int[9]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_rx_ready_int_i_1__1_n_0\ : STD_LOGIC;
  signal up_rx_rst_done_m1 : STD_LOGIC;
  signal up_sel_int : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \up_sel_int[0]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_sel_int[1]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_sel_int[2]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_sel_int_reg_n_0_[0]\ : STD_LOGIC;
  signal \up_sel_int_reg_n_0_[1]\ : STD_LOGIC;
  signal \up_tx_rdata_int[0]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[10]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[11]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[12]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[13]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[14]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[15]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[1]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[2]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[3]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[4]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[5]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[6]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[7]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[8]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_tx_rdata_int[9]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_tx_ready_int_i_1__1_n_0\ : STD_LOGIC;
  signal up_tx_rst_done_m1 : STD_LOGIC;
  signal up_wdata_int : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \up_wdata_int[0]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[10]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[11]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[12]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[13]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[14]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[15]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[1]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[2]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[3]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[4]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[5]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[6]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[7]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[8]_i_1__1_n_0\ : STD_LOGIC;
  signal \up_wdata_int[9]_i_1__1_n_0\ : STD_LOGIC;
  signal up_wr_int : STD_LOGIC;
  signal up_wr_int2_out : STD_LOGIC;
  signal NLW_i_gtxe2_channel_CPLLFBCLKLOST_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_CPLLREFCLKLOST_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_EYESCANDATAERROR_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_GTREFCLKMONITOR_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_PHYSTATUS_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXBYTEISALIGNED_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXBYTEREALIGN_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCDRLOCK_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCHANBONDSEQ_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCHANISALIGNED_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCHANREALIGN_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCOMINITDET_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCOMMADET_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCOMSASDET_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXCOMWAKEDET_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXDATAVALID_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXDLYSRESETDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXELECIDLE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXHEADERVALID_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXOUTCLKFABRIC_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXOUTCLKPCS_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXPHALIGNDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXPRBSERR_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXQPISENN_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXQPISENP_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXRATEDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXSTARTOFSEQ_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_RXVALID_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXCOMFINISH_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXDLYSRESETDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXGEARBOXREADY_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXOUTCLKFABRIC_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXOUTCLKPCS_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXPHALIGNDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXPHINITDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXQPISENN_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXQPISENP_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_TXRATEDONE_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_channel_DMONITOROUT_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_i_gtxe2_channel_PCSRSVDOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_i_gtxe2_channel_RXBUFSTATUS_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_i_gtxe2_channel_RXCHARISCOMMA_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_i_gtxe2_channel_RXCHARISK_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal NLW_i_gtxe2_channel_RXCHBONDO_UNCONNECTED : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal NLW_i_gtxe2_channel_RXCLKCORCNT_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_i_gtxe2_channel_RXDATA_UNCONNECTED : STD_LOGIC_VECTOR ( 63 downto 32 );
  signal NLW_i_gtxe2_channel_RXDISPERR_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal NLW_i_gtxe2_channel_RXHEADER_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_i_gtxe2_channel_RXMONITOROUT_UNCONNECTED : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal NLW_i_gtxe2_channel_RXNOTINTABLE_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal NLW_i_gtxe2_channel_RXPHMONITOR_UNCONNECTED : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal NLW_i_gtxe2_channel_RXPHSLIPMONITOR_UNCONNECTED : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal NLW_i_gtxe2_channel_RXSTATUS_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_i_gtxe2_channel_TSTOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal NLW_i_gtxe2_channel_TXBUFSTATUS_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute BOX_TYPE : string;
  attribute BOX_TYPE of i_gtxe2_channel : label is "PRIMITIVE";
  attribute BOX_TYPE of i_rx_bufg : label is "PRIMITIVE";
  attribute BOX_TYPE of i_tx_bufg : label is "PRIMITIVE";
  attribute ASYNC_REG : boolean;
  attribute ASYNC_REG of \rx_rate_m1_reg[0]\ : label is std.standard.true;
  attribute ASYNC_REG of \rx_rate_m1_reg[1]\ : label is std.standard.true;
  attribute ASYNC_REG of \rx_rate_m1_reg[2]\ : label is std.standard.true;
  attribute ASYNC_REG of \rx_rate_m2_reg[0]\ : label is std.standard.true;
  attribute ASYNC_REG of \rx_rate_m2_reg[1]\ : label is std.standard.true;
  attribute ASYNC_REG of \rx_rate_m2_reg[2]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m1_reg[0]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m1_reg[1]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m1_reg[2]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m2_reg[0]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m2_reg[1]\ : label is std.standard.true;
  attribute ASYNC_REG of \tx_rate_m2_reg[2]\ : label is std.standard.true;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \up_addr_int[8]_i_2__1\ : label is "soft_lutpair60";
  attribute SOFT_HLUTNM of \up_addr_int[8]_i_3__1\ : label is "soft_lutpair57";
  attribute SOFT_HLUTNM of \up_addr_int[8]_i_4__1\ : label is "soft_lutpair60";
  attribute SOFT_HLUTNM of \up_enb_int_i_1__1\ : label is "soft_lutpair56";
  attribute SOFT_HLUTNM of \up_es_rdata_int[0]_i_1__1\ : label is "soft_lutpair61";
  attribute SOFT_HLUTNM of \up_es_rdata_int[10]_i_1__1\ : label is "soft_lutpair69";
  attribute SOFT_HLUTNM of \up_es_rdata_int[11]_i_1__1\ : label is "soft_lutpair70";
  attribute SOFT_HLUTNM of \up_es_rdata_int[12]_i_1__1\ : label is "soft_lutpair71";
  attribute SOFT_HLUTNM of \up_es_rdata_int[13]_i_1__1\ : label is "soft_lutpair72";
  attribute SOFT_HLUTNM of \up_es_rdata_int[14]_i_1__1\ : label is "soft_lutpair73";
  attribute SOFT_HLUTNM of \up_es_rdata_int[15]_i_1__1\ : label is "soft_lutpair74";
  attribute SOFT_HLUTNM of \up_es_rdata_int[1]_i_1__1\ : label is "soft_lutpair62";
  attribute SOFT_HLUTNM of \up_es_rdata_int[2]_i_1__1\ : label is "soft_lutpair63";
  attribute SOFT_HLUTNM of \up_es_rdata_int[3]_i_1__1\ : label is "soft_lutpair64";
  attribute SOFT_HLUTNM of \up_es_rdata_int[4]_i_1__1\ : label is "soft_lutpair65";
  attribute SOFT_HLUTNM of \up_es_rdata_int[5]_i_1__1\ : label is "soft_lutpair66";
  attribute SOFT_HLUTNM of \up_es_rdata_int[6]_i_1__1\ : label is "soft_lutpair67";
  attribute SOFT_HLUTNM of \up_es_rdata_int[7]_i_1__1\ : label is "soft_lutpair59";
  attribute SOFT_HLUTNM of \up_es_rdata_int[8]_i_1__1\ : label is "soft_lutpair58";
  attribute SOFT_HLUTNM of \up_es_rdata_int[9]_i_1__1\ : label is "soft_lutpair68";
  attribute SOFT_HLUTNM of \up_es_ready_int_i_1__1\ : label is "soft_lutpair75";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[0]_i_1__1\ : label is "soft_lutpair76";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[10]_i_1__1\ : label is "soft_lutpair82";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[11]_i_1__1\ : label is "soft_lutpair80";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[12]_i_1__1\ : label is "soft_lutpair81";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[13]_i_1__1\ : label is "soft_lutpair82";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[14]_i_1__1\ : label is "soft_lutpair83";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[15]_i_1__1\ : label is "soft_lutpair83";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[1]_i_1__1\ : label is "soft_lutpair77";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[2]_i_1__1\ : label is "soft_lutpair78";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[3]_i_1__1\ : label is "soft_lutpair78";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[4]_i_1__1\ : label is "soft_lutpair76";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[5]_i_1__1\ : label is "soft_lutpair77";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[6]_i_1__1\ : label is "soft_lutpair79";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[7]_i_1__1\ : label is "soft_lutpair79";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[8]_i_1__1\ : label is "soft_lutpair80";
  attribute SOFT_HLUTNM of \up_rx_rdata_int[9]_i_1__1\ : label is "soft_lutpair81";
  attribute ASYNC_REG of up_rx_rst_done_m1_reg : label is std.standard.true;
  attribute ASYNC_REG of up_rx_rst_done_m2_reg : label is std.standard.true;
  attribute SOFT_HLUTNM of \up_sel_int[0]_i_1__1\ : label is "soft_lutpair57";
  attribute SOFT_HLUTNM of \up_sel_int[2]_i_1__1\ : label is "soft_lutpair56";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[0]_i_1__1\ : label is "soft_lutpair61";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[10]_i_1__1\ : label is "soft_lutpair69";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[11]_i_1__1\ : label is "soft_lutpair70";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[12]_i_1__1\ : label is "soft_lutpair71";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[13]_i_1__1\ : label is "soft_lutpair72";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[14]_i_1__1\ : label is "soft_lutpair73";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[15]_i_1__1\ : label is "soft_lutpair74";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[1]_i_1__1\ : label is "soft_lutpair62";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[2]_i_1__1\ : label is "soft_lutpair63";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[3]_i_1__1\ : label is "soft_lutpair64";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[4]_i_1__1\ : label is "soft_lutpair65";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[5]_i_1__1\ : label is "soft_lutpair66";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[6]_i_1__1\ : label is "soft_lutpair67";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[7]_i_1__1\ : label is "soft_lutpair59";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[8]_i_1__1\ : label is "soft_lutpair58";
  attribute SOFT_HLUTNM of \up_tx_rdata_int[9]_i_1__1\ : label is "soft_lutpair68";
  attribute SOFT_HLUTNM of \up_tx_ready_int_i_1__1\ : label is "soft_lutpair75";
  attribute ASYNC_REG of up_tx_rst_done_m1_reg : label is std.standard.true;
  attribute ASYNC_REG of up_tx_rst_done_m2_reg : label is std.standard.true;
begin
\/i_\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => up_rx_sys_clk_sel_2(0),
      I1 => qpll2ch_locked,
      I2 => up_rx_sys_clk_sel_2(1),
      I3 => cpll_locked_s,
      O => up_rx_pll_locked_2
    );
\/i___0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => up_tx_sys_clk_sel_2(0),
      I1 => qpll2ch_locked,
      I2 => up_tx_sys_clk_sel_2(1),
      I3 => cpll_locked_s,
      O => up_tx_pll_locked_2
    );
i_gtxe2_channel: unisim.vcomponents.GTXE2_CHANNEL
    generic map(
      ALIGN_COMMA_DOUBLE => "FALSE",
      ALIGN_COMMA_ENABLE => B"1111111111",
      ALIGN_COMMA_WORD => 4,
      ALIGN_MCOMMA_DET => "TRUE",
      ALIGN_MCOMMA_VALUE => B"1010000011",
      ALIGN_PCOMMA_DET => "TRUE",
      ALIGN_PCOMMA_VALUE => B"0101111100",
      CBCC_DATA_SOURCE_SEL => "DECODED",
      CHAN_BOND_KEEP_ALIGN => "FALSE",
      CHAN_BOND_MAX_SKEW => 1,
      CHAN_BOND_SEQ_1_1 => B"0000000000",
      CHAN_BOND_SEQ_1_2 => B"0000000000",
      CHAN_BOND_SEQ_1_3 => B"0000000000",
      CHAN_BOND_SEQ_1_4 => B"0000000000",
      CHAN_BOND_SEQ_1_ENABLE => B"1111",
      CHAN_BOND_SEQ_2_1 => B"0000000000",
      CHAN_BOND_SEQ_2_2 => B"0000000000",
      CHAN_BOND_SEQ_2_3 => B"0000000000",
      CHAN_BOND_SEQ_2_4 => B"0000000000",
      CHAN_BOND_SEQ_2_ENABLE => B"1111",
      CHAN_BOND_SEQ_2_USE => "FALSE",
      CHAN_BOND_SEQ_LEN => 1,
      CLK_CORRECT_USE => "FALSE",
      CLK_COR_KEEP_IDLE => "FALSE",
      CLK_COR_MAX_LAT => 12,
      CLK_COR_MIN_LAT => 8,
      CLK_COR_PRECEDENCE => "TRUE",
      CLK_COR_REPEAT_WAIT => 0,
      CLK_COR_SEQ_1_1 => B"0100000000",
      CLK_COR_SEQ_1_2 => B"0000000000",
      CLK_COR_SEQ_1_3 => B"0000000000",
      CLK_COR_SEQ_1_4 => B"0000000000",
      CLK_COR_SEQ_1_ENABLE => B"1111",
      CLK_COR_SEQ_2_1 => B"0100000000",
      CLK_COR_SEQ_2_2 => B"0000000000",
      CLK_COR_SEQ_2_3 => B"0000000000",
      CLK_COR_SEQ_2_4 => B"0000000000",
      CLK_COR_SEQ_2_ENABLE => B"1111",
      CLK_COR_SEQ_2_USE => "FALSE",
      CLK_COR_SEQ_LEN => 1,
      CPLL_CFG => X"BC07DC",
      CPLL_FBDIV => 2,
      CPLL_FBDIV_45 => 5,
      CPLL_INIT_CFG => X"00001E",
      CPLL_LOCK_CFG => X"01E8",
      CPLL_REFCLK_DIV => 1,
      DEC_MCOMMA_DETECT => "TRUE",
      DEC_PCOMMA_DETECT => "TRUE",
      DEC_VALID_COMMA_ONLY => "FALSE",
      DMONITOR_CFG => X"000A00",
      ES_CONTROL => B"000000",
      ES_ERRDET_EN => "TRUE",
      ES_EYE_SCAN_EN => "TRUE",
      ES_HORZ_OFFSET => X"000",
      ES_PMA_CFG => B"0000000000",
      ES_PRESCALE => B"00000",
      ES_QUALIFIER => X"00000000000000000000",
      ES_QUAL_MASK => X"FFFFFFFFFFFFFFFFFFFF",
      ES_SDATA_MASK => X"FFFFFFFFFF0000000000",
      ES_VERT_OFFSET => B"000000000",
      FTS_DESKEW_SEQ_ENABLE => B"1111",
      FTS_LANE_DESKEW_CFG => B"1111",
      FTS_LANE_DESKEW_EN => "FALSE",
      GEARBOX_MODE => B"000",
      IS_CPLLLOCKDETCLK_INVERTED => '0',
      IS_DRPCLK_INVERTED => '0',
      IS_GTGREFCLK_INVERTED => '0',
      IS_RXUSRCLK2_INVERTED => '0',
      IS_RXUSRCLK_INVERTED => '0',
      IS_TXPHDLYTSTCLK_INVERTED => '0',
      IS_TXUSRCLK2_INVERTED => '0',
      IS_TXUSRCLK_INVERTED => '0',
      OUTREFCLK_SEL_INV => B"11",
      PCS_PCIE_EN => "FALSE",
      PCS_RSVD_ATTR => X"000000000000",
      PD_TRANS_TIME_FROM_P2 => X"03C",
      PD_TRANS_TIME_NONE_P2 => X"3C",
      PD_TRANS_TIME_TO_P2 => X"64",
      PMA_RSV => X"001E7080",
      PMA_RSV2 => X"2070",
      PMA_RSV3 => B"00",
      PMA_RSV4 => X"00000000",
      RXBUFRESET_TIME => B"00001",
      RXBUF_ADDR_MODE => "FAST",
      RXBUF_EIDLE_HI_CNT => B"1000",
      RXBUF_EIDLE_LO_CNT => B"0000",
      RXBUF_EN => "TRUE",
      RXBUF_RESET_ON_CB_CHANGE => "TRUE",
      RXBUF_RESET_ON_COMMAALIGN => "FALSE",
      RXBUF_RESET_ON_EIDLE => "FALSE",
      RXBUF_RESET_ON_RATE_CHANGE => "TRUE",
      RXBUF_THRESH_OVFLW => 57,
      RXBUF_THRESH_OVRD => "TRUE",
      RXBUF_THRESH_UNDFLW => 3,
      RXCDRFREQRESET_TIME => B"00001",
      RXCDRPHRESET_TIME => B"00001",
      RXCDR_CFG => X"0B000023FF10400020",
      RXCDR_FR_RESET_ON_EIDLE => '0',
      RXCDR_HOLD_DURING_EIDLE => '0',
      RXCDR_LOCK_CFG => B"010101",
      RXCDR_PH_RESET_ON_EIDLE => '0',
      RXDFELPMRESET_TIME => B"0001111",
      RXDLY_CFG => X"001F",
      RXDLY_LCFG => X"030",
      RXDLY_TAP_CFG => X"0000",
      RXGEARBOX_EN => "FALSE",
      RXISCANRESET_TIME => B"00001",
      RXLPM_HF_CFG => B"00000011110000",
      RXLPM_LF_CFG => B"00000011110000",
      RXOOB_CFG => B"0000110",
      RXOUT_DIV => 1,
      RXPCSRESET_TIME => B"00001",
      RXPHDLY_CFG => X"084020",
      RXPH_CFG => X"000000",
      RXPH_MONITOR_SEL => B"00000",
      RXPMARESET_TIME => B"00011",
      RXPRBS_ERR_LOOPBACK => '0',
      RXSLIDE_AUTO_WAIT => 7,
      RXSLIDE_MODE => "OFF",
      RX_BIAS_CFG => B"000000000100",
      RX_BUFFER_CFG => B"000000",
      RX_CLK25_DIV => 20,
      RX_CLKMUX_PD => '1',
      RX_CM_SEL => B"11",
      RX_CM_TRIM => B"010",
      RX_DATA_WIDTH => 40,
      RX_DDI_SEL => B"000000",
      RX_DEBUG_CFG => B"000000000000",
      RX_DEFER_RESET_BUF_EN => "TRUE",
      RX_DFE_GAIN_CFG => X"020FEA",
      RX_DFE_H2_CFG => B"000000000000",
      RX_DFE_H3_CFG => B"000001000000",
      RX_DFE_H4_CFG => B"00011110000",
      RX_DFE_H5_CFG => B"00011100000",
      RX_DFE_KL_CFG => B"0000011111110",
      RX_DFE_KL_CFG2 => X"301148AC",
      RX_DFE_LPM_CFG => X"0104",
      RX_DFE_LPM_HOLD_DURING_EIDLE => '0',
      RX_DFE_UT_CFG => B"10001111000000000",
      RX_DFE_VP_CFG => B"00011111100000011",
      RX_DFE_XYD_CFG => B"0000000000000",
      RX_DISPERR_SEQ_MATCH => "TRUE",
      RX_INT_DATAWIDTH => 1,
      RX_OS_CFG => B"0000010000000",
      RX_SIG_VALID_DLY => 10,
      RX_XCLK_SEL => "RXREC",
      SAS_MAX_COM => 64,
      SAS_MIN_COM => 36,
      SATA_BURST_SEQ_LEN => B"0101",
      SATA_BURST_VAL => B"111",
      SATA_CPLL_CFG => "VCO_3000MHZ",
      SATA_EIDLE_VAL => B"111",
      SATA_MAX_BURST => 8,
      SATA_MAX_INIT => 21,
      SATA_MAX_WAKE => 7,
      SATA_MIN_BURST => 4,
      SATA_MIN_INIT => 12,
      SATA_MIN_WAKE => 4,
      SHOW_REALIGN_COMMA => "TRUE",
      SIM_CPLLREFCLK_SEL => B"001",
      SIM_RECEIVER_DETECT_PASS => "TRUE",
      SIM_RESET_SPEEDUP => "TRUE",
      SIM_TX_EIDLE_DRIVE_LEVEL => "X",
      SIM_VERSION => "4.0",
      TERM_RCAL_CFG => B"10000",
      TERM_RCAL_OVRD => '0',
      TRANS_TIME_RATE => X"0E",
      TST_RSV => X"00000000",
      TXBUF_EN => "TRUE",
      TXBUF_RESET_ON_RATE_CHANGE => "TRUE",
      TXDLY_CFG => X"001F",
      TXDLY_LCFG => X"030",
      TXDLY_TAP_CFG => X"0000",
      TXGEARBOX_EN => "FALSE",
      TXOUT_DIV => 1,
      TXPCSRESET_TIME => B"00001",
      TXPHDLY_CFG => X"084020",
      TXPH_CFG => X"0780",
      TXPH_MONITOR_SEL => B"00000",
      TXPMARESET_TIME => B"00001",
      TX_CLK25_DIV => 20,
      TX_CLKMUX_PD => '1',
      TX_DATA_WIDTH => 40,
      TX_DEEMPH0 => B"00000",
      TX_DEEMPH1 => B"00000",
      TX_DRIVE_MODE => "DIRECT",
      TX_EIDLE_ASSERT_DELAY => B"110",
      TX_EIDLE_DEASSERT_DELAY => B"100",
      TX_INT_DATAWIDTH => 1,
      TX_LOOPBACK_DRIVE_HIZ => "FALSE",
      TX_MAINCURSOR_SEL => '0',
      TX_MARGIN_FULL_0 => B"1001110",
      TX_MARGIN_FULL_1 => B"1001001",
      TX_MARGIN_FULL_2 => B"1000101",
      TX_MARGIN_FULL_3 => B"1000010",
      TX_MARGIN_FULL_4 => B"1000000",
      TX_MARGIN_LOW_0 => B"1000110",
      TX_MARGIN_LOW_1 => B"1000100",
      TX_MARGIN_LOW_2 => B"1000010",
      TX_MARGIN_LOW_3 => B"1000000",
      TX_MARGIN_LOW_4 => B"1000000",
      TX_PREDRIVER_MODE => '0',
      TX_QPI_STATUS_EN => '0',
      TX_RXDETECT_CFG => X"1832",
      TX_RXDETECT_REF => B"100",
      TX_XCLK_SEL => "TXOUT",
      UCODEER_CLR => '0'
    )
        port map (
      CFGRESET => '0',
      CLKRSVD(3 downto 0) => B"0000",
      CPLLFBCLKLOST => NLW_i_gtxe2_channel_CPLLFBCLKLOST_UNCONNECTED,
      CPLLLOCK => cpll_locked_s,
      CPLLLOCKDETCLK => up_clk,
      CPLLLOCKEN => '1',
      CPLLPD => '0',
      CPLLREFCLKLOST => NLW_i_gtxe2_channel_CPLLREFCLKLOST_UNCONNECTED,
      CPLLREFCLKSEL(2 downto 0) => B"001",
      CPLLRESET => up_cpll_rst_2,
      DMONITOROUT(7 downto 0) => NLW_i_gtxe2_channel_DMONITOROUT_UNCONNECTED(7 downto 0),
      DRPADDR(8 downto 0) => up_addr_int(8 downto 0),
      DRPCLK => up_clk,
      DRPDI(15 downto 0) => up_wdata_int(15 downto 0),
      DRPDO(15 downto 0) => up_rdata_s(15 downto 0),
      DRPEN => up_enb_int,
      DRPRDY => up_ready_s,
      DRPWE => up_wr_int,
      EYESCANDATAERROR => NLW_i_gtxe2_channel_EYESCANDATAERROR_UNCONNECTED,
      EYESCANMODE => '0',
      EYESCANRESET => '0',
      EYESCANTRIGGER => '0',
      GTGREFCLK => '0',
      GTNORTHREFCLK0 => '0',
      GTNORTHREFCLK1 => '0',
      GTREFCLK0 => cpll_ref_clk_2,
      GTREFCLK1 => '0',
      GTREFCLKMONITOR => NLW_i_gtxe2_channel_GTREFCLKMONITOR_UNCONNECTED,
      GTRESETSEL => '0',
      GTRSVD(15 downto 0) => B"0000000000000000",
      GTRXRESET => up_rx_rst_2,
      GTSOUTHREFCLK0 => '0',
      GTSOUTHREFCLK1 => '0',
      GTTXRESET => up_tx_rst_2,
      GTXRXN => rx_2_n,
      GTXRXP => rx_2_p,
      GTXTXN => tx_2_n,
      GTXTXP => tx_2_p,
      LOOPBACK(2 downto 0) => B"000",
      PCSRSVDIN(15 downto 0) => B"0000000000000000",
      PCSRSVDIN2(4 downto 0) => B"00000",
      PCSRSVDOUT(15 downto 0) => NLW_i_gtxe2_channel_PCSRSVDOUT_UNCONNECTED(15 downto 0),
      PHYSTATUS => NLW_i_gtxe2_channel_PHYSTATUS_UNCONNECTED,
      PMARSVDIN(4 downto 0) => B"00000",
      PMARSVDIN2(4 downto 0) => B"00000",
      QPLLCLK => qpll2ch_clk,
      QPLLREFCLK => qpll2ch_ref_clk,
      RESETOVRD => '0',
      RX8B10BEN => '1',
      RXBUFRESET => '0',
      RXBUFSTATUS(2 downto 0) => NLW_i_gtxe2_channel_RXBUFSTATUS_UNCONNECTED(2 downto 0),
      RXBYTEISALIGNED => NLW_i_gtxe2_channel_RXBYTEISALIGNED_UNCONNECTED,
      RXBYTEREALIGN => NLW_i_gtxe2_channel_RXBYTEREALIGN_UNCONNECTED,
      RXCDRFREQRESET => '0',
      RXCDRHOLD => '0',
      RXCDRLOCK => NLW_i_gtxe2_channel_RXCDRLOCK_UNCONNECTED,
      RXCDROVRDEN => '0',
      RXCDRRESET => '0',
      RXCDRRESETRSV => '0',
      RXCHANBONDSEQ => NLW_i_gtxe2_channel_RXCHANBONDSEQ_UNCONNECTED,
      RXCHANISALIGNED => NLW_i_gtxe2_channel_RXCHANISALIGNED_UNCONNECTED,
      RXCHANREALIGN => NLW_i_gtxe2_channel_RXCHANREALIGN_UNCONNECTED,
      RXCHARISCOMMA(7 downto 0) => NLW_i_gtxe2_channel_RXCHARISCOMMA_UNCONNECTED(7 downto 0),
      RXCHARISK(7 downto 4) => NLW_i_gtxe2_channel_RXCHARISK_UNCONNECTED(7 downto 4),
      RXCHARISK(3 downto 0) => rx_charisk_2(3 downto 0),
      RXCHBONDEN => '0',
      RXCHBONDI(4 downto 0) => B"00000",
      RXCHBONDLEVEL(2 downto 0) => B"000",
      RXCHBONDMASTER => '1',
      RXCHBONDO(4 downto 0) => NLW_i_gtxe2_channel_RXCHBONDO_UNCONNECTED(4 downto 0),
      RXCHBONDSLAVE => '0',
      RXCLKCORCNT(1 downto 0) => NLW_i_gtxe2_channel_RXCLKCORCNT_UNCONNECTED(1 downto 0),
      RXCOMINITDET => NLW_i_gtxe2_channel_RXCOMINITDET_UNCONNECTED,
      RXCOMMADET => NLW_i_gtxe2_channel_RXCOMMADET_UNCONNECTED,
      RXCOMMADETEN => '1',
      RXCOMSASDET => NLW_i_gtxe2_channel_RXCOMSASDET_UNCONNECTED,
      RXCOMWAKEDET => NLW_i_gtxe2_channel_RXCOMWAKEDET_UNCONNECTED,
      RXDATA(63 downto 32) => NLW_i_gtxe2_channel_RXDATA_UNCONNECTED(63 downto 32),
      RXDATA(31 downto 0) => rx_data_2(31 downto 0),
      RXDATAVALID => NLW_i_gtxe2_channel_RXDATAVALID_UNCONNECTED,
      RXDDIEN => '0',
      RXDFEAGCHOLD => '0',
      RXDFEAGCOVRDEN => '0',
      RXDFECM1EN => '0',
      RXDFELFHOLD => '0',
      RXDFELFOVRDEN => '0',
      RXDFELPMRESET => '0',
      RXDFETAP2HOLD => '0',
      RXDFETAP2OVRDEN => '0',
      RXDFETAP3HOLD => '0',
      RXDFETAP3OVRDEN => '0',
      RXDFETAP4HOLD => '0',
      RXDFETAP4OVRDEN => '0',
      RXDFETAP5HOLD => '0',
      RXDFETAP5OVRDEN => '0',
      RXDFEUTHOLD => '0',
      RXDFEUTOVRDEN => '0',
      RXDFEVPHOLD => '0',
      RXDFEVPOVRDEN => '0',
      RXDFEVSEN => '0',
      RXDFEXYDEN => '1',
      RXDFEXYDHOLD => '0',
      RXDFEXYDOVRDEN => '0',
      RXDISPERR(7 downto 4) => NLW_i_gtxe2_channel_RXDISPERR_UNCONNECTED(7 downto 4),
      RXDISPERR(3 downto 0) => rx_disperr_2(3 downto 0),
      RXDLYBYPASS => '1',
      RXDLYEN => '0',
      RXDLYOVRDEN => '0',
      RXDLYSRESET => '0',
      RXDLYSRESETDONE => NLW_i_gtxe2_channel_RXDLYSRESETDONE_UNCONNECTED,
      RXELECIDLE => NLW_i_gtxe2_channel_RXELECIDLE_UNCONNECTED,
      RXELECIDLEMODE(1 downto 0) => B"11",
      RXGEARBOXSLIP => '0',
      RXHEADER(2 downto 0) => NLW_i_gtxe2_channel_RXHEADER_UNCONNECTED(2 downto 0),
      RXHEADERVALID => NLW_i_gtxe2_channel_RXHEADERVALID_UNCONNECTED,
      RXLPMEN => up_rx_lpm_dfe_n_2,
      RXLPMHFHOLD => '0',
      RXLPMHFOVRDEN => '0',
      RXLPMLFHOLD => '0',
      RXLPMLFKLOVRDEN => '0',
      RXMCOMMAALIGNEN => rx_calign_2,
      RXMONITOROUT(6 downto 0) => NLW_i_gtxe2_channel_RXMONITOROUT_UNCONNECTED(6 downto 0),
      RXMONITORSEL(1 downto 0) => B"00",
      RXNOTINTABLE(7 downto 4) => NLW_i_gtxe2_channel_RXNOTINTABLE_UNCONNECTED(7 downto 4),
      RXNOTINTABLE(3 downto 0) => rx_notintable_2(3 downto 0),
      RXOOBRESET => '0',
      RXOSHOLD => '0',
      RXOSOVRDEN => '0',
      RXOUTCLK => rx_out_clk_s,
      RXOUTCLKFABRIC => NLW_i_gtxe2_channel_RXOUTCLKFABRIC_UNCONNECTED,
      RXOUTCLKPCS => NLW_i_gtxe2_channel_RXOUTCLKPCS_UNCONNECTED,
      RXOUTCLKSEL(2 downto 0) => up_rx_out_clk_sel_2(2 downto 0),
      RXPCOMMAALIGNEN => rx_calign_2,
      RXPCSRESET => '0',
      RXPD(1 downto 0) => B"00",
      RXPHALIGN => '0',
      RXPHALIGNDONE => NLW_i_gtxe2_channel_RXPHALIGNDONE_UNCONNECTED,
      RXPHALIGNEN => '0',
      RXPHDLYPD => '0',
      RXPHDLYRESET => '0',
      RXPHMONITOR(4 downto 0) => NLW_i_gtxe2_channel_RXPHMONITOR_UNCONNECTED(4 downto 0),
      RXPHOVRDEN => '0',
      RXPHSLIPMONITOR(4 downto 0) => NLW_i_gtxe2_channel_RXPHSLIPMONITOR_UNCONNECTED(4 downto 0),
      RXPMARESET => '0',
      RXPOLARITY => '0',
      RXPRBSCNTRESET => '0',
      RXPRBSERR => NLW_i_gtxe2_channel_RXPRBSERR_UNCONNECTED,
      RXPRBSSEL(2 downto 0) => B"000",
      RXQPIEN => '0',
      RXQPISENN => NLW_i_gtxe2_channel_RXQPISENN_UNCONNECTED,
      RXQPISENP => NLW_i_gtxe2_channel_RXQPISENP_UNCONNECTED,
      RXRATE(2 downto 0) => rx_rate_m2(2 downto 0),
      RXRATEDONE => NLW_i_gtxe2_channel_RXRATEDONE_UNCONNECTED,
      RXRESETDONE => rx_rst_done_s,
      RXSLIDE => '0',
      RXSTARTOFSEQ => NLW_i_gtxe2_channel_RXSTARTOFSEQ_UNCONNECTED,
      RXSTATUS(2 downto 0) => NLW_i_gtxe2_channel_RXSTATUS_UNCONNECTED(2 downto 0),
      RXSYSCLKSEL(1 downto 0) => up_rx_sys_clk_sel_2(1 downto 0),
      RXUSERRDY => up_rx_user_ready_2,
      RXUSRCLK => rx_clk_2,
      RXUSRCLK2 => rx_clk_2,
      RXVALID => NLW_i_gtxe2_channel_RXVALID_UNCONNECTED,
      SETERRSTATUS => '0',
      TSTIN(19 downto 0) => B"11111111111111111111",
      TSTOUT(9 downto 0) => NLW_i_gtxe2_channel_TSTOUT_UNCONNECTED(9 downto 0),
      TX8B10BBYPASS(7 downto 0) => B"00000000",
      TX8B10BEN => '1',
      TXBUFDIFFCTRL(2 downto 0) => B"100",
      TXBUFSTATUS(1 downto 0) => NLW_i_gtxe2_channel_TXBUFSTATUS_UNCONNECTED(1 downto 0),
      TXCHARDISPMODE(7 downto 0) => B"00000000",
      TXCHARDISPVAL(7 downto 0) => B"00000000",
      TXCHARISK(7 downto 4) => B"0000",
      TXCHARISK(3 downto 0) => tx_charisk_2(3 downto 0),
      TXCOMFINISH => NLW_i_gtxe2_channel_TXCOMFINISH_UNCONNECTED,
      TXCOMINIT => '0',
      TXCOMSAS => '0',
      TXCOMWAKE => '0',
      TXDATA(63 downto 32) => B"00000000000000000000000000000000",
      TXDATA(31 downto 0) => tx_data_2(31 downto 0),
      TXDEEMPH => '0',
      TXDETECTRX => '0',
      TXDIFFCTRL(3 downto 0) => up_tx_diffctrl_2(3 downto 0),
      TXDIFFPD => '0',
      TXDLYBYPASS => '1',
      TXDLYEN => '0',
      TXDLYHOLD => '0',
      TXDLYOVRDEN => '0',
      TXDLYSRESET => '0',
      TXDLYSRESETDONE => NLW_i_gtxe2_channel_TXDLYSRESETDONE_UNCONNECTED,
      TXDLYUPDOWN => '0',
      TXELECIDLE => '0',
      TXGEARBOXREADY => NLW_i_gtxe2_channel_TXGEARBOXREADY_UNCONNECTED,
      TXHEADER(2 downto 0) => B"000",
      TXINHIBIT => '0',
      TXMAINCURSOR(6 downto 0) => B"0000000",
      TXMARGIN(2 downto 0) => B"000",
      TXOUTCLK => tx_out_clk_s,
      TXOUTCLKFABRIC => NLW_i_gtxe2_channel_TXOUTCLKFABRIC_UNCONNECTED,
      TXOUTCLKPCS => NLW_i_gtxe2_channel_TXOUTCLKPCS_UNCONNECTED,
      TXOUTCLKSEL(2 downto 0) => up_tx_out_clk_sel_2(2 downto 0),
      TXPCSRESET => '0',
      TXPD(1 downto 0) => B"00",
      TXPDELECIDLEMODE => '0',
      TXPHALIGN => '0',
      TXPHALIGNDONE => NLW_i_gtxe2_channel_TXPHALIGNDONE_UNCONNECTED,
      TXPHALIGNEN => '0',
      TXPHDLYPD => '0',
      TXPHDLYRESET => '0',
      TXPHDLYTSTCLK => '0',
      TXPHINIT => '0',
      TXPHINITDONE => NLW_i_gtxe2_channel_TXPHINITDONE_UNCONNECTED,
      TXPHOVRDEN => '0',
      TXPISOPD => '0',
      TXPMARESET => '0',
      TXPOLARITY => '0',
      TXPOSTCURSOR(4 downto 0) => up_tx_postcursor_2(4 downto 0),
      TXPOSTCURSORINV => '0',
      TXPRBSFORCEERR => '0',
      TXPRBSSEL(2 downto 0) => B"000",
      TXPRECURSOR(4 downto 0) => up_tx_precursor_2(4 downto 0),
      TXPRECURSORINV => '0',
      TXQPIBIASEN => '0',
      TXQPISENN => NLW_i_gtxe2_channel_TXQPISENN_UNCONNECTED,
      TXQPISENP => NLW_i_gtxe2_channel_TXQPISENP_UNCONNECTED,
      TXQPISTRONGPDOWN => '0',
      TXQPIWEAKPUP => '0',
      TXRATE(2 downto 0) => tx_rate_m2(2 downto 0),
      TXRATEDONE => NLW_i_gtxe2_channel_TXRATEDONE_UNCONNECTED,
      TXRESETDONE => tx_rst_done_s,
      TXSEQUENCE(6 downto 0) => B"0000000",
      TXSTARTSEQ => '0',
      TXSWING => '0',
      TXSYSCLKSEL(1 downto 0) => up_tx_sys_clk_sel_2(1 downto 0),
      TXUSERRDY => up_tx_user_ready_2,
      TXUSRCLK => tx_clk_2,
      TXUSRCLK2 => tx_clk_2
    );
i_rx_bufg: unisim.vcomponents.BUFG
     port map (
      I => rx_out_clk_s,
      O => rx_out_clk_2
    );
i_tx_bufg: unisim.vcomponents.BUFG
     port map (
      I => tx_out_clk_s,
      O => tx_out_clk_2
    );
\rx_rate_m1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_2,
      CE => '1',
      D => up_rx_rate_2(0),
      Q => rx_rate_m1(0),
      R => '0'
    );
\rx_rate_m1_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_2,
      CE => '1',
      D => up_rx_rate_2(1),
      Q => rx_rate_m1(1),
      R => '0'
    );
\rx_rate_m1_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_2,
      CE => '1',
      D => up_rx_rate_2(2),
      Q => rx_rate_m1(2),
      R => '0'
    );
\rx_rate_m2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_2,
      CE => '1',
      D => rx_rate_m1(0),
      Q => rx_rate_m2(0),
      R => '0'
    );
\rx_rate_m2_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_2,
      CE => '1',
      D => rx_rate_m1(1),
      Q => rx_rate_m2(1),
      R => '0'
    );
\rx_rate_m2_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => rx_clk_2,
      CE => '1',
      D => rx_rate_m1(2),
      Q => rx_rate_m2(2),
      R => '0'
    );
\tx_rate_m1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_2,
      CE => '1',
      D => up_tx_rate_2(0),
      Q => tx_rate_m1(0),
      R => '0'
    );
\tx_rate_m1_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_2,
      CE => '1',
      D => up_tx_rate_2(1),
      Q => tx_rate_m1(1),
      R => '0'
    );
\tx_rate_m1_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_2,
      CE => '1',
      D => up_tx_rate_2(2),
      Q => tx_rate_m1(2),
      R => '0'
    );
\tx_rate_m2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_2,
      CE => '1',
      D => tx_rate_m1(0),
      Q => tx_rate_m2(0),
      R => '0'
    );
\tx_rate_m2_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_2,
      CE => '1',
      D => tx_rate_m1(1),
      Q => tx_rate_m2(1),
      R => '0'
    );
\tx_rate_m2_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => tx_clk_2,
      CE => '1',
      D => tx_rate_m1(2),
      Q => tx_rate_m2(2),
      R => '0'
    );
\up_addr_int[0]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_2(0),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_2(0),
      I4 => up_es_addr_2(0),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_addr_int[0]_i_1__1_n_0\
    );
\up_addr_int[1]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_2(1),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_2(1),
      I4 => up_es_addr_2(1),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_addr_int[1]_i_1__1_n_0\
    );
\up_addr_int[2]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_2(2),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_2(2),
      I4 => up_es_addr_2(2),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_addr_int[2]_i_1__1_n_0\
    );
\up_addr_int[3]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_2(3),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_2(3),
      I4 => up_es_addr_2(3),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_addr_int[3]_i_1__1_n_0\
    );
\up_addr_int[4]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_2(4),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_2(4),
      I4 => up_es_addr_2(4),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_addr_int[4]_i_1__1_n_0\
    );
\up_addr_int[5]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_2(5),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_2(5),
      I4 => up_es_addr_2(5),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_addr_int[5]_i_1__1_n_0\
    );
\up_addr_int[6]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_2(6),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_2(6),
      I4 => up_es_addr_2(6),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_addr_int[6]_i_1__1_n_0\
    );
\up_addr_int[7]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_2(7),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_2(7),
      I4 => up_es_addr_2(7),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_addr_int[7]_i_1__1_n_0\
    );
\up_addr_int[8]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_addr_2(8),
      I2 => up_sel_int(0),
      I3 => up_rx_addr_2(8),
      I4 => up_es_addr_2(8),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_addr_int[8]_i_1__1_n_0\
    );
\up_addr_int[8]_i_2__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => up_rx_enb_2,
      I1 => up_tx_enb_2,
      I2 => up_es_enb_2,
      I3 => p_0_in,
      O => up_sel_int(1)
    );
\up_addr_int[8]_i_3__1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => up_es_enb_2,
      I1 => p_0_in,
      I2 => up_rx_enb_2,
      O => up_sel_int(0)
    );
\up_addr_int[8]_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => up_es_enb_2,
      I1 => p_0_in,
      O => \up_addr_int[8]_i_4__1_n_0\
    );
\up_addr_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_addr_int[0]_i_1__1_n_0\,
      Q => up_addr_int(0)
    );
\up_addr_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_addr_int[1]_i_1__1_n_0\,
      Q => up_addr_int(1)
    );
\up_addr_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_addr_int[2]_i_1__1_n_0\,
      Q => up_addr_int(2)
    );
\up_addr_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_addr_int[3]_i_1__1_n_0\,
      Q => up_addr_int(3)
    );
\up_addr_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_addr_int[4]_i_1__1_n_0\,
      Q => up_addr_int(4)
    );
\up_addr_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_addr_int[5]_i_1__1_n_0\,
      Q => up_addr_int(5)
    );
\up_addr_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_addr_int[6]_i_1__1_n_0\,
      Q => up_addr_int(6)
    );
\up_addr_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_addr_int[7]_i_1__1_n_0\,
      Q => up_addr_int(7)
    );
\up_addr_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_addr_int[8]_i_1__1_n_0\,
      Q => up_addr_int(8)
    );
\up_enb_int_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0F0E"
    )
        port map (
      I0 => up_tx_enb_2,
      I1 => up_rx_enb_2,
      I2 => p_0_in,
      I3 => up_es_enb_2,
      O => up_enb_int1_out
    );
up_enb_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => up_enb_int1_out,
      Q => up_enb_int
    );
\up_es_rdata_int[0]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(0),
      O => \p_0_in__0\(0)
    );
\up_es_rdata_int[10]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(10),
      O => \p_0_in__0\(10)
    );
\up_es_rdata_int[11]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(11),
      O => \p_0_in__0\(11)
    );
\up_es_rdata_int[12]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(12),
      O => \p_0_in__0\(12)
    );
\up_es_rdata_int[13]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(13),
      O => \p_0_in__0\(13)
    );
\up_es_rdata_int[14]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(14),
      O => \p_0_in__0\(14)
    );
\up_es_rdata_int[15]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(15),
      O => \p_0_in__0\(15)
    );
\up_es_rdata_int[1]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(1),
      O => \p_0_in__0\(1)
    );
\up_es_rdata_int[2]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(2),
      O => \p_0_in__0\(2)
    );
\up_es_rdata_int[3]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(3),
      O => \p_0_in__0\(3)
    );
\up_es_rdata_int[4]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(4),
      O => \p_0_in__0\(4)
    );
\up_es_rdata_int[5]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(5),
      O => \p_0_in__0\(5)
    );
\up_es_rdata_int[6]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(6),
      O => \p_0_in__0\(6)
    );
\up_es_rdata_int[7]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(7),
      O => \p_0_in__0\(7)
    );
\up_es_rdata_int[8]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(8),
      O => \p_0_in__0\(8)
    );
\up_es_rdata_int[9]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(9),
      O => \p_0_in__0\(9)
    );
\up_es_rdata_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(0),
      Q => up_es_rdata_2(0)
    );
\up_es_rdata_int_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(10),
      Q => up_es_rdata_2(10)
    );
\up_es_rdata_int_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(11),
      Q => up_es_rdata_2(11)
    );
\up_es_rdata_int_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(12),
      Q => up_es_rdata_2(12)
    );
\up_es_rdata_int_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(13),
      Q => up_es_rdata_2(13)
    );
\up_es_rdata_int_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(14),
      Q => up_es_rdata_2(14)
    );
\up_es_rdata_int_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(15),
      Q => up_es_rdata_2(15)
    );
\up_es_rdata_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(1),
      Q => up_es_rdata_2(1)
    );
\up_es_rdata_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(2),
      Q => up_es_rdata_2(2)
    );
\up_es_rdata_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(3),
      Q => up_es_rdata_2(3)
    );
\up_es_rdata_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(4),
      Q => up_es_rdata_2(4)
    );
\up_es_rdata_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(5),
      Q => up_es_rdata_2(5)
    );
\up_es_rdata_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(6),
      Q => up_es_rdata_2(6)
    );
\up_es_rdata_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(7),
      Q => up_es_rdata_2(7)
    );
\up_es_rdata_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(8),
      Q => up_es_rdata_2(8)
    );
\up_es_rdata_int_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \p_0_in__0\(9),
      Q => up_es_rdata_2(9)
    );
\up_es_ready_int_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_ready_s,
      O => \up_es_ready_int_i_1__1_n_0\
    );
up_es_ready_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_es_ready_int_i_1__1_n_0\,
      Q => up_es_ready_2
    );
\up_rx_rdata_int[0]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(0),
      O => \up_rx_rdata_int[0]_i_1__1_n_0\
    );
\up_rx_rdata_int[10]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(10),
      O => \up_rx_rdata_int[10]_i_1__1_n_0\
    );
\up_rx_rdata_int[11]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(11),
      O => \up_rx_rdata_int[11]_i_1__1_n_0\
    );
\up_rx_rdata_int[12]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(12),
      O => \up_rx_rdata_int[12]_i_1__1_n_0\
    );
\up_rx_rdata_int[13]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(13),
      O => \up_rx_rdata_int[13]_i_1__1_n_0\
    );
\up_rx_rdata_int[14]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(14),
      O => \up_rx_rdata_int[14]_i_1__1_n_0\
    );
\up_rx_rdata_int[15]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(15),
      O => \up_rx_rdata_int[15]_i_1__1_n_0\
    );
\up_rx_rdata_int[1]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(1),
      O => \up_rx_rdata_int[1]_i_1__1_n_0\
    );
\up_rx_rdata_int[2]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(2),
      O => \up_rx_rdata_int[2]_i_1__1_n_0\
    );
\up_rx_rdata_int[3]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(3),
      O => \up_rx_rdata_int[3]_i_1__1_n_0\
    );
\up_rx_rdata_int[4]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(4),
      O => \up_rx_rdata_int[4]_i_1__1_n_0\
    );
\up_rx_rdata_int[5]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(5),
      O => \up_rx_rdata_int[5]_i_1__1_n_0\
    );
\up_rx_rdata_int[6]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(6),
      O => \up_rx_rdata_int[6]_i_1__1_n_0\
    );
\up_rx_rdata_int[7]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(7),
      O => \up_rx_rdata_int[7]_i_1__1_n_0\
    );
\up_rx_rdata_int[8]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(8),
      O => \up_rx_rdata_int[8]_i_1__1_n_0\
    );
\up_rx_rdata_int[9]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_rdata_s(9),
      O => \up_rx_rdata_int[9]_i_1__1_n_0\
    );
\up_rx_rdata_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[0]_i_1__1_n_0\,
      Q => up_rx_rdata_2(0)
    );
\up_rx_rdata_int_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[10]_i_1__1_n_0\,
      Q => up_rx_rdata_2(10)
    );
\up_rx_rdata_int_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[11]_i_1__1_n_0\,
      Q => up_rx_rdata_2(11)
    );
\up_rx_rdata_int_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[12]_i_1__1_n_0\,
      Q => up_rx_rdata_2(12)
    );
\up_rx_rdata_int_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[13]_i_1__1_n_0\,
      Q => up_rx_rdata_2(13)
    );
\up_rx_rdata_int_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[14]_i_1__1_n_0\,
      Q => up_rx_rdata_2(14)
    );
\up_rx_rdata_int_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[15]_i_1__1_n_0\,
      Q => up_rx_rdata_2(15)
    );
\up_rx_rdata_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[1]_i_1__1_n_0\,
      Q => up_rx_rdata_2(1)
    );
\up_rx_rdata_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[2]_i_1__1_n_0\,
      Q => up_rx_rdata_2(2)
    );
\up_rx_rdata_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[3]_i_1__1_n_0\,
      Q => up_rx_rdata_2(3)
    );
\up_rx_rdata_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[4]_i_1__1_n_0\,
      Q => up_rx_rdata_2(4)
    );
\up_rx_rdata_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[5]_i_1__1_n_0\,
      Q => up_rx_rdata_2(5)
    );
\up_rx_rdata_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[6]_i_1__1_n_0\,
      Q => up_rx_rdata_2(6)
    );
\up_rx_rdata_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[7]_i_1__1_n_0\,
      Q => up_rx_rdata_2(7)
    );
\up_rx_rdata_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[8]_i_1__1_n_0\,
      Q => up_rx_rdata_2(8)
    );
\up_rx_rdata_int_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_rdata_int[9]_i_1__1_n_0\,
      Q => up_rx_rdata_2(9)
    );
\up_rx_ready_int_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => p_0_in,
      I1 => \up_sel_int_reg_n_0_[0]\,
      I2 => \up_sel_int_reg_n_0_[1]\,
      I3 => up_ready_s,
      O => \up_rx_ready_int_i_1__1_n_0\
    );
up_rx_ready_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_rx_ready_int_i_1__1_n_0\,
      Q => up_rx_ready_2
    );
up_rx_rst_done_m1_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => rx_rst_done_s,
      Q => up_rx_rst_done_m1
    );
up_rx_rst_done_m2_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => up_rx_rst_done_m1,
      Q => up_rx_rst_done_2
    );
\up_sel_int[0]_i_1__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0F440044"
    )
        port map (
      I0 => up_es_enb_2,
      I1 => up_rx_enb_2,
      I2 => up_ready_s,
      I3 => p_0_in,
      I4 => \up_sel_int_reg_n_0_[0]\,
      O => \up_sel_int[0]_i_1__1_n_0\
    );
\up_sel_int[1]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00FF040400000404"
    )
        port map (
      I0 => up_rx_enb_2,
      I1 => up_tx_enb_2,
      I2 => up_es_enb_2,
      I3 => up_ready_s,
      I4 => p_0_in,
      I5 => \up_sel_int_reg_n_0_[1]\,
      O => \up_sel_int[1]_i_1__1_n_0\
    );
\up_sel_int[2]_i_1__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00FFFEFE"
    )
        port map (
      I0 => up_tx_enb_2,
      I1 => up_rx_enb_2,
      I2 => up_es_enb_2,
      I3 => up_ready_s,
      I4 => p_0_in,
      O => \up_sel_int[2]_i_1__1_n_0\
    );
\up_sel_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_sel_int[0]_i_1__1_n_0\,
      Q => \up_sel_int_reg_n_0_[0]\
    );
\up_sel_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_sel_int[1]_i_1__1_n_0\,
      Q => \up_sel_int_reg_n_0_[1]\
    );
\up_sel_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_sel_int[2]_i_1__1_n_0\,
      Q => p_0_in
    );
\up_tx_rdata_int[0]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(0),
      O => \up_tx_rdata_int[0]_i_1__1_n_0\
    );
\up_tx_rdata_int[10]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(10),
      O => \up_tx_rdata_int[10]_i_1__1_n_0\
    );
\up_tx_rdata_int[11]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(11),
      O => \up_tx_rdata_int[11]_i_1__1_n_0\
    );
\up_tx_rdata_int[12]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(12),
      O => \up_tx_rdata_int[12]_i_1__1_n_0\
    );
\up_tx_rdata_int[13]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(13),
      O => \up_tx_rdata_int[13]_i_1__1_n_0\
    );
\up_tx_rdata_int[14]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(14),
      O => \up_tx_rdata_int[14]_i_1__1_n_0\
    );
\up_tx_rdata_int[15]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(15),
      O => \up_tx_rdata_int[15]_i_1__1_n_0\
    );
\up_tx_rdata_int[1]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(1),
      O => \up_tx_rdata_int[1]_i_1__1_n_0\
    );
\up_tx_rdata_int[2]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(2),
      O => \up_tx_rdata_int[2]_i_1__1_n_0\
    );
\up_tx_rdata_int[3]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(3),
      O => \up_tx_rdata_int[3]_i_1__1_n_0\
    );
\up_tx_rdata_int[4]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(4),
      O => \up_tx_rdata_int[4]_i_1__1_n_0\
    );
\up_tx_rdata_int[5]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(5),
      O => \up_tx_rdata_int[5]_i_1__1_n_0\
    );
\up_tx_rdata_int[6]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(6),
      O => \up_tx_rdata_int[6]_i_1__1_n_0\
    );
\up_tx_rdata_int[7]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(7),
      O => \up_tx_rdata_int[7]_i_1__1_n_0\
    );
\up_tx_rdata_int[8]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(8),
      O => \up_tx_rdata_int[8]_i_1__1_n_0\
    );
\up_tx_rdata_int[9]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_rdata_s(9),
      O => \up_tx_rdata_int[9]_i_1__1_n_0\
    );
\up_tx_rdata_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[0]_i_1__1_n_0\,
      Q => up_tx_rdata_2(0)
    );
\up_tx_rdata_int_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[10]_i_1__1_n_0\,
      Q => up_tx_rdata_2(10)
    );
\up_tx_rdata_int_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[11]_i_1__1_n_0\,
      Q => up_tx_rdata_2(11)
    );
\up_tx_rdata_int_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[12]_i_1__1_n_0\,
      Q => up_tx_rdata_2(12)
    );
\up_tx_rdata_int_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[13]_i_1__1_n_0\,
      Q => up_tx_rdata_2(13)
    );
\up_tx_rdata_int_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[14]_i_1__1_n_0\,
      Q => up_tx_rdata_2(14)
    );
\up_tx_rdata_int_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[15]_i_1__1_n_0\,
      Q => up_tx_rdata_2(15)
    );
\up_tx_rdata_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[1]_i_1__1_n_0\,
      Q => up_tx_rdata_2(1)
    );
\up_tx_rdata_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[2]_i_1__1_n_0\,
      Q => up_tx_rdata_2(2)
    );
\up_tx_rdata_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[3]_i_1__1_n_0\,
      Q => up_tx_rdata_2(3)
    );
\up_tx_rdata_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[4]_i_1__1_n_0\,
      Q => up_tx_rdata_2(4)
    );
\up_tx_rdata_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[5]_i_1__1_n_0\,
      Q => up_tx_rdata_2(5)
    );
\up_tx_rdata_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[6]_i_1__1_n_0\,
      Q => up_tx_rdata_2(6)
    );
\up_tx_rdata_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[7]_i_1__1_n_0\,
      Q => up_tx_rdata_2(7)
    );
\up_tx_rdata_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[8]_i_1__1_n_0\,
      Q => up_tx_rdata_2(8)
    );
\up_tx_rdata_int_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_rdata_int[9]_i_1__1_n_0\,
      Q => up_tx_rdata_2(9)
    );
\up_tx_ready_int_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \up_sel_int_reg_n_0_[1]\,
      I1 => p_0_in,
      I2 => \up_sel_int_reg_n_0_[0]\,
      I3 => up_ready_s,
      O => \up_tx_ready_int_i_1__1_n_0\
    );
up_tx_ready_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_tx_ready_int_i_1__1_n_0\,
      Q => up_tx_ready_2
    );
up_tx_rst_done_m1_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => tx_rst_done_s,
      Q => up_tx_rst_done_m1
    );
up_tx_rst_done_m2_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => up_tx_rst_done_m1,
      Q => up_tx_rst_done_2
    );
\up_wdata_int[0]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_2(0),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_2(0),
      I4 => up_es_wdata_2(0),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_wdata_int[0]_i_1__1_n_0\
    );
\up_wdata_int[10]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_2(10),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_2(10),
      I4 => up_es_wdata_2(10),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_wdata_int[10]_i_1__1_n_0\
    );
\up_wdata_int[11]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_2(11),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_2(11),
      I4 => up_es_wdata_2(11),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_wdata_int[11]_i_1__1_n_0\
    );
\up_wdata_int[12]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_2(12),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_2(12),
      I4 => up_es_wdata_2(12),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_wdata_int[12]_i_1__1_n_0\
    );
\up_wdata_int[13]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_2(13),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_2(13),
      I4 => up_es_wdata_2(13),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_wdata_int[13]_i_1__1_n_0\
    );
\up_wdata_int[14]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_2(14),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_2(14),
      I4 => up_es_wdata_2(14),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_wdata_int[14]_i_1__1_n_0\
    );
\up_wdata_int[15]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_2(15),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_2(15),
      I4 => up_es_wdata_2(15),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_wdata_int[15]_i_1__1_n_0\
    );
\up_wdata_int[1]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_2(1),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_2(1),
      I4 => up_es_wdata_2(1),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_wdata_int[1]_i_1__1_n_0\
    );
\up_wdata_int[2]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_2(2),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_2(2),
      I4 => up_es_wdata_2(2),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_wdata_int[2]_i_1__1_n_0\
    );
\up_wdata_int[3]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_2(3),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_2(3),
      I4 => up_es_wdata_2(3),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_wdata_int[3]_i_1__1_n_0\
    );
\up_wdata_int[4]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_2(4),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_2(4),
      I4 => up_es_wdata_2(4),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_wdata_int[4]_i_1__1_n_0\
    );
\up_wdata_int[5]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_2(5),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_2(5),
      I4 => up_es_wdata_2(5),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_wdata_int[5]_i_1__1_n_0\
    );
\up_wdata_int[6]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_2(6),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_2(6),
      I4 => up_es_wdata_2(6),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_wdata_int[6]_i_1__1_n_0\
    );
\up_wdata_int[7]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_2(7),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_2(7),
      I4 => up_es_wdata_2(7),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_wdata_int[7]_i_1__1_n_0\
    );
\up_wdata_int[8]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_2(8),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_2(8),
      I4 => up_es_wdata_2(8),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_wdata_int[8]_i_1__1_n_0\
    );
\up_wdata_int[9]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wdata_2(9),
      I2 => up_sel_int(0),
      I3 => up_rx_wdata_2(9),
      I4 => up_es_wdata_2(9),
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => \up_wdata_int[9]_i_1__1_n_0\
    );
\up_wdata_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[0]_i_1__1_n_0\,
      Q => up_wdata_int(0)
    );
\up_wdata_int_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[10]_i_1__1_n_0\,
      Q => up_wdata_int(10)
    );
\up_wdata_int_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[11]_i_1__1_n_0\,
      Q => up_wdata_int(11)
    );
\up_wdata_int_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[12]_i_1__1_n_0\,
      Q => up_wdata_int(12)
    );
\up_wdata_int_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[13]_i_1__1_n_0\,
      Q => up_wdata_int(13)
    );
\up_wdata_int_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[14]_i_1__1_n_0\,
      Q => up_wdata_int(14)
    );
\up_wdata_int_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[15]_i_1__1_n_0\,
      Q => up_wdata_int(15)
    );
\up_wdata_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[1]_i_1__1_n_0\,
      Q => up_wdata_int(1)
    );
\up_wdata_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[2]_i_1__1_n_0\,
      Q => up_wdata_int(2)
    );
\up_wdata_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[3]_i_1__1_n_0\,
      Q => up_wdata_int(3)
    );
\up_wdata_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[4]_i_1__1_n_0\,
      Q => up_wdata_int(4)
    );
\up_wdata_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[5]_i_1__1_n_0\,
      Q => up_wdata_int(5)
    );
\up_wdata_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[6]_i_1__1_n_0\,
      Q => up_wdata_int(6)
    );
\up_wdata_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[7]_i_1__1_n_0\,
      Q => up_wdata_int(7)
    );
\up_wdata_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[8]_i_1__1_n_0\,
      Q => up_wdata_int(8)
    );
\up_wdata_int_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => \up_wdata_int[9]_i_1__1_n_0\,
      Q => up_wdata_int(9)
    );
\up_wr_int_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => up_sel_int(1),
      I1 => up_tx_wr_2,
      I2 => up_sel_int(0),
      I3 => up_rx_wr_2,
      I4 => up_es_wr_2,
      I5 => \up_addr_int[8]_i_4__1_n_0\,
      O => up_wr_int2_out
    );
up_wr_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => up_wr_int_reg_0,
      D => up_wr_int2_out,
      Q => up_wr_int
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity util_adxcvr_0_util_adxcvr_xcm is
  port (
    qpll2ch_locked : out STD_LOGIC;
    qpll2ch_clk : out STD_LOGIC;
    qpll2ch_ref_clk : out STD_LOGIC;
    up_cm_rdata_0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_cm_ready_0 : out STD_LOGIC;
    up_cm_enb_0 : in STD_LOGIC;
    up_cm_addr_0 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    up_cm_wdata_0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_clk : in STD_LOGIC;
    qpll_ref_clk_0 : in STD_LOGIC;
    up_qpll_rst_0 : in STD_LOGIC;
    \up_rdata_int_reg[15]_0\ : in STD_LOGIC;
    up_cm_wr_0 : in STD_LOGIC
  );
end util_adxcvr_0_util_adxcvr_xcm;

architecture STRUCTURE of util_adxcvr_0_util_adxcvr_xcm is
  signal up_addr_int : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \up_addr_int[0]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_addr_int[1]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_addr_int[2]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_addr_int[3]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_addr_int[4]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_addr_int[5]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_addr_int[6]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_addr_int[7]_i_1__3_n_0\ : STD_LOGIC;
  signal up_enb_int : STD_LOGIC;
  signal \up_rdata_int[0]_i_1_n_0\ : STD_LOGIC;
  signal \up_rdata_int[10]_i_1_n_0\ : STD_LOGIC;
  signal \up_rdata_int[11]_i_1_n_0\ : STD_LOGIC;
  signal \up_rdata_int[12]_i_1_n_0\ : STD_LOGIC;
  signal \up_rdata_int[13]_i_1_n_0\ : STD_LOGIC;
  signal \up_rdata_int[14]_i_1_n_0\ : STD_LOGIC;
  signal \up_rdata_int[15]_i_1_n_0\ : STD_LOGIC;
  signal \up_rdata_int[1]_i_1_n_0\ : STD_LOGIC;
  signal \up_rdata_int[2]_i_1_n_0\ : STD_LOGIC;
  signal \up_rdata_int[3]_i_1_n_0\ : STD_LOGIC;
  signal \up_rdata_int[4]_i_1_n_0\ : STD_LOGIC;
  signal \up_rdata_int[5]_i_1_n_0\ : STD_LOGIC;
  signal \up_rdata_int[6]_i_1_n_0\ : STD_LOGIC;
  signal \up_rdata_int[7]_i_1_n_0\ : STD_LOGIC;
  signal \up_rdata_int[8]_i_1_n_0\ : STD_LOGIC;
  signal \up_rdata_int[9]_i_1_n_0\ : STD_LOGIC;
  signal up_rdata_s : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal up_ready_int : STD_LOGIC;
  signal up_ready_s : STD_LOGIC;
  signal up_sel_int : STD_LOGIC;
  signal up_sel_int_i_1_n_0 : STD_LOGIC;
  signal up_wdata_int : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \up_wdata_int[0]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_wdata_int[10]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_wdata_int[11]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_wdata_int[12]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_wdata_int[13]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_wdata_int[14]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_wdata_int[15]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_wdata_int[1]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_wdata_int[2]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_wdata_int[3]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_wdata_int[4]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_wdata_int[5]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_wdata_int[6]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_wdata_int[7]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_wdata_int[8]_i_1__3_n_0\ : STD_LOGIC;
  signal \up_wdata_int[9]_i_1__3_n_0\ : STD_LOGIC;
  signal up_wr_int : STD_LOGIC;
  signal up_wr_int_i_1_n_0 : STD_LOGIC;
  signal NLW_i_gtxe2_common_QPLLFBCLKLOST_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_common_QPLLREFCLKLOST_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_common_REFCLKOUTMONITOR_UNCONNECTED : STD_LOGIC;
  signal NLW_i_gtxe2_common_QPLLDMONITOR_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute BOX_TYPE : string;
  attribute BOX_TYPE of i_gtxe2_common : label is "PRIMITIVE";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \up_addr_int[0]_i_1__3\ : label is "soft_lutpair121";
  attribute SOFT_HLUTNM of \up_addr_int[1]_i_1__3\ : label is "soft_lutpair121";
  attribute SOFT_HLUTNM of \up_addr_int[2]_i_1__3\ : label is "soft_lutpair122";
  attribute SOFT_HLUTNM of \up_addr_int[3]_i_1__3\ : label is "soft_lutpair122";
  attribute SOFT_HLUTNM of \up_addr_int[4]_i_1__3\ : label is "soft_lutpair123";
  attribute SOFT_HLUTNM of \up_addr_int[5]_i_1__3\ : label is "soft_lutpair123";
  attribute SOFT_HLUTNM of \up_addr_int[6]_i_1__3\ : label is "soft_lutpair124";
  attribute SOFT_HLUTNM of \up_addr_int[7]_i_1__3\ : label is "soft_lutpair124";
  attribute SOFT_HLUTNM of \up_rdata_int[0]_i_1\ : label is "soft_lutpair113";
  attribute SOFT_HLUTNM of \up_rdata_int[10]_i_1\ : label is "soft_lutpair118";
  attribute SOFT_HLUTNM of \up_rdata_int[11]_i_1\ : label is "soft_lutpair118";
  attribute SOFT_HLUTNM of \up_rdata_int[12]_i_1\ : label is "soft_lutpair119";
  attribute SOFT_HLUTNM of \up_rdata_int[13]_i_1\ : label is "soft_lutpair119";
  attribute SOFT_HLUTNM of \up_rdata_int[14]_i_1\ : label is "soft_lutpair120";
  attribute SOFT_HLUTNM of \up_rdata_int[15]_i_1\ : label is "soft_lutpair120";
  attribute SOFT_HLUTNM of \up_rdata_int[1]_i_1\ : label is "soft_lutpair113";
  attribute SOFT_HLUTNM of \up_rdata_int[2]_i_1\ : label is "soft_lutpair114";
  attribute SOFT_HLUTNM of \up_rdata_int[3]_i_1\ : label is "soft_lutpair114";
  attribute SOFT_HLUTNM of \up_rdata_int[4]_i_1\ : label is "soft_lutpair115";
  attribute SOFT_HLUTNM of \up_rdata_int[5]_i_1\ : label is "soft_lutpair115";
  attribute SOFT_HLUTNM of \up_rdata_int[6]_i_1\ : label is "soft_lutpair116";
  attribute SOFT_HLUTNM of \up_rdata_int[7]_i_1\ : label is "soft_lutpair116";
  attribute SOFT_HLUTNM of \up_rdata_int[8]_i_1\ : label is "soft_lutpair117";
  attribute SOFT_HLUTNM of \up_rdata_int[9]_i_1\ : label is "soft_lutpair117";
  attribute SOFT_HLUTNM of up_ready_int_i_1 : label is "soft_lutpair112";
  attribute SOFT_HLUTNM of up_sel_int_i_1 : label is "soft_lutpair112";
  attribute SOFT_HLUTNM of \up_wdata_int[0]_i_1__3\ : label is "soft_lutpair125";
  attribute SOFT_HLUTNM of \up_wdata_int[10]_i_1__3\ : label is "soft_lutpair130";
  attribute SOFT_HLUTNM of \up_wdata_int[11]_i_1__3\ : label is "soft_lutpair130";
  attribute SOFT_HLUTNM of \up_wdata_int[12]_i_1__3\ : label is "soft_lutpair131";
  attribute SOFT_HLUTNM of \up_wdata_int[13]_i_1__3\ : label is "soft_lutpair131";
  attribute SOFT_HLUTNM of \up_wdata_int[14]_i_1__3\ : label is "soft_lutpair132";
  attribute SOFT_HLUTNM of \up_wdata_int[15]_i_1__3\ : label is "soft_lutpair132";
  attribute SOFT_HLUTNM of \up_wdata_int[1]_i_1__3\ : label is "soft_lutpair125";
  attribute SOFT_HLUTNM of \up_wdata_int[2]_i_1__3\ : label is "soft_lutpair126";
  attribute SOFT_HLUTNM of \up_wdata_int[3]_i_1__3\ : label is "soft_lutpair126";
  attribute SOFT_HLUTNM of \up_wdata_int[4]_i_1__3\ : label is "soft_lutpair127";
  attribute SOFT_HLUTNM of \up_wdata_int[5]_i_1__3\ : label is "soft_lutpair127";
  attribute SOFT_HLUTNM of \up_wdata_int[6]_i_1__3\ : label is "soft_lutpair128";
  attribute SOFT_HLUTNM of \up_wdata_int[7]_i_1__3\ : label is "soft_lutpair128";
  attribute SOFT_HLUTNM of \up_wdata_int[8]_i_1__3\ : label is "soft_lutpair129";
  attribute SOFT_HLUTNM of \up_wdata_int[9]_i_1__3\ : label is "soft_lutpair129";
begin
i_gtxe2_common: unisim.vcomponents.GTXE2_COMMON
    generic map(
      BIAS_CFG => X"0000040000001000",
      COMMON_CFG => X"00000000",
      IS_DRPCLK_INVERTED => '0',
      IS_GTGREFCLK_INVERTED => '0',
      IS_QPLLLOCKDETCLK_INVERTED => '0',
      QPLL_CFG => X"06801C1",
      QPLL_CLKOUT_CFG => B"0000",
      QPLL_COARSE_FREQ_OVRD => B"010000",
      QPLL_COARSE_FREQ_OVRD_EN => '0',
      QPLL_CP => B"0000011111",
      QPLL_CP_MONITOR_EN => '0',
      QPLL_DMONITOR_SEL => '0',
      QPLL_FBDIV => B"0000110000",
      QPLL_FBDIV_MONITOR_EN => '0',
      QPLL_FBDIV_RATIO => '1',
      QPLL_INIT_CFG => X"000006",
      QPLL_LOCK_CFG => X"21E8",
      QPLL_LPF => B"1111",
      QPLL_REFCLK_DIV => 1,
      SIM_QPLLREFCLK_SEL => B"001",
      SIM_RESET_SPEEDUP => "TRUE",
      SIM_VERSION => "4.0"
    )
        port map (
      BGBYPASSB => '1',
      BGMONITORENB => '1',
      BGPDB => '1',
      BGRCALOVRD(4 downto 0) => B"11111",
      DRPADDR(7 downto 0) => up_addr_int(7 downto 0),
      DRPCLK => up_clk,
      DRPDI(15 downto 0) => up_wdata_int(15 downto 0),
      DRPDO(15 downto 0) => up_rdata_s(15 downto 0),
      DRPEN => up_enb_int,
      DRPRDY => up_ready_s,
      DRPWE => up_wr_int,
      GTGREFCLK => '0',
      GTNORTHREFCLK0 => '0',
      GTNORTHREFCLK1 => '0',
      GTREFCLK0 => qpll_ref_clk_0,
      GTREFCLK1 => '0',
      GTSOUTHREFCLK0 => '0',
      GTSOUTHREFCLK1 => '0',
      PMARSVD(7 downto 0) => B"00000000",
      QPLLDMONITOR(7 downto 0) => NLW_i_gtxe2_common_QPLLDMONITOR_UNCONNECTED(7 downto 0),
      QPLLFBCLKLOST => NLW_i_gtxe2_common_QPLLFBCLKLOST_UNCONNECTED,
      QPLLLOCK => qpll2ch_locked,
      QPLLLOCKDETCLK => up_clk,
      QPLLLOCKEN => '1',
      QPLLOUTCLK => qpll2ch_clk,
      QPLLOUTREFCLK => qpll2ch_ref_clk,
      QPLLOUTRESET => '0',
      QPLLPD => '0',
      QPLLREFCLKLOST => NLW_i_gtxe2_common_QPLLREFCLKLOST_UNCONNECTED,
      QPLLREFCLKSEL(2 downto 0) => B"001",
      QPLLRESET => up_qpll_rst_0,
      QPLLRSVD1(15 downto 0) => B"0000000000000000",
      QPLLRSVD2(4 downto 0) => B"11111",
      RCALENB => '1',
      REFCLKOUTMONITOR => NLW_i_gtxe2_common_REFCLKOUTMONITOR_UNCONNECTED
    );
\up_addr_int[0]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_addr_0(0),
      O => \up_addr_int[0]_i_1__3_n_0\
    );
\up_addr_int[1]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_addr_0(1),
      O => \up_addr_int[1]_i_1__3_n_0\
    );
\up_addr_int[2]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_addr_0(2),
      O => \up_addr_int[2]_i_1__3_n_0\
    );
\up_addr_int[3]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_addr_0(3),
      O => \up_addr_int[3]_i_1__3_n_0\
    );
\up_addr_int[4]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_addr_0(4),
      O => \up_addr_int[4]_i_1__3_n_0\
    );
\up_addr_int[5]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_addr_0(5),
      O => \up_addr_int[5]_i_1__3_n_0\
    );
\up_addr_int[6]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_addr_0(6),
      O => \up_addr_int[6]_i_1__3_n_0\
    );
\up_addr_int[7]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_addr_0(7),
      O => \up_addr_int[7]_i_1__3_n_0\
    );
\up_addr_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_addr_int[0]_i_1__3_n_0\,
      Q => up_addr_int(0)
    );
\up_addr_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_addr_int[1]_i_1__3_n_0\,
      Q => up_addr_int(1)
    );
\up_addr_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_addr_int[2]_i_1__3_n_0\,
      Q => up_addr_int(2)
    );
\up_addr_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_addr_int[3]_i_1__3_n_0\,
      Q => up_addr_int(3)
    );
\up_addr_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_addr_int[4]_i_1__3_n_0\,
      Q => up_addr_int(4)
    );
\up_addr_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_addr_int[5]_i_1__3_n_0\,
      Q => up_addr_int(5)
    );
\up_addr_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_addr_int[6]_i_1__3_n_0\,
      Q => up_addr_int(6)
    );
\up_addr_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_addr_int[7]_i_1__3_n_0\,
      Q => up_addr_int(7)
    );
up_enb_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => up_cm_enb_0,
      Q => up_enb_int
    );
\up_rdata_int[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_sel_int,
      I1 => up_rdata_s(0),
      O => \up_rdata_int[0]_i_1_n_0\
    );
\up_rdata_int[10]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_sel_int,
      I1 => up_rdata_s(10),
      O => \up_rdata_int[10]_i_1_n_0\
    );
\up_rdata_int[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_sel_int,
      I1 => up_rdata_s(11),
      O => \up_rdata_int[11]_i_1_n_0\
    );
\up_rdata_int[12]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_sel_int,
      I1 => up_rdata_s(12),
      O => \up_rdata_int[12]_i_1_n_0\
    );
\up_rdata_int[13]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_sel_int,
      I1 => up_rdata_s(13),
      O => \up_rdata_int[13]_i_1_n_0\
    );
\up_rdata_int[14]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_sel_int,
      I1 => up_rdata_s(14),
      O => \up_rdata_int[14]_i_1_n_0\
    );
\up_rdata_int[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_sel_int,
      I1 => up_rdata_s(15),
      O => \up_rdata_int[15]_i_1_n_0\
    );
\up_rdata_int[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_sel_int,
      I1 => up_rdata_s(1),
      O => \up_rdata_int[1]_i_1_n_0\
    );
\up_rdata_int[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_sel_int,
      I1 => up_rdata_s(2),
      O => \up_rdata_int[2]_i_1_n_0\
    );
\up_rdata_int[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_sel_int,
      I1 => up_rdata_s(3),
      O => \up_rdata_int[3]_i_1_n_0\
    );
\up_rdata_int[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_sel_int,
      I1 => up_rdata_s(4),
      O => \up_rdata_int[4]_i_1_n_0\
    );
\up_rdata_int[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_sel_int,
      I1 => up_rdata_s(5),
      O => \up_rdata_int[5]_i_1_n_0\
    );
\up_rdata_int[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_sel_int,
      I1 => up_rdata_s(6),
      O => \up_rdata_int[6]_i_1_n_0\
    );
\up_rdata_int[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_sel_int,
      I1 => up_rdata_s(7),
      O => \up_rdata_int[7]_i_1_n_0\
    );
\up_rdata_int[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_sel_int,
      I1 => up_rdata_s(8),
      O => \up_rdata_int[8]_i_1_n_0\
    );
\up_rdata_int[9]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_sel_int,
      I1 => up_rdata_s(9),
      O => \up_rdata_int[9]_i_1_n_0\
    );
\up_rdata_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_rdata_int[0]_i_1_n_0\,
      Q => up_cm_rdata_0(0)
    );
\up_rdata_int_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_rdata_int[10]_i_1_n_0\,
      Q => up_cm_rdata_0(10)
    );
\up_rdata_int_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_rdata_int[11]_i_1_n_0\,
      Q => up_cm_rdata_0(11)
    );
\up_rdata_int_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_rdata_int[12]_i_1_n_0\,
      Q => up_cm_rdata_0(12)
    );
\up_rdata_int_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_rdata_int[13]_i_1_n_0\,
      Q => up_cm_rdata_0(13)
    );
\up_rdata_int_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_rdata_int[14]_i_1_n_0\,
      Q => up_cm_rdata_0(14)
    );
\up_rdata_int_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_rdata_int[15]_i_1_n_0\,
      Q => up_cm_rdata_0(15)
    );
\up_rdata_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_rdata_int[1]_i_1_n_0\,
      Q => up_cm_rdata_0(1)
    );
\up_rdata_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_rdata_int[2]_i_1_n_0\,
      Q => up_cm_rdata_0(2)
    );
\up_rdata_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_rdata_int[3]_i_1_n_0\,
      Q => up_cm_rdata_0(3)
    );
\up_rdata_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_rdata_int[4]_i_1_n_0\,
      Q => up_cm_rdata_0(4)
    );
\up_rdata_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_rdata_int[5]_i_1_n_0\,
      Q => up_cm_rdata_0(5)
    );
\up_rdata_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_rdata_int[6]_i_1_n_0\,
      Q => up_cm_rdata_0(6)
    );
\up_rdata_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_rdata_int[7]_i_1_n_0\,
      Q => up_cm_rdata_0(7)
    );
\up_rdata_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_rdata_int[8]_i_1_n_0\,
      Q => up_cm_rdata_0(8)
    );
\up_rdata_int_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_rdata_int[9]_i_1_n_0\,
      Q => up_cm_rdata_0(9)
    );
up_ready_int_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_sel_int,
      I1 => up_ready_s,
      O => up_ready_int
    );
up_ready_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => up_ready_int,
      Q => up_cm_ready_0
    );
up_sel_int_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_ready_s,
      I2 => up_sel_int,
      O => up_sel_int_i_1_n_0
    );
up_sel_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => up_sel_int_i_1_n_0,
      Q => up_sel_int
    );
\up_wdata_int[0]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_wdata_0(0),
      O => \up_wdata_int[0]_i_1__3_n_0\
    );
\up_wdata_int[10]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_wdata_0(10),
      O => \up_wdata_int[10]_i_1__3_n_0\
    );
\up_wdata_int[11]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_wdata_0(11),
      O => \up_wdata_int[11]_i_1__3_n_0\
    );
\up_wdata_int[12]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_wdata_0(12),
      O => \up_wdata_int[12]_i_1__3_n_0\
    );
\up_wdata_int[13]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_wdata_0(13),
      O => \up_wdata_int[13]_i_1__3_n_0\
    );
\up_wdata_int[14]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_wdata_0(14),
      O => \up_wdata_int[14]_i_1__3_n_0\
    );
\up_wdata_int[15]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_wdata_0(15),
      O => \up_wdata_int[15]_i_1__3_n_0\
    );
\up_wdata_int[1]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_wdata_0(1),
      O => \up_wdata_int[1]_i_1__3_n_0\
    );
\up_wdata_int[2]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_wdata_0(2),
      O => \up_wdata_int[2]_i_1__3_n_0\
    );
\up_wdata_int[3]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_wdata_0(3),
      O => \up_wdata_int[3]_i_1__3_n_0\
    );
\up_wdata_int[4]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_wdata_0(4),
      O => \up_wdata_int[4]_i_1__3_n_0\
    );
\up_wdata_int[5]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_wdata_0(5),
      O => \up_wdata_int[5]_i_1__3_n_0\
    );
\up_wdata_int[6]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_wdata_0(6),
      O => \up_wdata_int[6]_i_1__3_n_0\
    );
\up_wdata_int[7]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_wdata_0(7),
      O => \up_wdata_int[7]_i_1__3_n_0\
    );
\up_wdata_int[8]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_wdata_0(8),
      O => \up_wdata_int[8]_i_1__3_n_0\
    );
\up_wdata_int[9]_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_wdata_0(9),
      O => \up_wdata_int[9]_i_1__3_n_0\
    );
\up_wdata_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_wdata_int[0]_i_1__3_n_0\,
      Q => up_wdata_int(0)
    );
\up_wdata_int_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_wdata_int[10]_i_1__3_n_0\,
      Q => up_wdata_int(10)
    );
\up_wdata_int_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_wdata_int[11]_i_1__3_n_0\,
      Q => up_wdata_int(11)
    );
\up_wdata_int_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_wdata_int[12]_i_1__3_n_0\,
      Q => up_wdata_int(12)
    );
\up_wdata_int_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_wdata_int[13]_i_1__3_n_0\,
      Q => up_wdata_int(13)
    );
\up_wdata_int_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_wdata_int[14]_i_1__3_n_0\,
      Q => up_wdata_int(14)
    );
\up_wdata_int_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_wdata_int[15]_i_1__3_n_0\,
      Q => up_wdata_int(15)
    );
\up_wdata_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_wdata_int[1]_i_1__3_n_0\,
      Q => up_wdata_int(1)
    );
\up_wdata_int_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_wdata_int[2]_i_1__3_n_0\,
      Q => up_wdata_int(2)
    );
\up_wdata_int_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_wdata_int[3]_i_1__3_n_0\,
      Q => up_wdata_int(3)
    );
\up_wdata_int_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_wdata_int[4]_i_1__3_n_0\,
      Q => up_wdata_int(4)
    );
\up_wdata_int_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_wdata_int[5]_i_1__3_n_0\,
      Q => up_wdata_int(5)
    );
\up_wdata_int_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_wdata_int[6]_i_1__3_n_0\,
      Q => up_wdata_int(6)
    );
\up_wdata_int_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_wdata_int[7]_i_1__3_n_0\,
      Q => up_wdata_int(7)
    );
\up_wdata_int_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_wdata_int[8]_i_1__3_n_0\,
      Q => up_wdata_int(8)
    );
\up_wdata_int_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => \up_wdata_int[9]_i_1__3_n_0\,
      Q => up_wdata_int(9)
    );
up_wr_int_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => up_cm_enb_0,
      I1 => up_cm_wr_0,
      O => up_wr_int_i_1_n_0
    );
up_wr_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => up_clk,
      CE => '1',
      CLR => \up_rdata_int_reg[15]_0\,
      D => up_wr_int_i_1_n_0,
      Q => up_wr_int
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity util_adxcvr_0_util_adxcvr is
  port (
    up_rstn : in STD_LOGIC;
    up_clk : in STD_LOGIC;
    qpll_ref_clk_0 : in STD_LOGIC;
    up_qpll_rst_0 : in STD_LOGIC;
    cpll_ref_clk_0 : in STD_LOGIC;
    up_cpll_rst_0 : in STD_LOGIC;
    rx_0_p : in STD_LOGIC;
    rx_0_n : in STD_LOGIC;
    rx_out_clk_0 : out STD_LOGIC;
    rx_clk_0 : in STD_LOGIC;
    rx_charisk_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_data_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_calign_0 : in STD_LOGIC;
    tx_0_p : out STD_LOGIC;
    tx_0_n : out STD_LOGIC;
    tx_out_clk_0 : out STD_LOGIC;
    tx_clk_0 : in STD_LOGIC;
    tx_charisk_0 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tx_data_0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    up_cm_enb_0 : in STD_LOGIC;
    up_cm_addr_0 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_cm_wr_0 : in STD_LOGIC;
    up_cm_wdata_0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_cm_rdata_0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_cm_ready_0 : out STD_LOGIC;
    up_es_enb_0 : in STD_LOGIC;
    up_es_addr_0 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_es_wr_0 : in STD_LOGIC;
    up_es_wdata_0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_rdata_0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_ready_0 : out STD_LOGIC;
    up_es_reset_0 : in STD_LOGIC;
    up_rx_pll_locked_0 : out STD_LOGIC;
    up_rx_rst_0 : in STD_LOGIC;
    up_rx_user_ready_0 : in STD_LOGIC;
    up_rx_rst_done_0 : out STD_LOGIC;
    up_rx_lpm_dfe_n_0 : in STD_LOGIC;
    up_rx_rate_0 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_sys_clk_sel_0 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_0 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_enb_0 : in STD_LOGIC;
    up_rx_addr_0 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_rx_wr_0 : in STD_LOGIC;
    up_rx_wdata_0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_ready_0 : out STD_LOGIC;
    up_tx_pll_locked_0 : out STD_LOGIC;
    up_tx_rst_0 : in STD_LOGIC;
    up_tx_user_ready_0 : in STD_LOGIC;
    up_tx_rst_done_0 : out STD_LOGIC;
    up_tx_lpm_dfe_n_0 : in STD_LOGIC;
    up_tx_rate_0 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_sys_clk_sel_0 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_out_clk_sel_0 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_0 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_postcursor_0 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_0 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_enb_0 : in STD_LOGIC;
    up_tx_addr_0 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_tx_wr_0 : in STD_LOGIC;
    up_tx_wdata_0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_ready_0 : out STD_LOGIC;
    cpll_ref_clk_1 : in STD_LOGIC;
    up_cpll_rst_1 : in STD_LOGIC;
    rx_1_p : in STD_LOGIC;
    rx_1_n : in STD_LOGIC;
    rx_out_clk_1 : out STD_LOGIC;
    rx_clk_1 : in STD_LOGIC;
    rx_charisk_1 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_1 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_1 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_data_1 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_calign_1 : in STD_LOGIC;
    tx_1_p : out STD_LOGIC;
    tx_1_n : out STD_LOGIC;
    tx_out_clk_1 : out STD_LOGIC;
    tx_clk_1 : in STD_LOGIC;
    tx_charisk_1 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tx_data_1 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    up_es_enb_1 : in STD_LOGIC;
    up_es_addr_1 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_es_wr_1 : in STD_LOGIC;
    up_es_wdata_1 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_rdata_1 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_ready_1 : out STD_LOGIC;
    up_es_reset_1 : in STD_LOGIC;
    up_rx_pll_locked_1 : out STD_LOGIC;
    up_rx_rst_1 : in STD_LOGIC;
    up_rx_user_ready_1 : in STD_LOGIC;
    up_rx_rst_done_1 : out STD_LOGIC;
    up_rx_lpm_dfe_n_1 : in STD_LOGIC;
    up_rx_rate_1 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_sys_clk_sel_1 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_1 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_enb_1 : in STD_LOGIC;
    up_rx_addr_1 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_rx_wr_1 : in STD_LOGIC;
    up_rx_wdata_1 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_1 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_ready_1 : out STD_LOGIC;
    up_tx_pll_locked_1 : out STD_LOGIC;
    up_tx_rst_1 : in STD_LOGIC;
    up_tx_user_ready_1 : in STD_LOGIC;
    up_tx_rst_done_1 : out STD_LOGIC;
    up_tx_lpm_dfe_n_1 : in STD_LOGIC;
    up_tx_rate_1 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_sys_clk_sel_1 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_out_clk_sel_1 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_1 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_postcursor_1 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_1 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_enb_1 : in STD_LOGIC;
    up_tx_addr_1 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_tx_wr_1 : in STD_LOGIC;
    up_tx_wdata_1 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_1 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_ready_1 : out STD_LOGIC;
    cpll_ref_clk_2 : in STD_LOGIC;
    up_cpll_rst_2 : in STD_LOGIC;
    rx_2_p : in STD_LOGIC;
    rx_2_n : in STD_LOGIC;
    rx_out_clk_2 : out STD_LOGIC;
    rx_clk_2 : in STD_LOGIC;
    rx_charisk_2 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_2 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_2 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_data_2 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_calign_2 : in STD_LOGIC;
    tx_2_p : out STD_LOGIC;
    tx_2_n : out STD_LOGIC;
    tx_out_clk_2 : out STD_LOGIC;
    tx_clk_2 : in STD_LOGIC;
    tx_charisk_2 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tx_data_2 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    up_es_enb_2 : in STD_LOGIC;
    up_es_addr_2 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_es_wr_2 : in STD_LOGIC;
    up_es_wdata_2 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_rdata_2 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_ready_2 : out STD_LOGIC;
    up_es_reset_2 : in STD_LOGIC;
    up_rx_pll_locked_2 : out STD_LOGIC;
    up_rx_rst_2 : in STD_LOGIC;
    up_rx_user_ready_2 : in STD_LOGIC;
    up_rx_rst_done_2 : out STD_LOGIC;
    up_rx_lpm_dfe_n_2 : in STD_LOGIC;
    up_rx_rate_2 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_sys_clk_sel_2 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_2 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_enb_2 : in STD_LOGIC;
    up_rx_addr_2 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_rx_wr_2 : in STD_LOGIC;
    up_rx_wdata_2 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_2 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_ready_2 : out STD_LOGIC;
    up_tx_pll_locked_2 : out STD_LOGIC;
    up_tx_rst_2 : in STD_LOGIC;
    up_tx_user_ready_2 : in STD_LOGIC;
    up_tx_rst_done_2 : out STD_LOGIC;
    up_tx_lpm_dfe_n_2 : in STD_LOGIC;
    up_tx_rate_2 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_sys_clk_sel_2 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_out_clk_sel_2 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_2 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_postcursor_2 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_2 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_enb_2 : in STD_LOGIC;
    up_tx_addr_2 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_tx_wr_2 : in STD_LOGIC;
    up_tx_wdata_2 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_2 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_ready_2 : out STD_LOGIC;
    cpll_ref_clk_3 : in STD_LOGIC;
    up_cpll_rst_3 : in STD_LOGIC;
    rx_3_p : in STD_LOGIC;
    rx_3_n : in STD_LOGIC;
    rx_out_clk_3 : out STD_LOGIC;
    rx_clk_3 : in STD_LOGIC;
    rx_charisk_3 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_3 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_3 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_data_3 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_calign_3 : in STD_LOGIC;
    tx_3_p : out STD_LOGIC;
    tx_3_n : out STD_LOGIC;
    tx_out_clk_3 : out STD_LOGIC;
    tx_clk_3 : in STD_LOGIC;
    tx_charisk_3 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tx_data_3 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    up_es_enb_3 : in STD_LOGIC;
    up_es_addr_3 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_es_wr_3 : in STD_LOGIC;
    up_es_wdata_3 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_rdata_3 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_ready_3 : out STD_LOGIC;
    up_es_reset_3 : in STD_LOGIC;
    up_rx_pll_locked_3 : out STD_LOGIC;
    up_rx_rst_3 : in STD_LOGIC;
    up_rx_user_ready_3 : in STD_LOGIC;
    up_rx_rst_done_3 : out STD_LOGIC;
    up_rx_lpm_dfe_n_3 : in STD_LOGIC;
    up_rx_rate_3 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_sys_clk_sel_3 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_3 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_enb_3 : in STD_LOGIC;
    up_rx_addr_3 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_rx_wr_3 : in STD_LOGIC;
    up_rx_wdata_3 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_3 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_ready_3 : out STD_LOGIC;
    up_tx_pll_locked_3 : out STD_LOGIC;
    up_tx_rst_3 : in STD_LOGIC;
    up_tx_user_ready_3 : in STD_LOGIC;
    up_tx_rst_done_3 : out STD_LOGIC;
    up_tx_lpm_dfe_n_3 : in STD_LOGIC;
    up_tx_rate_3 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_sys_clk_sel_3 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_out_clk_sel_3 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_3 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_postcursor_3 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_3 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_enb_3 : in STD_LOGIC;
    up_tx_addr_3 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_tx_wr_3 : in STD_LOGIC;
    up_tx_wdata_3 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_3 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_ready_3 : out STD_LOGIC;
    qpll_ref_clk_4 : in STD_LOGIC;
    up_qpll_rst_4 : in STD_LOGIC;
    cpll_ref_clk_4 : in STD_LOGIC;
    up_cpll_rst_4 : in STD_LOGIC;
    rx_4_p : in STD_LOGIC;
    rx_4_n : in STD_LOGIC;
    rx_out_clk_4 : out STD_LOGIC;
    rx_clk_4 : in STD_LOGIC;
    rx_charisk_4 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_4 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_4 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_data_4 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_calign_4 : in STD_LOGIC;
    tx_4_p : out STD_LOGIC;
    tx_4_n : out STD_LOGIC;
    tx_out_clk_4 : out STD_LOGIC;
    tx_clk_4 : in STD_LOGIC;
    tx_charisk_4 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tx_data_4 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    up_cm_enb_4 : in STD_LOGIC;
    up_cm_addr_4 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_cm_wr_4 : in STD_LOGIC;
    up_cm_wdata_4 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_cm_rdata_4 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_cm_ready_4 : out STD_LOGIC;
    up_es_enb_4 : in STD_LOGIC;
    up_es_addr_4 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_es_wr_4 : in STD_LOGIC;
    up_es_wdata_4 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_rdata_4 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_ready_4 : out STD_LOGIC;
    up_es_reset_4 : in STD_LOGIC;
    up_rx_pll_locked_4 : out STD_LOGIC;
    up_rx_rst_4 : in STD_LOGIC;
    up_rx_user_ready_4 : in STD_LOGIC;
    up_rx_rst_done_4 : out STD_LOGIC;
    up_rx_lpm_dfe_n_4 : in STD_LOGIC;
    up_rx_rate_4 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_sys_clk_sel_4 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_4 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_enb_4 : in STD_LOGIC;
    up_rx_addr_4 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_rx_wr_4 : in STD_LOGIC;
    up_rx_wdata_4 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_4 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_ready_4 : out STD_LOGIC;
    up_tx_pll_locked_4 : out STD_LOGIC;
    up_tx_rst_4 : in STD_LOGIC;
    up_tx_user_ready_4 : in STD_LOGIC;
    up_tx_rst_done_4 : out STD_LOGIC;
    up_tx_lpm_dfe_n_4 : in STD_LOGIC;
    up_tx_rate_4 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_sys_clk_sel_4 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_out_clk_sel_4 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_4 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_postcursor_4 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_4 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_enb_4 : in STD_LOGIC;
    up_tx_addr_4 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_tx_wr_4 : in STD_LOGIC;
    up_tx_wdata_4 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_4 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_ready_4 : out STD_LOGIC;
    cpll_ref_clk_5 : in STD_LOGIC;
    up_cpll_rst_5 : in STD_LOGIC;
    rx_5_p : in STD_LOGIC;
    rx_5_n : in STD_LOGIC;
    rx_out_clk_5 : out STD_LOGIC;
    rx_clk_5 : in STD_LOGIC;
    rx_charisk_5 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_5 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_5 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_data_5 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_calign_5 : in STD_LOGIC;
    tx_5_p : out STD_LOGIC;
    tx_5_n : out STD_LOGIC;
    tx_out_clk_5 : out STD_LOGIC;
    tx_clk_5 : in STD_LOGIC;
    tx_charisk_5 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tx_data_5 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    up_es_enb_5 : in STD_LOGIC;
    up_es_addr_5 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_es_wr_5 : in STD_LOGIC;
    up_es_wdata_5 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_rdata_5 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_ready_5 : out STD_LOGIC;
    up_es_reset_5 : in STD_LOGIC;
    up_rx_pll_locked_5 : out STD_LOGIC;
    up_rx_rst_5 : in STD_LOGIC;
    up_rx_user_ready_5 : in STD_LOGIC;
    up_rx_rst_done_5 : out STD_LOGIC;
    up_rx_lpm_dfe_n_5 : in STD_LOGIC;
    up_rx_rate_5 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_sys_clk_sel_5 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_5 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_enb_5 : in STD_LOGIC;
    up_rx_addr_5 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_rx_wr_5 : in STD_LOGIC;
    up_rx_wdata_5 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_5 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_ready_5 : out STD_LOGIC;
    up_tx_pll_locked_5 : out STD_LOGIC;
    up_tx_rst_5 : in STD_LOGIC;
    up_tx_user_ready_5 : in STD_LOGIC;
    up_tx_rst_done_5 : out STD_LOGIC;
    up_tx_lpm_dfe_n_5 : in STD_LOGIC;
    up_tx_rate_5 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_sys_clk_sel_5 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_out_clk_sel_5 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_5 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_postcursor_5 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_5 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_enb_5 : in STD_LOGIC;
    up_tx_addr_5 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_tx_wr_5 : in STD_LOGIC;
    up_tx_wdata_5 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_5 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_ready_5 : out STD_LOGIC;
    cpll_ref_clk_6 : in STD_LOGIC;
    up_cpll_rst_6 : in STD_LOGIC;
    rx_6_p : in STD_LOGIC;
    rx_6_n : in STD_LOGIC;
    rx_out_clk_6 : out STD_LOGIC;
    rx_clk_6 : in STD_LOGIC;
    rx_charisk_6 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_6 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_6 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_data_6 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_calign_6 : in STD_LOGIC;
    tx_6_p : out STD_LOGIC;
    tx_6_n : out STD_LOGIC;
    tx_out_clk_6 : out STD_LOGIC;
    tx_clk_6 : in STD_LOGIC;
    tx_charisk_6 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tx_data_6 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    up_es_enb_6 : in STD_LOGIC;
    up_es_addr_6 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_es_wr_6 : in STD_LOGIC;
    up_es_wdata_6 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_rdata_6 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_ready_6 : out STD_LOGIC;
    up_es_reset_6 : in STD_LOGIC;
    up_rx_pll_locked_6 : out STD_LOGIC;
    up_rx_rst_6 : in STD_LOGIC;
    up_rx_user_ready_6 : in STD_LOGIC;
    up_rx_rst_done_6 : out STD_LOGIC;
    up_rx_lpm_dfe_n_6 : in STD_LOGIC;
    up_rx_rate_6 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_sys_clk_sel_6 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_6 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_enb_6 : in STD_LOGIC;
    up_rx_addr_6 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_rx_wr_6 : in STD_LOGIC;
    up_rx_wdata_6 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_6 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_ready_6 : out STD_LOGIC;
    up_tx_pll_locked_6 : out STD_LOGIC;
    up_tx_rst_6 : in STD_LOGIC;
    up_tx_user_ready_6 : in STD_LOGIC;
    up_tx_rst_done_6 : out STD_LOGIC;
    up_tx_lpm_dfe_n_6 : in STD_LOGIC;
    up_tx_rate_6 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_sys_clk_sel_6 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_out_clk_sel_6 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_6 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_postcursor_6 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_6 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_enb_6 : in STD_LOGIC;
    up_tx_addr_6 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_tx_wr_6 : in STD_LOGIC;
    up_tx_wdata_6 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_6 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_ready_6 : out STD_LOGIC;
    cpll_ref_clk_7 : in STD_LOGIC;
    up_cpll_rst_7 : in STD_LOGIC;
    rx_7_p : in STD_LOGIC;
    rx_7_n : in STD_LOGIC;
    rx_out_clk_7 : out STD_LOGIC;
    rx_clk_7 : in STD_LOGIC;
    rx_charisk_7 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_7 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_7 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_data_7 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_calign_7 : in STD_LOGIC;
    tx_7_p : out STD_LOGIC;
    tx_7_n : out STD_LOGIC;
    tx_out_clk_7 : out STD_LOGIC;
    tx_clk_7 : in STD_LOGIC;
    tx_charisk_7 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tx_data_7 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    up_es_enb_7 : in STD_LOGIC;
    up_es_addr_7 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_es_wr_7 : in STD_LOGIC;
    up_es_wdata_7 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_rdata_7 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_ready_7 : out STD_LOGIC;
    up_es_reset_7 : in STD_LOGIC;
    up_rx_pll_locked_7 : out STD_LOGIC;
    up_rx_rst_7 : in STD_LOGIC;
    up_rx_user_ready_7 : in STD_LOGIC;
    up_rx_rst_done_7 : out STD_LOGIC;
    up_rx_lpm_dfe_n_7 : in STD_LOGIC;
    up_rx_rate_7 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_sys_clk_sel_7 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_7 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_enb_7 : in STD_LOGIC;
    up_rx_addr_7 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_rx_wr_7 : in STD_LOGIC;
    up_rx_wdata_7 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_7 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_ready_7 : out STD_LOGIC;
    up_tx_pll_locked_7 : out STD_LOGIC;
    up_tx_rst_7 : in STD_LOGIC;
    up_tx_user_ready_7 : in STD_LOGIC;
    up_tx_rst_done_7 : out STD_LOGIC;
    up_tx_lpm_dfe_n_7 : in STD_LOGIC;
    up_tx_rate_7 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_sys_clk_sel_7 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_out_clk_sel_7 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_7 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_postcursor_7 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_7 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_enb_7 : in STD_LOGIC;
    up_tx_addr_7 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_tx_wr_7 : in STD_LOGIC;
    up_tx_wdata_7 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_7 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_ready_7 : out STD_LOGIC;
    qpll_ref_clk_8 : in STD_LOGIC;
    up_qpll_rst_8 : in STD_LOGIC;
    cpll_ref_clk_8 : in STD_LOGIC;
    up_cpll_rst_8 : in STD_LOGIC;
    rx_8_p : in STD_LOGIC;
    rx_8_n : in STD_LOGIC;
    rx_out_clk_8 : out STD_LOGIC;
    rx_clk_8 : in STD_LOGIC;
    rx_charisk_8 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_8 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_8 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_data_8 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_calign_8 : in STD_LOGIC;
    tx_8_p : out STD_LOGIC;
    tx_8_n : out STD_LOGIC;
    tx_out_clk_8 : out STD_LOGIC;
    tx_clk_8 : in STD_LOGIC;
    tx_charisk_8 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tx_data_8 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    up_cm_enb_8 : in STD_LOGIC;
    up_cm_addr_8 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_cm_wr_8 : in STD_LOGIC;
    up_cm_wdata_8 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_cm_rdata_8 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_cm_ready_8 : out STD_LOGIC;
    up_es_enb_8 : in STD_LOGIC;
    up_es_addr_8 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_es_wr_8 : in STD_LOGIC;
    up_es_wdata_8 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_rdata_8 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_ready_8 : out STD_LOGIC;
    up_es_reset_8 : in STD_LOGIC;
    up_rx_pll_locked_8 : out STD_LOGIC;
    up_rx_rst_8 : in STD_LOGIC;
    up_rx_user_ready_8 : in STD_LOGIC;
    up_rx_rst_done_8 : out STD_LOGIC;
    up_rx_lpm_dfe_n_8 : in STD_LOGIC;
    up_rx_rate_8 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_sys_clk_sel_8 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_8 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_enb_8 : in STD_LOGIC;
    up_rx_addr_8 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_rx_wr_8 : in STD_LOGIC;
    up_rx_wdata_8 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_8 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_ready_8 : out STD_LOGIC;
    up_tx_pll_locked_8 : out STD_LOGIC;
    up_tx_rst_8 : in STD_LOGIC;
    up_tx_user_ready_8 : in STD_LOGIC;
    up_tx_rst_done_8 : out STD_LOGIC;
    up_tx_lpm_dfe_n_8 : in STD_LOGIC;
    up_tx_rate_8 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_sys_clk_sel_8 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_out_clk_sel_8 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_8 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_postcursor_8 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_8 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_enb_8 : in STD_LOGIC;
    up_tx_addr_8 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_tx_wr_8 : in STD_LOGIC;
    up_tx_wdata_8 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_8 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_ready_8 : out STD_LOGIC;
    cpll_ref_clk_9 : in STD_LOGIC;
    up_cpll_rst_9 : in STD_LOGIC;
    rx_9_p : in STD_LOGIC;
    rx_9_n : in STD_LOGIC;
    rx_out_clk_9 : out STD_LOGIC;
    rx_clk_9 : in STD_LOGIC;
    rx_charisk_9 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_9 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_9 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_data_9 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_calign_9 : in STD_LOGIC;
    tx_9_p : out STD_LOGIC;
    tx_9_n : out STD_LOGIC;
    tx_out_clk_9 : out STD_LOGIC;
    tx_clk_9 : in STD_LOGIC;
    tx_charisk_9 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tx_data_9 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    up_es_enb_9 : in STD_LOGIC;
    up_es_addr_9 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_es_wr_9 : in STD_LOGIC;
    up_es_wdata_9 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_rdata_9 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_ready_9 : out STD_LOGIC;
    up_es_reset_9 : in STD_LOGIC;
    up_rx_pll_locked_9 : out STD_LOGIC;
    up_rx_rst_9 : in STD_LOGIC;
    up_rx_user_ready_9 : in STD_LOGIC;
    up_rx_rst_done_9 : out STD_LOGIC;
    up_rx_lpm_dfe_n_9 : in STD_LOGIC;
    up_rx_rate_9 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_sys_clk_sel_9 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_9 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_enb_9 : in STD_LOGIC;
    up_rx_addr_9 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_rx_wr_9 : in STD_LOGIC;
    up_rx_wdata_9 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_9 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_ready_9 : out STD_LOGIC;
    up_tx_pll_locked_9 : out STD_LOGIC;
    up_tx_rst_9 : in STD_LOGIC;
    up_tx_user_ready_9 : in STD_LOGIC;
    up_tx_rst_done_9 : out STD_LOGIC;
    up_tx_lpm_dfe_n_9 : in STD_LOGIC;
    up_tx_rate_9 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_sys_clk_sel_9 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_out_clk_sel_9 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_9 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_postcursor_9 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_9 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_enb_9 : in STD_LOGIC;
    up_tx_addr_9 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_tx_wr_9 : in STD_LOGIC;
    up_tx_wdata_9 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_9 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_ready_9 : out STD_LOGIC;
    cpll_ref_clk_10 : in STD_LOGIC;
    up_cpll_rst_10 : in STD_LOGIC;
    rx_10_p : in STD_LOGIC;
    rx_10_n : in STD_LOGIC;
    rx_out_clk_10 : out STD_LOGIC;
    rx_clk_10 : in STD_LOGIC;
    rx_charisk_10 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_10 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_10 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_data_10 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_calign_10 : in STD_LOGIC;
    tx_10_p : out STD_LOGIC;
    tx_10_n : out STD_LOGIC;
    tx_out_clk_10 : out STD_LOGIC;
    tx_clk_10 : in STD_LOGIC;
    tx_charisk_10 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tx_data_10 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    up_es_enb_10 : in STD_LOGIC;
    up_es_addr_10 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_es_wr_10 : in STD_LOGIC;
    up_es_wdata_10 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_rdata_10 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_ready_10 : out STD_LOGIC;
    up_es_reset_10 : in STD_LOGIC;
    up_rx_pll_locked_10 : out STD_LOGIC;
    up_rx_rst_10 : in STD_LOGIC;
    up_rx_user_ready_10 : in STD_LOGIC;
    up_rx_rst_done_10 : out STD_LOGIC;
    up_rx_lpm_dfe_n_10 : in STD_LOGIC;
    up_rx_rate_10 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_sys_clk_sel_10 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_10 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_enb_10 : in STD_LOGIC;
    up_rx_addr_10 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_rx_wr_10 : in STD_LOGIC;
    up_rx_wdata_10 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_10 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_ready_10 : out STD_LOGIC;
    up_tx_pll_locked_10 : out STD_LOGIC;
    up_tx_rst_10 : in STD_LOGIC;
    up_tx_user_ready_10 : in STD_LOGIC;
    up_tx_rst_done_10 : out STD_LOGIC;
    up_tx_lpm_dfe_n_10 : in STD_LOGIC;
    up_tx_rate_10 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_sys_clk_sel_10 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_out_clk_sel_10 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_10 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_postcursor_10 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_10 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_enb_10 : in STD_LOGIC;
    up_tx_addr_10 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_tx_wr_10 : in STD_LOGIC;
    up_tx_wdata_10 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_10 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_ready_10 : out STD_LOGIC;
    cpll_ref_clk_11 : in STD_LOGIC;
    up_cpll_rst_11 : in STD_LOGIC;
    rx_11_p : in STD_LOGIC;
    rx_11_n : in STD_LOGIC;
    rx_out_clk_11 : out STD_LOGIC;
    rx_clk_11 : in STD_LOGIC;
    rx_charisk_11 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_11 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_11 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_data_11 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_calign_11 : in STD_LOGIC;
    tx_11_p : out STD_LOGIC;
    tx_11_n : out STD_LOGIC;
    tx_out_clk_11 : out STD_LOGIC;
    tx_clk_11 : in STD_LOGIC;
    tx_charisk_11 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tx_data_11 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    up_es_enb_11 : in STD_LOGIC;
    up_es_addr_11 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_es_wr_11 : in STD_LOGIC;
    up_es_wdata_11 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_rdata_11 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_ready_11 : out STD_LOGIC;
    up_es_reset_11 : in STD_LOGIC;
    up_rx_pll_locked_11 : out STD_LOGIC;
    up_rx_rst_11 : in STD_LOGIC;
    up_rx_user_ready_11 : in STD_LOGIC;
    up_rx_rst_done_11 : out STD_LOGIC;
    up_rx_lpm_dfe_n_11 : in STD_LOGIC;
    up_rx_rate_11 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_sys_clk_sel_11 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_11 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_enb_11 : in STD_LOGIC;
    up_rx_addr_11 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_rx_wr_11 : in STD_LOGIC;
    up_rx_wdata_11 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_11 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_ready_11 : out STD_LOGIC;
    up_tx_pll_locked_11 : out STD_LOGIC;
    up_tx_rst_11 : in STD_LOGIC;
    up_tx_user_ready_11 : in STD_LOGIC;
    up_tx_rst_done_11 : out STD_LOGIC;
    up_tx_lpm_dfe_n_11 : in STD_LOGIC;
    up_tx_rate_11 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_sys_clk_sel_11 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_out_clk_sel_11 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_11 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_postcursor_11 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_11 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_enb_11 : in STD_LOGIC;
    up_tx_addr_11 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_tx_wr_11 : in STD_LOGIC;
    up_tx_wdata_11 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_11 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_ready_11 : out STD_LOGIC;
    qpll_ref_clk_12 : in STD_LOGIC;
    up_qpll_rst_12 : in STD_LOGIC;
    cpll_ref_clk_12 : in STD_LOGIC;
    up_cpll_rst_12 : in STD_LOGIC;
    rx_12_p : in STD_LOGIC;
    rx_12_n : in STD_LOGIC;
    rx_out_clk_12 : out STD_LOGIC;
    rx_clk_12 : in STD_LOGIC;
    rx_charisk_12 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_12 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_12 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_data_12 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_calign_12 : in STD_LOGIC;
    tx_12_p : out STD_LOGIC;
    tx_12_n : out STD_LOGIC;
    tx_out_clk_12 : out STD_LOGIC;
    tx_clk_12 : in STD_LOGIC;
    tx_charisk_12 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tx_data_12 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    up_cm_enb_12 : in STD_LOGIC;
    up_cm_addr_12 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_cm_wr_12 : in STD_LOGIC;
    up_cm_wdata_12 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_cm_rdata_12 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_cm_ready_12 : out STD_LOGIC;
    up_es_enb_12 : in STD_LOGIC;
    up_es_addr_12 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_es_wr_12 : in STD_LOGIC;
    up_es_wdata_12 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_rdata_12 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_ready_12 : out STD_LOGIC;
    up_es_reset_12 : in STD_LOGIC;
    up_rx_pll_locked_12 : out STD_LOGIC;
    up_rx_rst_12 : in STD_LOGIC;
    up_rx_user_ready_12 : in STD_LOGIC;
    up_rx_rst_done_12 : out STD_LOGIC;
    up_rx_lpm_dfe_n_12 : in STD_LOGIC;
    up_rx_rate_12 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_sys_clk_sel_12 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_12 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_enb_12 : in STD_LOGIC;
    up_rx_addr_12 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_rx_wr_12 : in STD_LOGIC;
    up_rx_wdata_12 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_12 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_ready_12 : out STD_LOGIC;
    up_tx_pll_locked_12 : out STD_LOGIC;
    up_tx_rst_12 : in STD_LOGIC;
    up_tx_user_ready_12 : in STD_LOGIC;
    up_tx_rst_done_12 : out STD_LOGIC;
    up_tx_lpm_dfe_n_12 : in STD_LOGIC;
    up_tx_rate_12 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_sys_clk_sel_12 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_out_clk_sel_12 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_12 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_postcursor_12 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_12 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_enb_12 : in STD_LOGIC;
    up_tx_addr_12 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_tx_wr_12 : in STD_LOGIC;
    up_tx_wdata_12 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_12 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_ready_12 : out STD_LOGIC;
    cpll_ref_clk_13 : in STD_LOGIC;
    up_cpll_rst_13 : in STD_LOGIC;
    rx_13_p : in STD_LOGIC;
    rx_13_n : in STD_LOGIC;
    rx_out_clk_13 : out STD_LOGIC;
    rx_clk_13 : in STD_LOGIC;
    rx_charisk_13 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_13 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_13 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_data_13 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_calign_13 : in STD_LOGIC;
    tx_13_p : out STD_LOGIC;
    tx_13_n : out STD_LOGIC;
    tx_out_clk_13 : out STD_LOGIC;
    tx_clk_13 : in STD_LOGIC;
    tx_charisk_13 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tx_data_13 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    up_es_enb_13 : in STD_LOGIC;
    up_es_addr_13 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_es_wr_13 : in STD_LOGIC;
    up_es_wdata_13 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_rdata_13 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_ready_13 : out STD_LOGIC;
    up_es_reset_13 : in STD_LOGIC;
    up_rx_pll_locked_13 : out STD_LOGIC;
    up_rx_rst_13 : in STD_LOGIC;
    up_rx_user_ready_13 : in STD_LOGIC;
    up_rx_rst_done_13 : out STD_LOGIC;
    up_rx_lpm_dfe_n_13 : in STD_LOGIC;
    up_rx_rate_13 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_sys_clk_sel_13 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_13 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_enb_13 : in STD_LOGIC;
    up_rx_addr_13 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_rx_wr_13 : in STD_LOGIC;
    up_rx_wdata_13 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_13 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_ready_13 : out STD_LOGIC;
    up_tx_pll_locked_13 : out STD_LOGIC;
    up_tx_rst_13 : in STD_LOGIC;
    up_tx_user_ready_13 : in STD_LOGIC;
    up_tx_rst_done_13 : out STD_LOGIC;
    up_tx_lpm_dfe_n_13 : in STD_LOGIC;
    up_tx_rate_13 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_sys_clk_sel_13 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_out_clk_sel_13 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_13 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_postcursor_13 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_13 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_enb_13 : in STD_LOGIC;
    up_tx_addr_13 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_tx_wr_13 : in STD_LOGIC;
    up_tx_wdata_13 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_13 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_ready_13 : out STD_LOGIC;
    cpll_ref_clk_14 : in STD_LOGIC;
    up_cpll_rst_14 : in STD_LOGIC;
    rx_14_p : in STD_LOGIC;
    rx_14_n : in STD_LOGIC;
    rx_out_clk_14 : out STD_LOGIC;
    rx_clk_14 : in STD_LOGIC;
    rx_charisk_14 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_14 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_14 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_data_14 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_calign_14 : in STD_LOGIC;
    tx_14_p : out STD_LOGIC;
    tx_14_n : out STD_LOGIC;
    tx_out_clk_14 : out STD_LOGIC;
    tx_clk_14 : in STD_LOGIC;
    tx_charisk_14 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tx_data_14 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    up_es_enb_14 : in STD_LOGIC;
    up_es_addr_14 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_es_wr_14 : in STD_LOGIC;
    up_es_wdata_14 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_rdata_14 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_ready_14 : out STD_LOGIC;
    up_es_reset_14 : in STD_LOGIC;
    up_rx_pll_locked_14 : out STD_LOGIC;
    up_rx_rst_14 : in STD_LOGIC;
    up_rx_user_ready_14 : in STD_LOGIC;
    up_rx_rst_done_14 : out STD_LOGIC;
    up_rx_lpm_dfe_n_14 : in STD_LOGIC;
    up_rx_rate_14 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_sys_clk_sel_14 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_14 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_enb_14 : in STD_LOGIC;
    up_rx_addr_14 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_rx_wr_14 : in STD_LOGIC;
    up_rx_wdata_14 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_14 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_ready_14 : out STD_LOGIC;
    up_tx_pll_locked_14 : out STD_LOGIC;
    up_tx_rst_14 : in STD_LOGIC;
    up_tx_user_ready_14 : in STD_LOGIC;
    up_tx_rst_done_14 : out STD_LOGIC;
    up_tx_lpm_dfe_n_14 : in STD_LOGIC;
    up_tx_rate_14 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_sys_clk_sel_14 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_out_clk_sel_14 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_14 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_postcursor_14 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_14 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_enb_14 : in STD_LOGIC;
    up_tx_addr_14 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_tx_wr_14 : in STD_LOGIC;
    up_tx_wdata_14 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_14 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_ready_14 : out STD_LOGIC;
    cpll_ref_clk_15 : in STD_LOGIC;
    up_cpll_rst_15 : in STD_LOGIC;
    rx_15_p : in STD_LOGIC;
    rx_15_n : in STD_LOGIC;
    rx_out_clk_15 : out STD_LOGIC;
    rx_clk_15 : in STD_LOGIC;
    rx_charisk_15 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_15 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_15 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_data_15 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_calign_15 : in STD_LOGIC;
    tx_15_p : out STD_LOGIC;
    tx_15_n : out STD_LOGIC;
    tx_out_clk_15 : out STD_LOGIC;
    tx_clk_15 : in STD_LOGIC;
    tx_charisk_15 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tx_data_15 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    up_es_enb_15 : in STD_LOGIC;
    up_es_addr_15 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_es_wr_15 : in STD_LOGIC;
    up_es_wdata_15 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_rdata_15 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_ready_15 : out STD_LOGIC;
    up_es_reset_15 : in STD_LOGIC;
    up_rx_pll_locked_15 : out STD_LOGIC;
    up_rx_rst_15 : in STD_LOGIC;
    up_rx_user_ready_15 : in STD_LOGIC;
    up_rx_rst_done_15 : out STD_LOGIC;
    up_rx_lpm_dfe_n_15 : in STD_LOGIC;
    up_rx_rate_15 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_sys_clk_sel_15 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_15 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_enb_15 : in STD_LOGIC;
    up_rx_addr_15 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_rx_wr_15 : in STD_LOGIC;
    up_rx_wdata_15 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_15 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_ready_15 : out STD_LOGIC;
    up_tx_pll_locked_15 : out STD_LOGIC;
    up_tx_rst_15 : in STD_LOGIC;
    up_tx_user_ready_15 : in STD_LOGIC;
    up_tx_rst_done_15 : out STD_LOGIC;
    up_tx_lpm_dfe_n_15 : in STD_LOGIC;
    up_tx_rate_15 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_sys_clk_sel_15 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_out_clk_sel_15 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_15 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_postcursor_15 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_15 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_enb_15 : in STD_LOGIC;
    up_tx_addr_15 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_tx_wr_15 : in STD_LOGIC;
    up_tx_wdata_15 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_15 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_ready_15 : out STD_LOGIC
  );
  attribute A_TXDIFFCTRL : string;
  attribute A_TXDIFFCTRL of util_adxcvr_0_util_adxcvr : entity is "16'b0000000000010110";
  attribute CH_HSPMUX : string;
  attribute CH_HSPMUX of util_adxcvr_0_util_adxcvr : entity is "16'b0000000000000000";
  attribute CPLL_CFG0 : string;
  attribute CPLL_CFG0 of util_adxcvr_0_util_adxcvr : entity is "16'b0000000111111010";
  attribute CPLL_CFG1 : string;
  attribute CPLL_CFG1 of util_adxcvr_0_util_adxcvr : entity is "16'b0000000000100011";
  attribute CPLL_CFG2 : string;
  attribute CPLL_CFG2 of util_adxcvr_0_util_adxcvr : entity is "16'b0000000000000010";
  attribute CPLL_CFG3 : string;
  attribute CPLL_CFG3 of util_adxcvr_0_util_adxcvr : entity is "16'b0000000000000000";
  attribute CPLL_FBDIV : integer;
  attribute CPLL_FBDIV of util_adxcvr_0_util_adxcvr : entity is 2;
  attribute CPLL_FBDIV_4_5 : integer;
  attribute CPLL_FBDIV_4_5 of util_adxcvr_0_util_adxcvr : entity is 5;
  attribute NUM_OF_LANES : integer;
  attribute NUM_OF_LANES of util_adxcvr_0_util_adxcvr : entity is 4;
  attribute POR_CFG : string;
  attribute POR_CFG of util_adxcvr_0_util_adxcvr : entity is "16'b0000000000000110";
  attribute PPF0_CFG : string;
  attribute PPF0_CFG of util_adxcvr_0_util_adxcvr : entity is "16'b0000011000000000";
  attribute PREIQ_FREQ_BST : integer;
  attribute PREIQ_FREQ_BST of util_adxcvr_0_util_adxcvr : entity is 0;
  attribute QPLL_CFG : string;
  attribute QPLL_CFG of util_adxcvr_0_util_adxcvr : entity is "27'b000011010000000000111000001";
  attribute QPLL_CFG0 : string;
  attribute QPLL_CFG0 of util_adxcvr_0_util_adxcvr : entity is "16'b0011001100011100";
  attribute QPLL_CFG1 : string;
  attribute QPLL_CFG1 of util_adxcvr_0_util_adxcvr : entity is "16'b1101000000111000";
  attribute QPLL_CFG1_G3 : string;
  attribute QPLL_CFG1_G3 of util_adxcvr_0_util_adxcvr : entity is "16'b1101000000111000";
  attribute QPLL_CFG2 : string;
  attribute QPLL_CFG2 of util_adxcvr_0_util_adxcvr : entity is "16'b0000111111000000";
  attribute QPLL_CFG2_G3 : string;
  attribute QPLL_CFG2_G3 of util_adxcvr_0_util_adxcvr : entity is "16'b0000111111000000";
  attribute QPLL_CFG3 : string;
  attribute QPLL_CFG3 of util_adxcvr_0_util_adxcvr : entity is "16'b0000000100100000";
  attribute QPLL_CFG4 : string;
  attribute QPLL_CFG4 of util_adxcvr_0_util_adxcvr : entity is "16'b0000000000000011";
  attribute QPLL_CP : string;
  attribute QPLL_CP of util_adxcvr_0_util_adxcvr : entity is "16'b0000000001111111";
  attribute QPLL_CP_G3 : string;
  attribute QPLL_CP_G3 of util_adxcvr_0_util_adxcvr : entity is "16'b0000000000011111";
  attribute QPLL_FBDIV : string;
  attribute QPLL_FBDIV of util_adxcvr_0_util_adxcvr : entity is "10'b0000110000";
  attribute QPLL_FBDIV_RATIO : integer;
  attribute QPLL_FBDIV_RATIO of util_adxcvr_0_util_adxcvr : entity is 1;
  attribute QPLL_LPF : string;
  attribute QPLL_LPF of util_adxcvr_0_util_adxcvr : entity is "16'b0000000100110111";
  attribute QPLL_REFCLK_DIV : integer;
  attribute QPLL_REFCLK_DIV of util_adxcvr_0_util_adxcvr : entity is 1;
  attribute RTX_BUF_CML_CTRL : string;
  attribute RTX_BUF_CML_CTRL of util_adxcvr_0_util_adxcvr : entity is "3'b000";
  attribute RXCDR_CFG0 : string;
  attribute RXCDR_CFG0 of util_adxcvr_0_util_adxcvr : entity is "16'b0000000000000010";
  attribute RXCDR_CFG2 : string;
  attribute RXCDR_CFG2 of util_adxcvr_0_util_adxcvr : entity is "16'b0000001001101001";
  attribute RXCDR_CFG2_GEN2 : string;
  attribute RXCDR_CFG2_GEN2 of util_adxcvr_0_util_adxcvr : entity is "10'b1001100101";
  attribute RXCDR_CFG2_GEN4 : string;
  attribute RXCDR_CFG2_GEN4 of util_adxcvr_0_util_adxcvr : entity is "16'b0000000010110100";
  attribute RXCDR_CFG3 : string;
  attribute RXCDR_CFG3 of util_adxcvr_0_util_adxcvr : entity is "16'b0000000000010010";
  attribute RXCDR_CFG3_GEN2 : string;
  attribute RXCDR_CFG3_GEN2 of util_adxcvr_0_util_adxcvr : entity is "6'b011010";
  attribute RXCDR_CFG3_GEN3 : string;
  attribute RXCDR_CFG3_GEN3 of util_adxcvr_0_util_adxcvr : entity is "16'b0000000000010010";
  attribute RXCDR_CFG3_GEN4 : string;
  attribute RXCDR_CFG3_GEN4 of util_adxcvr_0_util_adxcvr : entity is "16'b0000000000100100";
  attribute RXPI_CFG0 : string;
  attribute RXPI_CFG0 of util_adxcvr_0_util_adxcvr : entity is "16'b0000000000000000";
  attribute RXPI_CFG1 : string;
  attribute RXPI_CFG1 of util_adxcvr_0_util_adxcvr : entity is "16'b0000000000000000";
  attribute RX_CDR_CFG : string;
  attribute RX_CDR_CFG of util_adxcvr_0_util_adxcvr : entity is "73'b0000010110000000000000000001000111111111100010000010000000000000000100000";
  attribute RX_CLK25_DIV : integer;
  attribute RX_CLK25_DIV of util_adxcvr_0_util_adxcvr : entity is 20;
  attribute RX_DFE_LPM_CFG : string;
  attribute RX_DFE_LPM_CFG of util_adxcvr_0_util_adxcvr : entity is "16'b0000000100000100";
  attribute RX_LANE_INVERT : integer;
  attribute RX_LANE_INVERT of util_adxcvr_0_util_adxcvr : entity is 0;
  attribute RX_NUM_OF_LANES : integer;
  attribute RX_NUM_OF_LANES of util_adxcvr_0_util_adxcvr : entity is 4;
  attribute RX_OUT_DIV : integer;
  attribute RX_OUT_DIV of util_adxcvr_0_util_adxcvr : entity is 1;
  attribute RX_PMA_CFG : integer;
  attribute RX_PMA_CFG of util_adxcvr_0_util_adxcvr : entity is 1994880;
  attribute RX_WIDEMODE_CDR : string;
  attribute RX_WIDEMODE_CDR of util_adxcvr_0_util_adxcvr : entity is "2'b00";
  attribute RX_XMODE_SEL : string;
  attribute RX_XMODE_SEL of util_adxcvr_0_util_adxcvr : entity is "1'b1";
  attribute TXDRV_FREQBAND : integer;
  attribute TXDRV_FREQBAND of util_adxcvr_0_util_adxcvr : entity is 0;
  attribute TXFE_CFG1 : string;
  attribute TXFE_CFG1 of util_adxcvr_0_util_adxcvr : entity is "16'b0110110000000000";
  attribute TXFE_CFG2 : string;
  attribute TXFE_CFG2 of util_adxcvr_0_util_adxcvr : entity is "16'b0110110000000000";
  attribute TXFE_CFG3 : string;
  attribute TXFE_CFG3 of util_adxcvr_0_util_adxcvr : entity is "16'b0110110000000000";
  attribute TXPI_CFG : string;
  attribute TXPI_CFG of util_adxcvr_0_util_adxcvr : entity is "16'b0000000001010100";
  attribute TXPI_CFG0 : string;
  attribute TXPI_CFG0 of util_adxcvr_0_util_adxcvr : entity is "16'b0000001100000000";
  attribute TXPI_CFG1 : string;
  attribute TXPI_CFG1 of util_adxcvr_0_util_adxcvr : entity is "16'b0001000000000000";
  attribute TX_CLK25_DIV : integer;
  attribute TX_CLK25_DIV of util_adxcvr_0_util_adxcvr : entity is 20;
  attribute TX_LANE_INVERT : integer;
  attribute TX_LANE_INVERT of util_adxcvr_0_util_adxcvr : entity is 0;
  attribute TX_NUM_OF_LANES : integer;
  attribute TX_NUM_OF_LANES of util_adxcvr_0_util_adxcvr : entity is 4;
  attribute TX_OUT_DIV : integer;
  attribute TX_OUT_DIV of util_adxcvr_0_util_adxcvr : entity is 1;
  attribute TX_PI_BIASSET : string;
  attribute TX_PI_BIASSET of util_adxcvr_0_util_adxcvr : entity is "16'b0000000000000001";
  attribute XCVR_TYPE : integer;
  attribute XCVR_TYPE of util_adxcvr_0_util_adxcvr : entity is 2;
end util_adxcvr_0_util_adxcvr;

architecture STRUCTURE of util_adxcvr_0_util_adxcvr is
  signal \<const0>\ : STD_LOGIC;
  signal i_xch_3_n_49 : STD_LOGIC;
  signal qpll2ch_clk_0 : STD_LOGIC;
  signal qpll2ch_locked_0 : STD_LOGIC;
  signal qpll2ch_ref_clk_0 : STD_LOGIC;
begin
  rx_charisk_10(3) <= \<const0>\;
  rx_charisk_10(2) <= \<const0>\;
  rx_charisk_10(1) <= \<const0>\;
  rx_charisk_10(0) <= \<const0>\;
  rx_charisk_11(3) <= \<const0>\;
  rx_charisk_11(2) <= \<const0>\;
  rx_charisk_11(1) <= \<const0>\;
  rx_charisk_11(0) <= \<const0>\;
  rx_charisk_12(3) <= \<const0>\;
  rx_charisk_12(2) <= \<const0>\;
  rx_charisk_12(1) <= \<const0>\;
  rx_charisk_12(0) <= \<const0>\;
  rx_charisk_13(3) <= \<const0>\;
  rx_charisk_13(2) <= \<const0>\;
  rx_charisk_13(1) <= \<const0>\;
  rx_charisk_13(0) <= \<const0>\;
  rx_charisk_14(3) <= \<const0>\;
  rx_charisk_14(2) <= \<const0>\;
  rx_charisk_14(1) <= \<const0>\;
  rx_charisk_14(0) <= \<const0>\;
  rx_charisk_15(3) <= \<const0>\;
  rx_charisk_15(2) <= \<const0>\;
  rx_charisk_15(1) <= \<const0>\;
  rx_charisk_15(0) <= \<const0>\;
  rx_charisk_4(3) <= \<const0>\;
  rx_charisk_4(2) <= \<const0>\;
  rx_charisk_4(1) <= \<const0>\;
  rx_charisk_4(0) <= \<const0>\;
  rx_charisk_5(3) <= \<const0>\;
  rx_charisk_5(2) <= \<const0>\;
  rx_charisk_5(1) <= \<const0>\;
  rx_charisk_5(0) <= \<const0>\;
  rx_charisk_6(3) <= \<const0>\;
  rx_charisk_6(2) <= \<const0>\;
  rx_charisk_6(1) <= \<const0>\;
  rx_charisk_6(0) <= \<const0>\;
  rx_charisk_7(3) <= \<const0>\;
  rx_charisk_7(2) <= \<const0>\;
  rx_charisk_7(1) <= \<const0>\;
  rx_charisk_7(0) <= \<const0>\;
  rx_charisk_8(3) <= \<const0>\;
  rx_charisk_8(2) <= \<const0>\;
  rx_charisk_8(1) <= \<const0>\;
  rx_charisk_8(0) <= \<const0>\;
  rx_charisk_9(3) <= \<const0>\;
  rx_charisk_9(2) <= \<const0>\;
  rx_charisk_9(1) <= \<const0>\;
  rx_charisk_9(0) <= \<const0>\;
  rx_data_10(31) <= \<const0>\;
  rx_data_10(30) <= \<const0>\;
  rx_data_10(29) <= \<const0>\;
  rx_data_10(28) <= \<const0>\;
  rx_data_10(27) <= \<const0>\;
  rx_data_10(26) <= \<const0>\;
  rx_data_10(25) <= \<const0>\;
  rx_data_10(24) <= \<const0>\;
  rx_data_10(23) <= \<const0>\;
  rx_data_10(22) <= \<const0>\;
  rx_data_10(21) <= \<const0>\;
  rx_data_10(20) <= \<const0>\;
  rx_data_10(19) <= \<const0>\;
  rx_data_10(18) <= \<const0>\;
  rx_data_10(17) <= \<const0>\;
  rx_data_10(16) <= \<const0>\;
  rx_data_10(15) <= \<const0>\;
  rx_data_10(14) <= \<const0>\;
  rx_data_10(13) <= \<const0>\;
  rx_data_10(12) <= \<const0>\;
  rx_data_10(11) <= \<const0>\;
  rx_data_10(10) <= \<const0>\;
  rx_data_10(9) <= \<const0>\;
  rx_data_10(8) <= \<const0>\;
  rx_data_10(7) <= \<const0>\;
  rx_data_10(6) <= \<const0>\;
  rx_data_10(5) <= \<const0>\;
  rx_data_10(4) <= \<const0>\;
  rx_data_10(3) <= \<const0>\;
  rx_data_10(2) <= \<const0>\;
  rx_data_10(1) <= \<const0>\;
  rx_data_10(0) <= \<const0>\;
  rx_data_11(31) <= \<const0>\;
  rx_data_11(30) <= \<const0>\;
  rx_data_11(29) <= \<const0>\;
  rx_data_11(28) <= \<const0>\;
  rx_data_11(27) <= \<const0>\;
  rx_data_11(26) <= \<const0>\;
  rx_data_11(25) <= \<const0>\;
  rx_data_11(24) <= \<const0>\;
  rx_data_11(23) <= \<const0>\;
  rx_data_11(22) <= \<const0>\;
  rx_data_11(21) <= \<const0>\;
  rx_data_11(20) <= \<const0>\;
  rx_data_11(19) <= \<const0>\;
  rx_data_11(18) <= \<const0>\;
  rx_data_11(17) <= \<const0>\;
  rx_data_11(16) <= \<const0>\;
  rx_data_11(15) <= \<const0>\;
  rx_data_11(14) <= \<const0>\;
  rx_data_11(13) <= \<const0>\;
  rx_data_11(12) <= \<const0>\;
  rx_data_11(11) <= \<const0>\;
  rx_data_11(10) <= \<const0>\;
  rx_data_11(9) <= \<const0>\;
  rx_data_11(8) <= \<const0>\;
  rx_data_11(7) <= \<const0>\;
  rx_data_11(6) <= \<const0>\;
  rx_data_11(5) <= \<const0>\;
  rx_data_11(4) <= \<const0>\;
  rx_data_11(3) <= \<const0>\;
  rx_data_11(2) <= \<const0>\;
  rx_data_11(1) <= \<const0>\;
  rx_data_11(0) <= \<const0>\;
  rx_data_12(31) <= \<const0>\;
  rx_data_12(30) <= \<const0>\;
  rx_data_12(29) <= \<const0>\;
  rx_data_12(28) <= \<const0>\;
  rx_data_12(27) <= \<const0>\;
  rx_data_12(26) <= \<const0>\;
  rx_data_12(25) <= \<const0>\;
  rx_data_12(24) <= \<const0>\;
  rx_data_12(23) <= \<const0>\;
  rx_data_12(22) <= \<const0>\;
  rx_data_12(21) <= \<const0>\;
  rx_data_12(20) <= \<const0>\;
  rx_data_12(19) <= \<const0>\;
  rx_data_12(18) <= \<const0>\;
  rx_data_12(17) <= \<const0>\;
  rx_data_12(16) <= \<const0>\;
  rx_data_12(15) <= \<const0>\;
  rx_data_12(14) <= \<const0>\;
  rx_data_12(13) <= \<const0>\;
  rx_data_12(12) <= \<const0>\;
  rx_data_12(11) <= \<const0>\;
  rx_data_12(10) <= \<const0>\;
  rx_data_12(9) <= \<const0>\;
  rx_data_12(8) <= \<const0>\;
  rx_data_12(7) <= \<const0>\;
  rx_data_12(6) <= \<const0>\;
  rx_data_12(5) <= \<const0>\;
  rx_data_12(4) <= \<const0>\;
  rx_data_12(3) <= \<const0>\;
  rx_data_12(2) <= \<const0>\;
  rx_data_12(1) <= \<const0>\;
  rx_data_12(0) <= \<const0>\;
  rx_data_13(31) <= \<const0>\;
  rx_data_13(30) <= \<const0>\;
  rx_data_13(29) <= \<const0>\;
  rx_data_13(28) <= \<const0>\;
  rx_data_13(27) <= \<const0>\;
  rx_data_13(26) <= \<const0>\;
  rx_data_13(25) <= \<const0>\;
  rx_data_13(24) <= \<const0>\;
  rx_data_13(23) <= \<const0>\;
  rx_data_13(22) <= \<const0>\;
  rx_data_13(21) <= \<const0>\;
  rx_data_13(20) <= \<const0>\;
  rx_data_13(19) <= \<const0>\;
  rx_data_13(18) <= \<const0>\;
  rx_data_13(17) <= \<const0>\;
  rx_data_13(16) <= \<const0>\;
  rx_data_13(15) <= \<const0>\;
  rx_data_13(14) <= \<const0>\;
  rx_data_13(13) <= \<const0>\;
  rx_data_13(12) <= \<const0>\;
  rx_data_13(11) <= \<const0>\;
  rx_data_13(10) <= \<const0>\;
  rx_data_13(9) <= \<const0>\;
  rx_data_13(8) <= \<const0>\;
  rx_data_13(7) <= \<const0>\;
  rx_data_13(6) <= \<const0>\;
  rx_data_13(5) <= \<const0>\;
  rx_data_13(4) <= \<const0>\;
  rx_data_13(3) <= \<const0>\;
  rx_data_13(2) <= \<const0>\;
  rx_data_13(1) <= \<const0>\;
  rx_data_13(0) <= \<const0>\;
  rx_data_14(31) <= \<const0>\;
  rx_data_14(30) <= \<const0>\;
  rx_data_14(29) <= \<const0>\;
  rx_data_14(28) <= \<const0>\;
  rx_data_14(27) <= \<const0>\;
  rx_data_14(26) <= \<const0>\;
  rx_data_14(25) <= \<const0>\;
  rx_data_14(24) <= \<const0>\;
  rx_data_14(23) <= \<const0>\;
  rx_data_14(22) <= \<const0>\;
  rx_data_14(21) <= \<const0>\;
  rx_data_14(20) <= \<const0>\;
  rx_data_14(19) <= \<const0>\;
  rx_data_14(18) <= \<const0>\;
  rx_data_14(17) <= \<const0>\;
  rx_data_14(16) <= \<const0>\;
  rx_data_14(15) <= \<const0>\;
  rx_data_14(14) <= \<const0>\;
  rx_data_14(13) <= \<const0>\;
  rx_data_14(12) <= \<const0>\;
  rx_data_14(11) <= \<const0>\;
  rx_data_14(10) <= \<const0>\;
  rx_data_14(9) <= \<const0>\;
  rx_data_14(8) <= \<const0>\;
  rx_data_14(7) <= \<const0>\;
  rx_data_14(6) <= \<const0>\;
  rx_data_14(5) <= \<const0>\;
  rx_data_14(4) <= \<const0>\;
  rx_data_14(3) <= \<const0>\;
  rx_data_14(2) <= \<const0>\;
  rx_data_14(1) <= \<const0>\;
  rx_data_14(0) <= \<const0>\;
  rx_data_15(31) <= \<const0>\;
  rx_data_15(30) <= \<const0>\;
  rx_data_15(29) <= \<const0>\;
  rx_data_15(28) <= \<const0>\;
  rx_data_15(27) <= \<const0>\;
  rx_data_15(26) <= \<const0>\;
  rx_data_15(25) <= \<const0>\;
  rx_data_15(24) <= \<const0>\;
  rx_data_15(23) <= \<const0>\;
  rx_data_15(22) <= \<const0>\;
  rx_data_15(21) <= \<const0>\;
  rx_data_15(20) <= \<const0>\;
  rx_data_15(19) <= \<const0>\;
  rx_data_15(18) <= \<const0>\;
  rx_data_15(17) <= \<const0>\;
  rx_data_15(16) <= \<const0>\;
  rx_data_15(15) <= \<const0>\;
  rx_data_15(14) <= \<const0>\;
  rx_data_15(13) <= \<const0>\;
  rx_data_15(12) <= \<const0>\;
  rx_data_15(11) <= \<const0>\;
  rx_data_15(10) <= \<const0>\;
  rx_data_15(9) <= \<const0>\;
  rx_data_15(8) <= \<const0>\;
  rx_data_15(7) <= \<const0>\;
  rx_data_15(6) <= \<const0>\;
  rx_data_15(5) <= \<const0>\;
  rx_data_15(4) <= \<const0>\;
  rx_data_15(3) <= \<const0>\;
  rx_data_15(2) <= \<const0>\;
  rx_data_15(1) <= \<const0>\;
  rx_data_15(0) <= \<const0>\;
  rx_data_4(31) <= \<const0>\;
  rx_data_4(30) <= \<const0>\;
  rx_data_4(29) <= \<const0>\;
  rx_data_4(28) <= \<const0>\;
  rx_data_4(27) <= \<const0>\;
  rx_data_4(26) <= \<const0>\;
  rx_data_4(25) <= \<const0>\;
  rx_data_4(24) <= \<const0>\;
  rx_data_4(23) <= \<const0>\;
  rx_data_4(22) <= \<const0>\;
  rx_data_4(21) <= \<const0>\;
  rx_data_4(20) <= \<const0>\;
  rx_data_4(19) <= \<const0>\;
  rx_data_4(18) <= \<const0>\;
  rx_data_4(17) <= \<const0>\;
  rx_data_4(16) <= \<const0>\;
  rx_data_4(15) <= \<const0>\;
  rx_data_4(14) <= \<const0>\;
  rx_data_4(13) <= \<const0>\;
  rx_data_4(12) <= \<const0>\;
  rx_data_4(11) <= \<const0>\;
  rx_data_4(10) <= \<const0>\;
  rx_data_4(9) <= \<const0>\;
  rx_data_4(8) <= \<const0>\;
  rx_data_4(7) <= \<const0>\;
  rx_data_4(6) <= \<const0>\;
  rx_data_4(5) <= \<const0>\;
  rx_data_4(4) <= \<const0>\;
  rx_data_4(3) <= \<const0>\;
  rx_data_4(2) <= \<const0>\;
  rx_data_4(1) <= \<const0>\;
  rx_data_4(0) <= \<const0>\;
  rx_data_5(31) <= \<const0>\;
  rx_data_5(30) <= \<const0>\;
  rx_data_5(29) <= \<const0>\;
  rx_data_5(28) <= \<const0>\;
  rx_data_5(27) <= \<const0>\;
  rx_data_5(26) <= \<const0>\;
  rx_data_5(25) <= \<const0>\;
  rx_data_5(24) <= \<const0>\;
  rx_data_5(23) <= \<const0>\;
  rx_data_5(22) <= \<const0>\;
  rx_data_5(21) <= \<const0>\;
  rx_data_5(20) <= \<const0>\;
  rx_data_5(19) <= \<const0>\;
  rx_data_5(18) <= \<const0>\;
  rx_data_5(17) <= \<const0>\;
  rx_data_5(16) <= \<const0>\;
  rx_data_5(15) <= \<const0>\;
  rx_data_5(14) <= \<const0>\;
  rx_data_5(13) <= \<const0>\;
  rx_data_5(12) <= \<const0>\;
  rx_data_5(11) <= \<const0>\;
  rx_data_5(10) <= \<const0>\;
  rx_data_5(9) <= \<const0>\;
  rx_data_5(8) <= \<const0>\;
  rx_data_5(7) <= \<const0>\;
  rx_data_5(6) <= \<const0>\;
  rx_data_5(5) <= \<const0>\;
  rx_data_5(4) <= \<const0>\;
  rx_data_5(3) <= \<const0>\;
  rx_data_5(2) <= \<const0>\;
  rx_data_5(1) <= \<const0>\;
  rx_data_5(0) <= \<const0>\;
  rx_data_6(31) <= \<const0>\;
  rx_data_6(30) <= \<const0>\;
  rx_data_6(29) <= \<const0>\;
  rx_data_6(28) <= \<const0>\;
  rx_data_6(27) <= \<const0>\;
  rx_data_6(26) <= \<const0>\;
  rx_data_6(25) <= \<const0>\;
  rx_data_6(24) <= \<const0>\;
  rx_data_6(23) <= \<const0>\;
  rx_data_6(22) <= \<const0>\;
  rx_data_6(21) <= \<const0>\;
  rx_data_6(20) <= \<const0>\;
  rx_data_6(19) <= \<const0>\;
  rx_data_6(18) <= \<const0>\;
  rx_data_6(17) <= \<const0>\;
  rx_data_6(16) <= \<const0>\;
  rx_data_6(15) <= \<const0>\;
  rx_data_6(14) <= \<const0>\;
  rx_data_6(13) <= \<const0>\;
  rx_data_6(12) <= \<const0>\;
  rx_data_6(11) <= \<const0>\;
  rx_data_6(10) <= \<const0>\;
  rx_data_6(9) <= \<const0>\;
  rx_data_6(8) <= \<const0>\;
  rx_data_6(7) <= \<const0>\;
  rx_data_6(6) <= \<const0>\;
  rx_data_6(5) <= \<const0>\;
  rx_data_6(4) <= \<const0>\;
  rx_data_6(3) <= \<const0>\;
  rx_data_6(2) <= \<const0>\;
  rx_data_6(1) <= \<const0>\;
  rx_data_6(0) <= \<const0>\;
  rx_data_7(31) <= \<const0>\;
  rx_data_7(30) <= \<const0>\;
  rx_data_7(29) <= \<const0>\;
  rx_data_7(28) <= \<const0>\;
  rx_data_7(27) <= \<const0>\;
  rx_data_7(26) <= \<const0>\;
  rx_data_7(25) <= \<const0>\;
  rx_data_7(24) <= \<const0>\;
  rx_data_7(23) <= \<const0>\;
  rx_data_7(22) <= \<const0>\;
  rx_data_7(21) <= \<const0>\;
  rx_data_7(20) <= \<const0>\;
  rx_data_7(19) <= \<const0>\;
  rx_data_7(18) <= \<const0>\;
  rx_data_7(17) <= \<const0>\;
  rx_data_7(16) <= \<const0>\;
  rx_data_7(15) <= \<const0>\;
  rx_data_7(14) <= \<const0>\;
  rx_data_7(13) <= \<const0>\;
  rx_data_7(12) <= \<const0>\;
  rx_data_7(11) <= \<const0>\;
  rx_data_7(10) <= \<const0>\;
  rx_data_7(9) <= \<const0>\;
  rx_data_7(8) <= \<const0>\;
  rx_data_7(7) <= \<const0>\;
  rx_data_7(6) <= \<const0>\;
  rx_data_7(5) <= \<const0>\;
  rx_data_7(4) <= \<const0>\;
  rx_data_7(3) <= \<const0>\;
  rx_data_7(2) <= \<const0>\;
  rx_data_7(1) <= \<const0>\;
  rx_data_7(0) <= \<const0>\;
  rx_data_8(31) <= \<const0>\;
  rx_data_8(30) <= \<const0>\;
  rx_data_8(29) <= \<const0>\;
  rx_data_8(28) <= \<const0>\;
  rx_data_8(27) <= \<const0>\;
  rx_data_8(26) <= \<const0>\;
  rx_data_8(25) <= \<const0>\;
  rx_data_8(24) <= \<const0>\;
  rx_data_8(23) <= \<const0>\;
  rx_data_8(22) <= \<const0>\;
  rx_data_8(21) <= \<const0>\;
  rx_data_8(20) <= \<const0>\;
  rx_data_8(19) <= \<const0>\;
  rx_data_8(18) <= \<const0>\;
  rx_data_8(17) <= \<const0>\;
  rx_data_8(16) <= \<const0>\;
  rx_data_8(15) <= \<const0>\;
  rx_data_8(14) <= \<const0>\;
  rx_data_8(13) <= \<const0>\;
  rx_data_8(12) <= \<const0>\;
  rx_data_8(11) <= \<const0>\;
  rx_data_8(10) <= \<const0>\;
  rx_data_8(9) <= \<const0>\;
  rx_data_8(8) <= \<const0>\;
  rx_data_8(7) <= \<const0>\;
  rx_data_8(6) <= \<const0>\;
  rx_data_8(5) <= \<const0>\;
  rx_data_8(4) <= \<const0>\;
  rx_data_8(3) <= \<const0>\;
  rx_data_8(2) <= \<const0>\;
  rx_data_8(1) <= \<const0>\;
  rx_data_8(0) <= \<const0>\;
  rx_data_9(31) <= \<const0>\;
  rx_data_9(30) <= \<const0>\;
  rx_data_9(29) <= \<const0>\;
  rx_data_9(28) <= \<const0>\;
  rx_data_9(27) <= \<const0>\;
  rx_data_9(26) <= \<const0>\;
  rx_data_9(25) <= \<const0>\;
  rx_data_9(24) <= \<const0>\;
  rx_data_9(23) <= \<const0>\;
  rx_data_9(22) <= \<const0>\;
  rx_data_9(21) <= \<const0>\;
  rx_data_9(20) <= \<const0>\;
  rx_data_9(19) <= \<const0>\;
  rx_data_9(18) <= \<const0>\;
  rx_data_9(17) <= \<const0>\;
  rx_data_9(16) <= \<const0>\;
  rx_data_9(15) <= \<const0>\;
  rx_data_9(14) <= \<const0>\;
  rx_data_9(13) <= \<const0>\;
  rx_data_9(12) <= \<const0>\;
  rx_data_9(11) <= \<const0>\;
  rx_data_9(10) <= \<const0>\;
  rx_data_9(9) <= \<const0>\;
  rx_data_9(8) <= \<const0>\;
  rx_data_9(7) <= \<const0>\;
  rx_data_9(6) <= \<const0>\;
  rx_data_9(5) <= \<const0>\;
  rx_data_9(4) <= \<const0>\;
  rx_data_9(3) <= \<const0>\;
  rx_data_9(2) <= \<const0>\;
  rx_data_9(1) <= \<const0>\;
  rx_data_9(0) <= \<const0>\;
  rx_disperr_10(3) <= \<const0>\;
  rx_disperr_10(2) <= \<const0>\;
  rx_disperr_10(1) <= \<const0>\;
  rx_disperr_10(0) <= \<const0>\;
  rx_disperr_11(3) <= \<const0>\;
  rx_disperr_11(2) <= \<const0>\;
  rx_disperr_11(1) <= \<const0>\;
  rx_disperr_11(0) <= \<const0>\;
  rx_disperr_12(3) <= \<const0>\;
  rx_disperr_12(2) <= \<const0>\;
  rx_disperr_12(1) <= \<const0>\;
  rx_disperr_12(0) <= \<const0>\;
  rx_disperr_13(3) <= \<const0>\;
  rx_disperr_13(2) <= \<const0>\;
  rx_disperr_13(1) <= \<const0>\;
  rx_disperr_13(0) <= \<const0>\;
  rx_disperr_14(3) <= \<const0>\;
  rx_disperr_14(2) <= \<const0>\;
  rx_disperr_14(1) <= \<const0>\;
  rx_disperr_14(0) <= \<const0>\;
  rx_disperr_15(3) <= \<const0>\;
  rx_disperr_15(2) <= \<const0>\;
  rx_disperr_15(1) <= \<const0>\;
  rx_disperr_15(0) <= \<const0>\;
  rx_disperr_4(3) <= \<const0>\;
  rx_disperr_4(2) <= \<const0>\;
  rx_disperr_4(1) <= \<const0>\;
  rx_disperr_4(0) <= \<const0>\;
  rx_disperr_5(3) <= \<const0>\;
  rx_disperr_5(2) <= \<const0>\;
  rx_disperr_5(1) <= \<const0>\;
  rx_disperr_5(0) <= \<const0>\;
  rx_disperr_6(3) <= \<const0>\;
  rx_disperr_6(2) <= \<const0>\;
  rx_disperr_6(1) <= \<const0>\;
  rx_disperr_6(0) <= \<const0>\;
  rx_disperr_7(3) <= \<const0>\;
  rx_disperr_7(2) <= \<const0>\;
  rx_disperr_7(1) <= \<const0>\;
  rx_disperr_7(0) <= \<const0>\;
  rx_disperr_8(3) <= \<const0>\;
  rx_disperr_8(2) <= \<const0>\;
  rx_disperr_8(1) <= \<const0>\;
  rx_disperr_8(0) <= \<const0>\;
  rx_disperr_9(3) <= \<const0>\;
  rx_disperr_9(2) <= \<const0>\;
  rx_disperr_9(1) <= \<const0>\;
  rx_disperr_9(0) <= \<const0>\;
  rx_notintable_10(3) <= \<const0>\;
  rx_notintable_10(2) <= \<const0>\;
  rx_notintable_10(1) <= \<const0>\;
  rx_notintable_10(0) <= \<const0>\;
  rx_notintable_11(3) <= \<const0>\;
  rx_notintable_11(2) <= \<const0>\;
  rx_notintable_11(1) <= \<const0>\;
  rx_notintable_11(0) <= \<const0>\;
  rx_notintable_12(3) <= \<const0>\;
  rx_notintable_12(2) <= \<const0>\;
  rx_notintable_12(1) <= \<const0>\;
  rx_notintable_12(0) <= \<const0>\;
  rx_notintable_13(3) <= \<const0>\;
  rx_notintable_13(2) <= \<const0>\;
  rx_notintable_13(1) <= \<const0>\;
  rx_notintable_13(0) <= \<const0>\;
  rx_notintable_14(3) <= \<const0>\;
  rx_notintable_14(2) <= \<const0>\;
  rx_notintable_14(1) <= \<const0>\;
  rx_notintable_14(0) <= \<const0>\;
  rx_notintable_15(3) <= \<const0>\;
  rx_notintable_15(2) <= \<const0>\;
  rx_notintable_15(1) <= \<const0>\;
  rx_notintable_15(0) <= \<const0>\;
  rx_notintable_4(3) <= \<const0>\;
  rx_notintable_4(2) <= \<const0>\;
  rx_notintable_4(1) <= \<const0>\;
  rx_notintable_4(0) <= \<const0>\;
  rx_notintable_5(3) <= \<const0>\;
  rx_notintable_5(2) <= \<const0>\;
  rx_notintable_5(1) <= \<const0>\;
  rx_notintable_5(0) <= \<const0>\;
  rx_notintable_6(3) <= \<const0>\;
  rx_notintable_6(2) <= \<const0>\;
  rx_notintable_6(1) <= \<const0>\;
  rx_notintable_6(0) <= \<const0>\;
  rx_notintable_7(3) <= \<const0>\;
  rx_notintable_7(2) <= \<const0>\;
  rx_notintable_7(1) <= \<const0>\;
  rx_notintable_7(0) <= \<const0>\;
  rx_notintable_8(3) <= \<const0>\;
  rx_notintable_8(2) <= \<const0>\;
  rx_notintable_8(1) <= \<const0>\;
  rx_notintable_8(0) <= \<const0>\;
  rx_notintable_9(3) <= \<const0>\;
  rx_notintable_9(2) <= \<const0>\;
  rx_notintable_9(1) <= \<const0>\;
  rx_notintable_9(0) <= \<const0>\;
  rx_out_clk_10 <= \<const0>\;
  rx_out_clk_11 <= \<const0>\;
  rx_out_clk_12 <= \<const0>\;
  rx_out_clk_13 <= \<const0>\;
  rx_out_clk_14 <= \<const0>\;
  rx_out_clk_15 <= \<const0>\;
  rx_out_clk_4 <= \<const0>\;
  rx_out_clk_5 <= \<const0>\;
  rx_out_clk_6 <= \<const0>\;
  rx_out_clk_7 <= \<const0>\;
  rx_out_clk_8 <= \<const0>\;
  rx_out_clk_9 <= \<const0>\;
  tx_10_n <= \<const0>\;
  tx_10_p <= \<const0>\;
  tx_11_n <= \<const0>\;
  tx_11_p <= \<const0>\;
  tx_12_n <= \<const0>\;
  tx_12_p <= \<const0>\;
  tx_13_n <= \<const0>\;
  tx_13_p <= \<const0>\;
  tx_14_n <= \<const0>\;
  tx_14_p <= \<const0>\;
  tx_15_n <= \<const0>\;
  tx_15_p <= \<const0>\;
  tx_4_n <= \<const0>\;
  tx_4_p <= \<const0>\;
  tx_5_n <= \<const0>\;
  tx_5_p <= \<const0>\;
  tx_6_n <= \<const0>\;
  tx_6_p <= \<const0>\;
  tx_7_n <= \<const0>\;
  tx_7_p <= \<const0>\;
  tx_8_n <= \<const0>\;
  tx_8_p <= \<const0>\;
  tx_9_n <= \<const0>\;
  tx_9_p <= \<const0>\;
  tx_out_clk_10 <= \<const0>\;
  tx_out_clk_11 <= \<const0>\;
  tx_out_clk_12 <= \<const0>\;
  tx_out_clk_13 <= \<const0>\;
  tx_out_clk_14 <= \<const0>\;
  tx_out_clk_15 <= \<const0>\;
  tx_out_clk_4 <= \<const0>\;
  tx_out_clk_5 <= \<const0>\;
  tx_out_clk_6 <= \<const0>\;
  tx_out_clk_7 <= \<const0>\;
  tx_out_clk_8 <= \<const0>\;
  tx_out_clk_9 <= \<const0>\;
  up_cm_rdata_12(15) <= \<const0>\;
  up_cm_rdata_12(14) <= \<const0>\;
  up_cm_rdata_12(13) <= \<const0>\;
  up_cm_rdata_12(12) <= \<const0>\;
  up_cm_rdata_12(11) <= \<const0>\;
  up_cm_rdata_12(10) <= \<const0>\;
  up_cm_rdata_12(9) <= \<const0>\;
  up_cm_rdata_12(8) <= \<const0>\;
  up_cm_rdata_12(7) <= \<const0>\;
  up_cm_rdata_12(6) <= \<const0>\;
  up_cm_rdata_12(5) <= \<const0>\;
  up_cm_rdata_12(4) <= \<const0>\;
  up_cm_rdata_12(3) <= \<const0>\;
  up_cm_rdata_12(2) <= \<const0>\;
  up_cm_rdata_12(1) <= \<const0>\;
  up_cm_rdata_12(0) <= \<const0>\;
  up_cm_rdata_4(15) <= \<const0>\;
  up_cm_rdata_4(14) <= \<const0>\;
  up_cm_rdata_4(13) <= \<const0>\;
  up_cm_rdata_4(12) <= \<const0>\;
  up_cm_rdata_4(11) <= \<const0>\;
  up_cm_rdata_4(10) <= \<const0>\;
  up_cm_rdata_4(9) <= \<const0>\;
  up_cm_rdata_4(8) <= \<const0>\;
  up_cm_rdata_4(7) <= \<const0>\;
  up_cm_rdata_4(6) <= \<const0>\;
  up_cm_rdata_4(5) <= \<const0>\;
  up_cm_rdata_4(4) <= \<const0>\;
  up_cm_rdata_4(3) <= \<const0>\;
  up_cm_rdata_4(2) <= \<const0>\;
  up_cm_rdata_4(1) <= \<const0>\;
  up_cm_rdata_4(0) <= \<const0>\;
  up_cm_rdata_8(15) <= \<const0>\;
  up_cm_rdata_8(14) <= \<const0>\;
  up_cm_rdata_8(13) <= \<const0>\;
  up_cm_rdata_8(12) <= \<const0>\;
  up_cm_rdata_8(11) <= \<const0>\;
  up_cm_rdata_8(10) <= \<const0>\;
  up_cm_rdata_8(9) <= \<const0>\;
  up_cm_rdata_8(8) <= \<const0>\;
  up_cm_rdata_8(7) <= \<const0>\;
  up_cm_rdata_8(6) <= \<const0>\;
  up_cm_rdata_8(5) <= \<const0>\;
  up_cm_rdata_8(4) <= \<const0>\;
  up_cm_rdata_8(3) <= \<const0>\;
  up_cm_rdata_8(2) <= \<const0>\;
  up_cm_rdata_8(1) <= \<const0>\;
  up_cm_rdata_8(0) <= \<const0>\;
  up_cm_ready_12 <= \<const0>\;
  up_cm_ready_4 <= \<const0>\;
  up_cm_ready_8 <= \<const0>\;
  up_es_rdata_10(15) <= \<const0>\;
  up_es_rdata_10(14) <= \<const0>\;
  up_es_rdata_10(13) <= \<const0>\;
  up_es_rdata_10(12) <= \<const0>\;
  up_es_rdata_10(11) <= \<const0>\;
  up_es_rdata_10(10) <= \<const0>\;
  up_es_rdata_10(9) <= \<const0>\;
  up_es_rdata_10(8) <= \<const0>\;
  up_es_rdata_10(7) <= \<const0>\;
  up_es_rdata_10(6) <= \<const0>\;
  up_es_rdata_10(5) <= \<const0>\;
  up_es_rdata_10(4) <= \<const0>\;
  up_es_rdata_10(3) <= \<const0>\;
  up_es_rdata_10(2) <= \<const0>\;
  up_es_rdata_10(1) <= \<const0>\;
  up_es_rdata_10(0) <= \<const0>\;
  up_es_rdata_11(15) <= \<const0>\;
  up_es_rdata_11(14) <= \<const0>\;
  up_es_rdata_11(13) <= \<const0>\;
  up_es_rdata_11(12) <= \<const0>\;
  up_es_rdata_11(11) <= \<const0>\;
  up_es_rdata_11(10) <= \<const0>\;
  up_es_rdata_11(9) <= \<const0>\;
  up_es_rdata_11(8) <= \<const0>\;
  up_es_rdata_11(7) <= \<const0>\;
  up_es_rdata_11(6) <= \<const0>\;
  up_es_rdata_11(5) <= \<const0>\;
  up_es_rdata_11(4) <= \<const0>\;
  up_es_rdata_11(3) <= \<const0>\;
  up_es_rdata_11(2) <= \<const0>\;
  up_es_rdata_11(1) <= \<const0>\;
  up_es_rdata_11(0) <= \<const0>\;
  up_es_rdata_12(15) <= \<const0>\;
  up_es_rdata_12(14) <= \<const0>\;
  up_es_rdata_12(13) <= \<const0>\;
  up_es_rdata_12(12) <= \<const0>\;
  up_es_rdata_12(11) <= \<const0>\;
  up_es_rdata_12(10) <= \<const0>\;
  up_es_rdata_12(9) <= \<const0>\;
  up_es_rdata_12(8) <= \<const0>\;
  up_es_rdata_12(7) <= \<const0>\;
  up_es_rdata_12(6) <= \<const0>\;
  up_es_rdata_12(5) <= \<const0>\;
  up_es_rdata_12(4) <= \<const0>\;
  up_es_rdata_12(3) <= \<const0>\;
  up_es_rdata_12(2) <= \<const0>\;
  up_es_rdata_12(1) <= \<const0>\;
  up_es_rdata_12(0) <= \<const0>\;
  up_es_rdata_13(15) <= \<const0>\;
  up_es_rdata_13(14) <= \<const0>\;
  up_es_rdata_13(13) <= \<const0>\;
  up_es_rdata_13(12) <= \<const0>\;
  up_es_rdata_13(11) <= \<const0>\;
  up_es_rdata_13(10) <= \<const0>\;
  up_es_rdata_13(9) <= \<const0>\;
  up_es_rdata_13(8) <= \<const0>\;
  up_es_rdata_13(7) <= \<const0>\;
  up_es_rdata_13(6) <= \<const0>\;
  up_es_rdata_13(5) <= \<const0>\;
  up_es_rdata_13(4) <= \<const0>\;
  up_es_rdata_13(3) <= \<const0>\;
  up_es_rdata_13(2) <= \<const0>\;
  up_es_rdata_13(1) <= \<const0>\;
  up_es_rdata_13(0) <= \<const0>\;
  up_es_rdata_14(15) <= \<const0>\;
  up_es_rdata_14(14) <= \<const0>\;
  up_es_rdata_14(13) <= \<const0>\;
  up_es_rdata_14(12) <= \<const0>\;
  up_es_rdata_14(11) <= \<const0>\;
  up_es_rdata_14(10) <= \<const0>\;
  up_es_rdata_14(9) <= \<const0>\;
  up_es_rdata_14(8) <= \<const0>\;
  up_es_rdata_14(7) <= \<const0>\;
  up_es_rdata_14(6) <= \<const0>\;
  up_es_rdata_14(5) <= \<const0>\;
  up_es_rdata_14(4) <= \<const0>\;
  up_es_rdata_14(3) <= \<const0>\;
  up_es_rdata_14(2) <= \<const0>\;
  up_es_rdata_14(1) <= \<const0>\;
  up_es_rdata_14(0) <= \<const0>\;
  up_es_rdata_15(15) <= \<const0>\;
  up_es_rdata_15(14) <= \<const0>\;
  up_es_rdata_15(13) <= \<const0>\;
  up_es_rdata_15(12) <= \<const0>\;
  up_es_rdata_15(11) <= \<const0>\;
  up_es_rdata_15(10) <= \<const0>\;
  up_es_rdata_15(9) <= \<const0>\;
  up_es_rdata_15(8) <= \<const0>\;
  up_es_rdata_15(7) <= \<const0>\;
  up_es_rdata_15(6) <= \<const0>\;
  up_es_rdata_15(5) <= \<const0>\;
  up_es_rdata_15(4) <= \<const0>\;
  up_es_rdata_15(3) <= \<const0>\;
  up_es_rdata_15(2) <= \<const0>\;
  up_es_rdata_15(1) <= \<const0>\;
  up_es_rdata_15(0) <= \<const0>\;
  up_es_rdata_4(15) <= \<const0>\;
  up_es_rdata_4(14) <= \<const0>\;
  up_es_rdata_4(13) <= \<const0>\;
  up_es_rdata_4(12) <= \<const0>\;
  up_es_rdata_4(11) <= \<const0>\;
  up_es_rdata_4(10) <= \<const0>\;
  up_es_rdata_4(9) <= \<const0>\;
  up_es_rdata_4(8) <= \<const0>\;
  up_es_rdata_4(7) <= \<const0>\;
  up_es_rdata_4(6) <= \<const0>\;
  up_es_rdata_4(5) <= \<const0>\;
  up_es_rdata_4(4) <= \<const0>\;
  up_es_rdata_4(3) <= \<const0>\;
  up_es_rdata_4(2) <= \<const0>\;
  up_es_rdata_4(1) <= \<const0>\;
  up_es_rdata_4(0) <= \<const0>\;
  up_es_rdata_5(15) <= \<const0>\;
  up_es_rdata_5(14) <= \<const0>\;
  up_es_rdata_5(13) <= \<const0>\;
  up_es_rdata_5(12) <= \<const0>\;
  up_es_rdata_5(11) <= \<const0>\;
  up_es_rdata_5(10) <= \<const0>\;
  up_es_rdata_5(9) <= \<const0>\;
  up_es_rdata_5(8) <= \<const0>\;
  up_es_rdata_5(7) <= \<const0>\;
  up_es_rdata_5(6) <= \<const0>\;
  up_es_rdata_5(5) <= \<const0>\;
  up_es_rdata_5(4) <= \<const0>\;
  up_es_rdata_5(3) <= \<const0>\;
  up_es_rdata_5(2) <= \<const0>\;
  up_es_rdata_5(1) <= \<const0>\;
  up_es_rdata_5(0) <= \<const0>\;
  up_es_rdata_6(15) <= \<const0>\;
  up_es_rdata_6(14) <= \<const0>\;
  up_es_rdata_6(13) <= \<const0>\;
  up_es_rdata_6(12) <= \<const0>\;
  up_es_rdata_6(11) <= \<const0>\;
  up_es_rdata_6(10) <= \<const0>\;
  up_es_rdata_6(9) <= \<const0>\;
  up_es_rdata_6(8) <= \<const0>\;
  up_es_rdata_6(7) <= \<const0>\;
  up_es_rdata_6(6) <= \<const0>\;
  up_es_rdata_6(5) <= \<const0>\;
  up_es_rdata_6(4) <= \<const0>\;
  up_es_rdata_6(3) <= \<const0>\;
  up_es_rdata_6(2) <= \<const0>\;
  up_es_rdata_6(1) <= \<const0>\;
  up_es_rdata_6(0) <= \<const0>\;
  up_es_rdata_7(15) <= \<const0>\;
  up_es_rdata_7(14) <= \<const0>\;
  up_es_rdata_7(13) <= \<const0>\;
  up_es_rdata_7(12) <= \<const0>\;
  up_es_rdata_7(11) <= \<const0>\;
  up_es_rdata_7(10) <= \<const0>\;
  up_es_rdata_7(9) <= \<const0>\;
  up_es_rdata_7(8) <= \<const0>\;
  up_es_rdata_7(7) <= \<const0>\;
  up_es_rdata_7(6) <= \<const0>\;
  up_es_rdata_7(5) <= \<const0>\;
  up_es_rdata_7(4) <= \<const0>\;
  up_es_rdata_7(3) <= \<const0>\;
  up_es_rdata_7(2) <= \<const0>\;
  up_es_rdata_7(1) <= \<const0>\;
  up_es_rdata_7(0) <= \<const0>\;
  up_es_rdata_8(15) <= \<const0>\;
  up_es_rdata_8(14) <= \<const0>\;
  up_es_rdata_8(13) <= \<const0>\;
  up_es_rdata_8(12) <= \<const0>\;
  up_es_rdata_8(11) <= \<const0>\;
  up_es_rdata_8(10) <= \<const0>\;
  up_es_rdata_8(9) <= \<const0>\;
  up_es_rdata_8(8) <= \<const0>\;
  up_es_rdata_8(7) <= \<const0>\;
  up_es_rdata_8(6) <= \<const0>\;
  up_es_rdata_8(5) <= \<const0>\;
  up_es_rdata_8(4) <= \<const0>\;
  up_es_rdata_8(3) <= \<const0>\;
  up_es_rdata_8(2) <= \<const0>\;
  up_es_rdata_8(1) <= \<const0>\;
  up_es_rdata_8(0) <= \<const0>\;
  up_es_rdata_9(15) <= \<const0>\;
  up_es_rdata_9(14) <= \<const0>\;
  up_es_rdata_9(13) <= \<const0>\;
  up_es_rdata_9(12) <= \<const0>\;
  up_es_rdata_9(11) <= \<const0>\;
  up_es_rdata_9(10) <= \<const0>\;
  up_es_rdata_9(9) <= \<const0>\;
  up_es_rdata_9(8) <= \<const0>\;
  up_es_rdata_9(7) <= \<const0>\;
  up_es_rdata_9(6) <= \<const0>\;
  up_es_rdata_9(5) <= \<const0>\;
  up_es_rdata_9(4) <= \<const0>\;
  up_es_rdata_9(3) <= \<const0>\;
  up_es_rdata_9(2) <= \<const0>\;
  up_es_rdata_9(1) <= \<const0>\;
  up_es_rdata_9(0) <= \<const0>\;
  up_es_ready_10 <= \<const0>\;
  up_es_ready_11 <= \<const0>\;
  up_es_ready_12 <= \<const0>\;
  up_es_ready_13 <= \<const0>\;
  up_es_ready_14 <= \<const0>\;
  up_es_ready_15 <= \<const0>\;
  up_es_ready_4 <= \<const0>\;
  up_es_ready_5 <= \<const0>\;
  up_es_ready_6 <= \<const0>\;
  up_es_ready_7 <= \<const0>\;
  up_es_ready_8 <= \<const0>\;
  up_es_ready_9 <= \<const0>\;
  up_rx_pll_locked_10 <= \<const0>\;
  up_rx_pll_locked_11 <= \<const0>\;
  up_rx_pll_locked_12 <= \<const0>\;
  up_rx_pll_locked_13 <= \<const0>\;
  up_rx_pll_locked_14 <= \<const0>\;
  up_rx_pll_locked_15 <= \<const0>\;
  up_rx_pll_locked_4 <= \<const0>\;
  up_rx_pll_locked_5 <= \<const0>\;
  up_rx_pll_locked_6 <= \<const0>\;
  up_rx_pll_locked_7 <= \<const0>\;
  up_rx_pll_locked_8 <= \<const0>\;
  up_rx_pll_locked_9 <= \<const0>\;
  up_rx_rdata_10(15) <= \<const0>\;
  up_rx_rdata_10(14) <= \<const0>\;
  up_rx_rdata_10(13) <= \<const0>\;
  up_rx_rdata_10(12) <= \<const0>\;
  up_rx_rdata_10(11) <= \<const0>\;
  up_rx_rdata_10(10) <= \<const0>\;
  up_rx_rdata_10(9) <= \<const0>\;
  up_rx_rdata_10(8) <= \<const0>\;
  up_rx_rdata_10(7) <= \<const0>\;
  up_rx_rdata_10(6) <= \<const0>\;
  up_rx_rdata_10(5) <= \<const0>\;
  up_rx_rdata_10(4) <= \<const0>\;
  up_rx_rdata_10(3) <= \<const0>\;
  up_rx_rdata_10(2) <= \<const0>\;
  up_rx_rdata_10(1) <= \<const0>\;
  up_rx_rdata_10(0) <= \<const0>\;
  up_rx_rdata_11(15) <= \<const0>\;
  up_rx_rdata_11(14) <= \<const0>\;
  up_rx_rdata_11(13) <= \<const0>\;
  up_rx_rdata_11(12) <= \<const0>\;
  up_rx_rdata_11(11) <= \<const0>\;
  up_rx_rdata_11(10) <= \<const0>\;
  up_rx_rdata_11(9) <= \<const0>\;
  up_rx_rdata_11(8) <= \<const0>\;
  up_rx_rdata_11(7) <= \<const0>\;
  up_rx_rdata_11(6) <= \<const0>\;
  up_rx_rdata_11(5) <= \<const0>\;
  up_rx_rdata_11(4) <= \<const0>\;
  up_rx_rdata_11(3) <= \<const0>\;
  up_rx_rdata_11(2) <= \<const0>\;
  up_rx_rdata_11(1) <= \<const0>\;
  up_rx_rdata_11(0) <= \<const0>\;
  up_rx_rdata_12(15) <= \<const0>\;
  up_rx_rdata_12(14) <= \<const0>\;
  up_rx_rdata_12(13) <= \<const0>\;
  up_rx_rdata_12(12) <= \<const0>\;
  up_rx_rdata_12(11) <= \<const0>\;
  up_rx_rdata_12(10) <= \<const0>\;
  up_rx_rdata_12(9) <= \<const0>\;
  up_rx_rdata_12(8) <= \<const0>\;
  up_rx_rdata_12(7) <= \<const0>\;
  up_rx_rdata_12(6) <= \<const0>\;
  up_rx_rdata_12(5) <= \<const0>\;
  up_rx_rdata_12(4) <= \<const0>\;
  up_rx_rdata_12(3) <= \<const0>\;
  up_rx_rdata_12(2) <= \<const0>\;
  up_rx_rdata_12(1) <= \<const0>\;
  up_rx_rdata_12(0) <= \<const0>\;
  up_rx_rdata_13(15) <= \<const0>\;
  up_rx_rdata_13(14) <= \<const0>\;
  up_rx_rdata_13(13) <= \<const0>\;
  up_rx_rdata_13(12) <= \<const0>\;
  up_rx_rdata_13(11) <= \<const0>\;
  up_rx_rdata_13(10) <= \<const0>\;
  up_rx_rdata_13(9) <= \<const0>\;
  up_rx_rdata_13(8) <= \<const0>\;
  up_rx_rdata_13(7) <= \<const0>\;
  up_rx_rdata_13(6) <= \<const0>\;
  up_rx_rdata_13(5) <= \<const0>\;
  up_rx_rdata_13(4) <= \<const0>\;
  up_rx_rdata_13(3) <= \<const0>\;
  up_rx_rdata_13(2) <= \<const0>\;
  up_rx_rdata_13(1) <= \<const0>\;
  up_rx_rdata_13(0) <= \<const0>\;
  up_rx_rdata_14(15) <= \<const0>\;
  up_rx_rdata_14(14) <= \<const0>\;
  up_rx_rdata_14(13) <= \<const0>\;
  up_rx_rdata_14(12) <= \<const0>\;
  up_rx_rdata_14(11) <= \<const0>\;
  up_rx_rdata_14(10) <= \<const0>\;
  up_rx_rdata_14(9) <= \<const0>\;
  up_rx_rdata_14(8) <= \<const0>\;
  up_rx_rdata_14(7) <= \<const0>\;
  up_rx_rdata_14(6) <= \<const0>\;
  up_rx_rdata_14(5) <= \<const0>\;
  up_rx_rdata_14(4) <= \<const0>\;
  up_rx_rdata_14(3) <= \<const0>\;
  up_rx_rdata_14(2) <= \<const0>\;
  up_rx_rdata_14(1) <= \<const0>\;
  up_rx_rdata_14(0) <= \<const0>\;
  up_rx_rdata_15(15) <= \<const0>\;
  up_rx_rdata_15(14) <= \<const0>\;
  up_rx_rdata_15(13) <= \<const0>\;
  up_rx_rdata_15(12) <= \<const0>\;
  up_rx_rdata_15(11) <= \<const0>\;
  up_rx_rdata_15(10) <= \<const0>\;
  up_rx_rdata_15(9) <= \<const0>\;
  up_rx_rdata_15(8) <= \<const0>\;
  up_rx_rdata_15(7) <= \<const0>\;
  up_rx_rdata_15(6) <= \<const0>\;
  up_rx_rdata_15(5) <= \<const0>\;
  up_rx_rdata_15(4) <= \<const0>\;
  up_rx_rdata_15(3) <= \<const0>\;
  up_rx_rdata_15(2) <= \<const0>\;
  up_rx_rdata_15(1) <= \<const0>\;
  up_rx_rdata_15(0) <= \<const0>\;
  up_rx_rdata_4(15) <= \<const0>\;
  up_rx_rdata_4(14) <= \<const0>\;
  up_rx_rdata_4(13) <= \<const0>\;
  up_rx_rdata_4(12) <= \<const0>\;
  up_rx_rdata_4(11) <= \<const0>\;
  up_rx_rdata_4(10) <= \<const0>\;
  up_rx_rdata_4(9) <= \<const0>\;
  up_rx_rdata_4(8) <= \<const0>\;
  up_rx_rdata_4(7) <= \<const0>\;
  up_rx_rdata_4(6) <= \<const0>\;
  up_rx_rdata_4(5) <= \<const0>\;
  up_rx_rdata_4(4) <= \<const0>\;
  up_rx_rdata_4(3) <= \<const0>\;
  up_rx_rdata_4(2) <= \<const0>\;
  up_rx_rdata_4(1) <= \<const0>\;
  up_rx_rdata_4(0) <= \<const0>\;
  up_rx_rdata_5(15) <= \<const0>\;
  up_rx_rdata_5(14) <= \<const0>\;
  up_rx_rdata_5(13) <= \<const0>\;
  up_rx_rdata_5(12) <= \<const0>\;
  up_rx_rdata_5(11) <= \<const0>\;
  up_rx_rdata_5(10) <= \<const0>\;
  up_rx_rdata_5(9) <= \<const0>\;
  up_rx_rdata_5(8) <= \<const0>\;
  up_rx_rdata_5(7) <= \<const0>\;
  up_rx_rdata_5(6) <= \<const0>\;
  up_rx_rdata_5(5) <= \<const0>\;
  up_rx_rdata_5(4) <= \<const0>\;
  up_rx_rdata_5(3) <= \<const0>\;
  up_rx_rdata_5(2) <= \<const0>\;
  up_rx_rdata_5(1) <= \<const0>\;
  up_rx_rdata_5(0) <= \<const0>\;
  up_rx_rdata_6(15) <= \<const0>\;
  up_rx_rdata_6(14) <= \<const0>\;
  up_rx_rdata_6(13) <= \<const0>\;
  up_rx_rdata_6(12) <= \<const0>\;
  up_rx_rdata_6(11) <= \<const0>\;
  up_rx_rdata_6(10) <= \<const0>\;
  up_rx_rdata_6(9) <= \<const0>\;
  up_rx_rdata_6(8) <= \<const0>\;
  up_rx_rdata_6(7) <= \<const0>\;
  up_rx_rdata_6(6) <= \<const0>\;
  up_rx_rdata_6(5) <= \<const0>\;
  up_rx_rdata_6(4) <= \<const0>\;
  up_rx_rdata_6(3) <= \<const0>\;
  up_rx_rdata_6(2) <= \<const0>\;
  up_rx_rdata_6(1) <= \<const0>\;
  up_rx_rdata_6(0) <= \<const0>\;
  up_rx_rdata_7(15) <= \<const0>\;
  up_rx_rdata_7(14) <= \<const0>\;
  up_rx_rdata_7(13) <= \<const0>\;
  up_rx_rdata_7(12) <= \<const0>\;
  up_rx_rdata_7(11) <= \<const0>\;
  up_rx_rdata_7(10) <= \<const0>\;
  up_rx_rdata_7(9) <= \<const0>\;
  up_rx_rdata_7(8) <= \<const0>\;
  up_rx_rdata_7(7) <= \<const0>\;
  up_rx_rdata_7(6) <= \<const0>\;
  up_rx_rdata_7(5) <= \<const0>\;
  up_rx_rdata_7(4) <= \<const0>\;
  up_rx_rdata_7(3) <= \<const0>\;
  up_rx_rdata_7(2) <= \<const0>\;
  up_rx_rdata_7(1) <= \<const0>\;
  up_rx_rdata_7(0) <= \<const0>\;
  up_rx_rdata_8(15) <= \<const0>\;
  up_rx_rdata_8(14) <= \<const0>\;
  up_rx_rdata_8(13) <= \<const0>\;
  up_rx_rdata_8(12) <= \<const0>\;
  up_rx_rdata_8(11) <= \<const0>\;
  up_rx_rdata_8(10) <= \<const0>\;
  up_rx_rdata_8(9) <= \<const0>\;
  up_rx_rdata_8(8) <= \<const0>\;
  up_rx_rdata_8(7) <= \<const0>\;
  up_rx_rdata_8(6) <= \<const0>\;
  up_rx_rdata_8(5) <= \<const0>\;
  up_rx_rdata_8(4) <= \<const0>\;
  up_rx_rdata_8(3) <= \<const0>\;
  up_rx_rdata_8(2) <= \<const0>\;
  up_rx_rdata_8(1) <= \<const0>\;
  up_rx_rdata_8(0) <= \<const0>\;
  up_rx_rdata_9(15) <= \<const0>\;
  up_rx_rdata_9(14) <= \<const0>\;
  up_rx_rdata_9(13) <= \<const0>\;
  up_rx_rdata_9(12) <= \<const0>\;
  up_rx_rdata_9(11) <= \<const0>\;
  up_rx_rdata_9(10) <= \<const0>\;
  up_rx_rdata_9(9) <= \<const0>\;
  up_rx_rdata_9(8) <= \<const0>\;
  up_rx_rdata_9(7) <= \<const0>\;
  up_rx_rdata_9(6) <= \<const0>\;
  up_rx_rdata_9(5) <= \<const0>\;
  up_rx_rdata_9(4) <= \<const0>\;
  up_rx_rdata_9(3) <= \<const0>\;
  up_rx_rdata_9(2) <= \<const0>\;
  up_rx_rdata_9(1) <= \<const0>\;
  up_rx_rdata_9(0) <= \<const0>\;
  up_rx_ready_10 <= \<const0>\;
  up_rx_ready_11 <= \<const0>\;
  up_rx_ready_12 <= \<const0>\;
  up_rx_ready_13 <= \<const0>\;
  up_rx_ready_14 <= \<const0>\;
  up_rx_ready_15 <= \<const0>\;
  up_rx_ready_4 <= \<const0>\;
  up_rx_ready_5 <= \<const0>\;
  up_rx_ready_6 <= \<const0>\;
  up_rx_ready_7 <= \<const0>\;
  up_rx_ready_8 <= \<const0>\;
  up_rx_ready_9 <= \<const0>\;
  up_rx_rst_done_10 <= \<const0>\;
  up_rx_rst_done_11 <= \<const0>\;
  up_rx_rst_done_12 <= \<const0>\;
  up_rx_rst_done_13 <= \<const0>\;
  up_rx_rst_done_14 <= \<const0>\;
  up_rx_rst_done_15 <= \<const0>\;
  up_rx_rst_done_4 <= \<const0>\;
  up_rx_rst_done_5 <= \<const0>\;
  up_rx_rst_done_6 <= \<const0>\;
  up_rx_rst_done_7 <= \<const0>\;
  up_rx_rst_done_8 <= \<const0>\;
  up_rx_rst_done_9 <= \<const0>\;
  up_tx_pll_locked_10 <= \<const0>\;
  up_tx_pll_locked_11 <= \<const0>\;
  up_tx_pll_locked_12 <= \<const0>\;
  up_tx_pll_locked_13 <= \<const0>\;
  up_tx_pll_locked_14 <= \<const0>\;
  up_tx_pll_locked_15 <= \<const0>\;
  up_tx_pll_locked_4 <= \<const0>\;
  up_tx_pll_locked_5 <= \<const0>\;
  up_tx_pll_locked_6 <= \<const0>\;
  up_tx_pll_locked_7 <= \<const0>\;
  up_tx_pll_locked_8 <= \<const0>\;
  up_tx_pll_locked_9 <= \<const0>\;
  up_tx_rdata_10(15) <= \<const0>\;
  up_tx_rdata_10(14) <= \<const0>\;
  up_tx_rdata_10(13) <= \<const0>\;
  up_tx_rdata_10(12) <= \<const0>\;
  up_tx_rdata_10(11) <= \<const0>\;
  up_tx_rdata_10(10) <= \<const0>\;
  up_tx_rdata_10(9) <= \<const0>\;
  up_tx_rdata_10(8) <= \<const0>\;
  up_tx_rdata_10(7) <= \<const0>\;
  up_tx_rdata_10(6) <= \<const0>\;
  up_tx_rdata_10(5) <= \<const0>\;
  up_tx_rdata_10(4) <= \<const0>\;
  up_tx_rdata_10(3) <= \<const0>\;
  up_tx_rdata_10(2) <= \<const0>\;
  up_tx_rdata_10(1) <= \<const0>\;
  up_tx_rdata_10(0) <= \<const0>\;
  up_tx_rdata_11(15) <= \<const0>\;
  up_tx_rdata_11(14) <= \<const0>\;
  up_tx_rdata_11(13) <= \<const0>\;
  up_tx_rdata_11(12) <= \<const0>\;
  up_tx_rdata_11(11) <= \<const0>\;
  up_tx_rdata_11(10) <= \<const0>\;
  up_tx_rdata_11(9) <= \<const0>\;
  up_tx_rdata_11(8) <= \<const0>\;
  up_tx_rdata_11(7) <= \<const0>\;
  up_tx_rdata_11(6) <= \<const0>\;
  up_tx_rdata_11(5) <= \<const0>\;
  up_tx_rdata_11(4) <= \<const0>\;
  up_tx_rdata_11(3) <= \<const0>\;
  up_tx_rdata_11(2) <= \<const0>\;
  up_tx_rdata_11(1) <= \<const0>\;
  up_tx_rdata_11(0) <= \<const0>\;
  up_tx_rdata_12(15) <= \<const0>\;
  up_tx_rdata_12(14) <= \<const0>\;
  up_tx_rdata_12(13) <= \<const0>\;
  up_tx_rdata_12(12) <= \<const0>\;
  up_tx_rdata_12(11) <= \<const0>\;
  up_tx_rdata_12(10) <= \<const0>\;
  up_tx_rdata_12(9) <= \<const0>\;
  up_tx_rdata_12(8) <= \<const0>\;
  up_tx_rdata_12(7) <= \<const0>\;
  up_tx_rdata_12(6) <= \<const0>\;
  up_tx_rdata_12(5) <= \<const0>\;
  up_tx_rdata_12(4) <= \<const0>\;
  up_tx_rdata_12(3) <= \<const0>\;
  up_tx_rdata_12(2) <= \<const0>\;
  up_tx_rdata_12(1) <= \<const0>\;
  up_tx_rdata_12(0) <= \<const0>\;
  up_tx_rdata_13(15) <= \<const0>\;
  up_tx_rdata_13(14) <= \<const0>\;
  up_tx_rdata_13(13) <= \<const0>\;
  up_tx_rdata_13(12) <= \<const0>\;
  up_tx_rdata_13(11) <= \<const0>\;
  up_tx_rdata_13(10) <= \<const0>\;
  up_tx_rdata_13(9) <= \<const0>\;
  up_tx_rdata_13(8) <= \<const0>\;
  up_tx_rdata_13(7) <= \<const0>\;
  up_tx_rdata_13(6) <= \<const0>\;
  up_tx_rdata_13(5) <= \<const0>\;
  up_tx_rdata_13(4) <= \<const0>\;
  up_tx_rdata_13(3) <= \<const0>\;
  up_tx_rdata_13(2) <= \<const0>\;
  up_tx_rdata_13(1) <= \<const0>\;
  up_tx_rdata_13(0) <= \<const0>\;
  up_tx_rdata_14(15) <= \<const0>\;
  up_tx_rdata_14(14) <= \<const0>\;
  up_tx_rdata_14(13) <= \<const0>\;
  up_tx_rdata_14(12) <= \<const0>\;
  up_tx_rdata_14(11) <= \<const0>\;
  up_tx_rdata_14(10) <= \<const0>\;
  up_tx_rdata_14(9) <= \<const0>\;
  up_tx_rdata_14(8) <= \<const0>\;
  up_tx_rdata_14(7) <= \<const0>\;
  up_tx_rdata_14(6) <= \<const0>\;
  up_tx_rdata_14(5) <= \<const0>\;
  up_tx_rdata_14(4) <= \<const0>\;
  up_tx_rdata_14(3) <= \<const0>\;
  up_tx_rdata_14(2) <= \<const0>\;
  up_tx_rdata_14(1) <= \<const0>\;
  up_tx_rdata_14(0) <= \<const0>\;
  up_tx_rdata_15(15) <= \<const0>\;
  up_tx_rdata_15(14) <= \<const0>\;
  up_tx_rdata_15(13) <= \<const0>\;
  up_tx_rdata_15(12) <= \<const0>\;
  up_tx_rdata_15(11) <= \<const0>\;
  up_tx_rdata_15(10) <= \<const0>\;
  up_tx_rdata_15(9) <= \<const0>\;
  up_tx_rdata_15(8) <= \<const0>\;
  up_tx_rdata_15(7) <= \<const0>\;
  up_tx_rdata_15(6) <= \<const0>\;
  up_tx_rdata_15(5) <= \<const0>\;
  up_tx_rdata_15(4) <= \<const0>\;
  up_tx_rdata_15(3) <= \<const0>\;
  up_tx_rdata_15(2) <= \<const0>\;
  up_tx_rdata_15(1) <= \<const0>\;
  up_tx_rdata_15(0) <= \<const0>\;
  up_tx_rdata_4(15) <= \<const0>\;
  up_tx_rdata_4(14) <= \<const0>\;
  up_tx_rdata_4(13) <= \<const0>\;
  up_tx_rdata_4(12) <= \<const0>\;
  up_tx_rdata_4(11) <= \<const0>\;
  up_tx_rdata_4(10) <= \<const0>\;
  up_tx_rdata_4(9) <= \<const0>\;
  up_tx_rdata_4(8) <= \<const0>\;
  up_tx_rdata_4(7) <= \<const0>\;
  up_tx_rdata_4(6) <= \<const0>\;
  up_tx_rdata_4(5) <= \<const0>\;
  up_tx_rdata_4(4) <= \<const0>\;
  up_tx_rdata_4(3) <= \<const0>\;
  up_tx_rdata_4(2) <= \<const0>\;
  up_tx_rdata_4(1) <= \<const0>\;
  up_tx_rdata_4(0) <= \<const0>\;
  up_tx_rdata_5(15) <= \<const0>\;
  up_tx_rdata_5(14) <= \<const0>\;
  up_tx_rdata_5(13) <= \<const0>\;
  up_tx_rdata_5(12) <= \<const0>\;
  up_tx_rdata_5(11) <= \<const0>\;
  up_tx_rdata_5(10) <= \<const0>\;
  up_tx_rdata_5(9) <= \<const0>\;
  up_tx_rdata_5(8) <= \<const0>\;
  up_tx_rdata_5(7) <= \<const0>\;
  up_tx_rdata_5(6) <= \<const0>\;
  up_tx_rdata_5(5) <= \<const0>\;
  up_tx_rdata_5(4) <= \<const0>\;
  up_tx_rdata_5(3) <= \<const0>\;
  up_tx_rdata_5(2) <= \<const0>\;
  up_tx_rdata_5(1) <= \<const0>\;
  up_tx_rdata_5(0) <= \<const0>\;
  up_tx_rdata_6(15) <= \<const0>\;
  up_tx_rdata_6(14) <= \<const0>\;
  up_tx_rdata_6(13) <= \<const0>\;
  up_tx_rdata_6(12) <= \<const0>\;
  up_tx_rdata_6(11) <= \<const0>\;
  up_tx_rdata_6(10) <= \<const0>\;
  up_tx_rdata_6(9) <= \<const0>\;
  up_tx_rdata_6(8) <= \<const0>\;
  up_tx_rdata_6(7) <= \<const0>\;
  up_tx_rdata_6(6) <= \<const0>\;
  up_tx_rdata_6(5) <= \<const0>\;
  up_tx_rdata_6(4) <= \<const0>\;
  up_tx_rdata_6(3) <= \<const0>\;
  up_tx_rdata_6(2) <= \<const0>\;
  up_tx_rdata_6(1) <= \<const0>\;
  up_tx_rdata_6(0) <= \<const0>\;
  up_tx_rdata_7(15) <= \<const0>\;
  up_tx_rdata_7(14) <= \<const0>\;
  up_tx_rdata_7(13) <= \<const0>\;
  up_tx_rdata_7(12) <= \<const0>\;
  up_tx_rdata_7(11) <= \<const0>\;
  up_tx_rdata_7(10) <= \<const0>\;
  up_tx_rdata_7(9) <= \<const0>\;
  up_tx_rdata_7(8) <= \<const0>\;
  up_tx_rdata_7(7) <= \<const0>\;
  up_tx_rdata_7(6) <= \<const0>\;
  up_tx_rdata_7(5) <= \<const0>\;
  up_tx_rdata_7(4) <= \<const0>\;
  up_tx_rdata_7(3) <= \<const0>\;
  up_tx_rdata_7(2) <= \<const0>\;
  up_tx_rdata_7(1) <= \<const0>\;
  up_tx_rdata_7(0) <= \<const0>\;
  up_tx_rdata_8(15) <= \<const0>\;
  up_tx_rdata_8(14) <= \<const0>\;
  up_tx_rdata_8(13) <= \<const0>\;
  up_tx_rdata_8(12) <= \<const0>\;
  up_tx_rdata_8(11) <= \<const0>\;
  up_tx_rdata_8(10) <= \<const0>\;
  up_tx_rdata_8(9) <= \<const0>\;
  up_tx_rdata_8(8) <= \<const0>\;
  up_tx_rdata_8(7) <= \<const0>\;
  up_tx_rdata_8(6) <= \<const0>\;
  up_tx_rdata_8(5) <= \<const0>\;
  up_tx_rdata_8(4) <= \<const0>\;
  up_tx_rdata_8(3) <= \<const0>\;
  up_tx_rdata_8(2) <= \<const0>\;
  up_tx_rdata_8(1) <= \<const0>\;
  up_tx_rdata_8(0) <= \<const0>\;
  up_tx_rdata_9(15) <= \<const0>\;
  up_tx_rdata_9(14) <= \<const0>\;
  up_tx_rdata_9(13) <= \<const0>\;
  up_tx_rdata_9(12) <= \<const0>\;
  up_tx_rdata_9(11) <= \<const0>\;
  up_tx_rdata_9(10) <= \<const0>\;
  up_tx_rdata_9(9) <= \<const0>\;
  up_tx_rdata_9(8) <= \<const0>\;
  up_tx_rdata_9(7) <= \<const0>\;
  up_tx_rdata_9(6) <= \<const0>\;
  up_tx_rdata_9(5) <= \<const0>\;
  up_tx_rdata_9(4) <= \<const0>\;
  up_tx_rdata_9(3) <= \<const0>\;
  up_tx_rdata_9(2) <= \<const0>\;
  up_tx_rdata_9(1) <= \<const0>\;
  up_tx_rdata_9(0) <= \<const0>\;
  up_tx_ready_10 <= \<const0>\;
  up_tx_ready_11 <= \<const0>\;
  up_tx_ready_12 <= \<const0>\;
  up_tx_ready_13 <= \<const0>\;
  up_tx_ready_14 <= \<const0>\;
  up_tx_ready_15 <= \<const0>\;
  up_tx_ready_4 <= \<const0>\;
  up_tx_ready_5 <= \<const0>\;
  up_tx_ready_6 <= \<const0>\;
  up_tx_ready_7 <= \<const0>\;
  up_tx_ready_8 <= \<const0>\;
  up_tx_ready_9 <= \<const0>\;
  up_tx_rst_done_10 <= \<const0>\;
  up_tx_rst_done_11 <= \<const0>\;
  up_tx_rst_done_12 <= \<const0>\;
  up_tx_rst_done_13 <= \<const0>\;
  up_tx_rst_done_14 <= \<const0>\;
  up_tx_rst_done_15 <= \<const0>\;
  up_tx_rst_done_4 <= \<const0>\;
  up_tx_rst_done_5 <= \<const0>\;
  up_tx_rst_done_6 <= \<const0>\;
  up_tx_rst_done_7 <= \<const0>\;
  up_tx_rst_done_8 <= \<const0>\;
  up_tx_rst_done_9 <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
i_xch_0: entity work.\util_adxcvr_0_util_adxcvr_xch__xdcDup__1\
     port map (
      cpll_ref_clk_0 => cpll_ref_clk_0,
      qpll2ch_clk => qpll2ch_clk_0,
      qpll2ch_locked => qpll2ch_locked_0,
      qpll2ch_ref_clk => qpll2ch_ref_clk_0,
      rx_0_n => rx_0_n,
      rx_0_p => rx_0_p,
      rx_calign_0 => rx_calign_0,
      rx_charisk_0(3 downto 0) => rx_charisk_0(3 downto 0),
      rx_clk_0 => rx_clk_0,
      rx_data_0(31 downto 0) => rx_data_0(31 downto 0),
      rx_disperr_0(3 downto 0) => rx_disperr_0(3 downto 0),
      rx_notintable_0(3 downto 0) => rx_notintable_0(3 downto 0),
      rx_out_clk_0 => rx_out_clk_0,
      tx_0_n => tx_0_n,
      tx_0_p => tx_0_p,
      tx_charisk_0(3 downto 0) => tx_charisk_0(3 downto 0),
      tx_clk_0 => tx_clk_0,
      tx_data_0(31 downto 0) => tx_data_0(31 downto 0),
      tx_out_clk_0 => tx_out_clk_0,
      up_clk => up_clk,
      up_cpll_rst_0 => up_cpll_rst_0,
      up_es_addr_0(8 downto 0) => up_es_addr_0(8 downto 0),
      up_es_enb_0 => up_es_enb_0,
      up_es_rdata_0(15 downto 0) => up_es_rdata_0(15 downto 0),
      up_es_ready_0 => up_es_ready_0,
      up_es_wdata_0(15 downto 0) => up_es_wdata_0(15 downto 0),
      up_es_wr_0 => up_es_wr_0,
      up_rx_addr_0(8 downto 0) => up_rx_addr_0(8 downto 0),
      up_rx_enb_0 => up_rx_enb_0,
      up_rx_lpm_dfe_n_0 => up_rx_lpm_dfe_n_0,
      up_rx_out_clk_sel_0(2 downto 0) => up_rx_out_clk_sel_0(2 downto 0),
      up_rx_pll_locked_0 => up_rx_pll_locked_0,
      up_rx_rate_0(2 downto 0) => up_rx_rate_0(2 downto 0),
      up_rx_rdata_0(15 downto 0) => up_rx_rdata_0(15 downto 0),
      up_rx_ready_0 => up_rx_ready_0,
      up_rx_rst_0 => up_rx_rst_0,
      up_rx_rst_done_0 => up_rx_rst_done_0,
      up_rx_sys_clk_sel_0(1 downto 0) => up_rx_sys_clk_sel_0(1 downto 0),
      up_rx_user_ready_0 => up_rx_user_ready_0,
      up_rx_wdata_0(15 downto 0) => up_rx_wdata_0(15 downto 0),
      up_rx_wr_0 => up_rx_wr_0,
      up_tx_addr_0(8 downto 0) => up_tx_addr_0(8 downto 0),
      up_tx_diffctrl_0(3 downto 0) => up_tx_diffctrl_0(3 downto 0),
      up_tx_enb_0 => up_tx_enb_0,
      up_tx_out_clk_sel_0(2 downto 0) => up_tx_out_clk_sel_0(2 downto 0),
      up_tx_pll_locked_0 => up_tx_pll_locked_0,
      up_tx_postcursor_0(4 downto 0) => up_tx_postcursor_0(4 downto 0),
      up_tx_precursor_0(4 downto 0) => up_tx_precursor_0(4 downto 0),
      up_tx_rate_0(2 downto 0) => up_tx_rate_0(2 downto 0),
      up_tx_rdata_0(15 downto 0) => up_tx_rdata_0(15 downto 0),
      up_tx_ready_0 => up_tx_ready_0,
      up_tx_rst_0 => up_tx_rst_0,
      up_tx_rst_done_0 => up_tx_rst_done_0,
      up_tx_sys_clk_sel_0(1 downto 0) => up_tx_sys_clk_sel_0(1 downto 0),
      up_tx_user_ready_0 => up_tx_user_ready_0,
      up_tx_wdata_0(15 downto 0) => up_tx_wdata_0(15 downto 0),
      up_tx_wr_0 => up_tx_wr_0,
      up_wr_int_reg_0 => i_xch_3_n_49
    );
i_xch_1: entity work.\util_adxcvr_0_util_adxcvr_xch__xdcDup__2\
     port map (
      cpll_ref_clk_1 => cpll_ref_clk_1,
      qpll2ch_clk => qpll2ch_clk_0,
      qpll2ch_locked => qpll2ch_locked_0,
      qpll2ch_ref_clk => qpll2ch_ref_clk_0,
      rx_1_n => rx_1_n,
      rx_1_p => rx_1_p,
      rx_calign_1 => rx_calign_1,
      rx_charisk_1(3 downto 0) => rx_charisk_1(3 downto 0),
      rx_clk_1 => rx_clk_1,
      rx_data_1(31 downto 0) => rx_data_1(31 downto 0),
      rx_disperr_1(3 downto 0) => rx_disperr_1(3 downto 0),
      rx_notintable_1(3 downto 0) => rx_notintable_1(3 downto 0),
      rx_out_clk_1 => rx_out_clk_1,
      tx_1_n => tx_1_n,
      tx_1_p => tx_1_p,
      tx_charisk_1(3 downto 0) => tx_charisk_1(3 downto 0),
      tx_clk_1 => tx_clk_1,
      tx_data_1(31 downto 0) => tx_data_1(31 downto 0),
      tx_out_clk_1 => tx_out_clk_1,
      up_clk => up_clk,
      up_cpll_rst_1 => up_cpll_rst_1,
      up_enb_int_reg_0 => i_xch_3_n_49,
      up_es_addr_1(8 downto 0) => up_es_addr_1(8 downto 0),
      up_es_enb_1 => up_es_enb_1,
      up_es_rdata_1(15 downto 0) => up_es_rdata_1(15 downto 0),
      up_es_ready_1 => up_es_ready_1,
      up_es_wdata_1(15 downto 0) => up_es_wdata_1(15 downto 0),
      up_es_wr_1 => up_es_wr_1,
      up_rx_addr_1(8 downto 0) => up_rx_addr_1(8 downto 0),
      up_rx_enb_1 => up_rx_enb_1,
      up_rx_lpm_dfe_n_1 => up_rx_lpm_dfe_n_1,
      up_rx_out_clk_sel_1(2 downto 0) => up_rx_out_clk_sel_1(2 downto 0),
      up_rx_pll_locked_1 => up_rx_pll_locked_1,
      up_rx_rate_1(2 downto 0) => up_rx_rate_1(2 downto 0),
      up_rx_rdata_1(15 downto 0) => up_rx_rdata_1(15 downto 0),
      up_rx_ready_1 => up_rx_ready_1,
      up_rx_rst_1 => up_rx_rst_1,
      up_rx_rst_done_1 => up_rx_rst_done_1,
      up_rx_sys_clk_sel_1(1 downto 0) => up_rx_sys_clk_sel_1(1 downto 0),
      up_rx_user_ready_1 => up_rx_user_ready_1,
      up_rx_wdata_1(15 downto 0) => up_rx_wdata_1(15 downto 0),
      up_rx_wr_1 => up_rx_wr_1,
      up_tx_addr_1(8 downto 0) => up_tx_addr_1(8 downto 0),
      up_tx_diffctrl_1(3 downto 0) => up_tx_diffctrl_1(3 downto 0),
      up_tx_enb_1 => up_tx_enb_1,
      up_tx_out_clk_sel_1(2 downto 0) => up_tx_out_clk_sel_1(2 downto 0),
      up_tx_pll_locked_1 => up_tx_pll_locked_1,
      up_tx_postcursor_1(4 downto 0) => up_tx_postcursor_1(4 downto 0),
      up_tx_precursor_1(4 downto 0) => up_tx_precursor_1(4 downto 0),
      up_tx_rate_1(2 downto 0) => up_tx_rate_1(2 downto 0),
      up_tx_rdata_1(15 downto 0) => up_tx_rdata_1(15 downto 0),
      up_tx_ready_1 => up_tx_ready_1,
      up_tx_rst_1 => up_tx_rst_1,
      up_tx_rst_done_1 => up_tx_rst_done_1,
      up_tx_sys_clk_sel_1(1 downto 0) => up_tx_sys_clk_sel_1(1 downto 0),
      up_tx_user_ready_1 => up_tx_user_ready_1,
      up_tx_wdata_1(15 downto 0) => up_tx_wdata_1(15 downto 0),
      up_tx_wr_1 => up_tx_wr_1
    );
i_xch_2: entity work.\util_adxcvr_0_util_adxcvr_xch__xdcDup__3\
     port map (
      cpll_ref_clk_2 => cpll_ref_clk_2,
      qpll2ch_clk => qpll2ch_clk_0,
      qpll2ch_locked => qpll2ch_locked_0,
      qpll2ch_ref_clk => qpll2ch_ref_clk_0,
      rx_2_n => rx_2_n,
      rx_2_p => rx_2_p,
      rx_calign_2 => rx_calign_2,
      rx_charisk_2(3 downto 0) => rx_charisk_2(3 downto 0),
      rx_clk_2 => rx_clk_2,
      rx_data_2(31 downto 0) => rx_data_2(31 downto 0),
      rx_disperr_2(3 downto 0) => rx_disperr_2(3 downto 0),
      rx_notintable_2(3 downto 0) => rx_notintable_2(3 downto 0),
      rx_out_clk_2 => rx_out_clk_2,
      tx_2_n => tx_2_n,
      tx_2_p => tx_2_p,
      tx_charisk_2(3 downto 0) => tx_charisk_2(3 downto 0),
      tx_clk_2 => tx_clk_2,
      tx_data_2(31 downto 0) => tx_data_2(31 downto 0),
      tx_out_clk_2 => tx_out_clk_2,
      up_clk => up_clk,
      up_cpll_rst_2 => up_cpll_rst_2,
      up_es_addr_2(8 downto 0) => up_es_addr_2(8 downto 0),
      up_es_enb_2 => up_es_enb_2,
      up_es_rdata_2(15 downto 0) => up_es_rdata_2(15 downto 0),
      up_es_ready_2 => up_es_ready_2,
      up_es_wdata_2(15 downto 0) => up_es_wdata_2(15 downto 0),
      up_es_wr_2 => up_es_wr_2,
      up_rx_addr_2(8 downto 0) => up_rx_addr_2(8 downto 0),
      up_rx_enb_2 => up_rx_enb_2,
      up_rx_lpm_dfe_n_2 => up_rx_lpm_dfe_n_2,
      up_rx_out_clk_sel_2(2 downto 0) => up_rx_out_clk_sel_2(2 downto 0),
      up_rx_pll_locked_2 => up_rx_pll_locked_2,
      up_rx_rate_2(2 downto 0) => up_rx_rate_2(2 downto 0),
      up_rx_rdata_2(15 downto 0) => up_rx_rdata_2(15 downto 0),
      up_rx_ready_2 => up_rx_ready_2,
      up_rx_rst_2 => up_rx_rst_2,
      up_rx_rst_done_2 => up_rx_rst_done_2,
      up_rx_sys_clk_sel_2(1 downto 0) => up_rx_sys_clk_sel_2(1 downto 0),
      up_rx_user_ready_2 => up_rx_user_ready_2,
      up_rx_wdata_2(15 downto 0) => up_rx_wdata_2(15 downto 0),
      up_rx_wr_2 => up_rx_wr_2,
      up_tx_addr_2(8 downto 0) => up_tx_addr_2(8 downto 0),
      up_tx_diffctrl_2(3 downto 0) => up_tx_diffctrl_2(3 downto 0),
      up_tx_enb_2 => up_tx_enb_2,
      up_tx_out_clk_sel_2(2 downto 0) => up_tx_out_clk_sel_2(2 downto 0),
      up_tx_pll_locked_2 => up_tx_pll_locked_2,
      up_tx_postcursor_2(4 downto 0) => up_tx_postcursor_2(4 downto 0),
      up_tx_precursor_2(4 downto 0) => up_tx_precursor_2(4 downto 0),
      up_tx_rate_2(2 downto 0) => up_tx_rate_2(2 downto 0),
      up_tx_rdata_2(15 downto 0) => up_tx_rdata_2(15 downto 0),
      up_tx_ready_2 => up_tx_ready_2,
      up_tx_rst_2 => up_tx_rst_2,
      up_tx_rst_done_2 => up_tx_rst_done_2,
      up_tx_sys_clk_sel_2(1 downto 0) => up_tx_sys_clk_sel_2(1 downto 0),
      up_tx_user_ready_2 => up_tx_user_ready_2,
      up_tx_wdata_2(15 downto 0) => up_tx_wdata_2(15 downto 0),
      up_tx_wr_2 => up_tx_wr_2,
      up_wr_int_reg_0 => i_xch_3_n_49
    );
i_xch_3: entity work.util_adxcvr_0_util_adxcvr_xch
     port map (
      cpll_ref_clk_3 => cpll_ref_clk_3,
      qpll2ch_clk => qpll2ch_clk_0,
      qpll2ch_locked => qpll2ch_locked_0,
      qpll2ch_ref_clk => qpll2ch_ref_clk_0,
      rx_3_n => rx_3_n,
      rx_3_p => rx_3_p,
      rx_calign_3 => rx_calign_3,
      rx_charisk_3(3 downto 0) => rx_charisk_3(3 downto 0),
      rx_clk_3 => rx_clk_3,
      rx_data_3(31 downto 0) => rx_data_3(31 downto 0),
      rx_disperr_3(3 downto 0) => rx_disperr_3(3 downto 0),
      rx_notintable_3(3 downto 0) => rx_notintable_3(3 downto 0),
      rx_out_clk_3 => rx_out_clk_3,
      tx_3_n => tx_3_n,
      tx_3_p => tx_3_p,
      tx_charisk_3(3 downto 0) => tx_charisk_3(3 downto 0),
      tx_clk_3 => tx_clk_3,
      tx_data_3(31 downto 0) => tx_data_3(31 downto 0),
      tx_out_clk_3 => tx_out_clk_3,
      up_clk => up_clk,
      up_cpll_rst_3 => up_cpll_rst_3,
      up_es_addr_3(8 downto 0) => up_es_addr_3(8 downto 0),
      up_es_enb_3 => up_es_enb_3,
      up_es_rdata_3(15 downto 0) => up_es_rdata_3(15 downto 0),
      up_es_ready_3 => up_es_ready_3,
      up_es_wdata_3(15 downto 0) => up_es_wdata_3(15 downto 0),
      up_es_wr_3 => up_es_wr_3,
      up_rstn => up_rstn,
      up_rstn_0 => i_xch_3_n_49,
      up_rx_addr_3(8 downto 0) => up_rx_addr_3(8 downto 0),
      up_rx_enb_3 => up_rx_enb_3,
      up_rx_lpm_dfe_n_3 => up_rx_lpm_dfe_n_3,
      up_rx_out_clk_sel_3(2 downto 0) => up_rx_out_clk_sel_3(2 downto 0),
      up_rx_pll_locked_3 => up_rx_pll_locked_3,
      up_rx_rate_3(2 downto 0) => up_rx_rate_3(2 downto 0),
      up_rx_rdata_3(15 downto 0) => up_rx_rdata_3(15 downto 0),
      up_rx_ready_3 => up_rx_ready_3,
      up_rx_rst_3 => up_rx_rst_3,
      up_rx_rst_done_3 => up_rx_rst_done_3,
      up_rx_sys_clk_sel_3(1 downto 0) => up_rx_sys_clk_sel_3(1 downto 0),
      up_rx_user_ready_3 => up_rx_user_ready_3,
      up_rx_wdata_3(15 downto 0) => up_rx_wdata_3(15 downto 0),
      up_rx_wr_3 => up_rx_wr_3,
      up_tx_addr_3(8 downto 0) => up_tx_addr_3(8 downto 0),
      up_tx_diffctrl_3(3 downto 0) => up_tx_diffctrl_3(3 downto 0),
      up_tx_enb_3 => up_tx_enb_3,
      up_tx_out_clk_sel_3(2 downto 0) => up_tx_out_clk_sel_3(2 downto 0),
      up_tx_pll_locked_3 => up_tx_pll_locked_3,
      up_tx_postcursor_3(4 downto 0) => up_tx_postcursor_3(4 downto 0),
      up_tx_precursor_3(4 downto 0) => up_tx_precursor_3(4 downto 0),
      up_tx_rate_3(2 downto 0) => up_tx_rate_3(2 downto 0),
      up_tx_rdata_3(15 downto 0) => up_tx_rdata_3(15 downto 0),
      up_tx_ready_3 => up_tx_ready_3,
      up_tx_rst_3 => up_tx_rst_3,
      up_tx_rst_done_3 => up_tx_rst_done_3,
      up_tx_sys_clk_sel_3(1 downto 0) => up_tx_sys_clk_sel_3(1 downto 0),
      up_tx_user_ready_3 => up_tx_user_ready_3,
      up_tx_wdata_3(15 downto 0) => up_tx_wdata_3(15 downto 0),
      up_tx_wr_3 => up_tx_wr_3
    );
i_xcm_0: entity work.util_adxcvr_0_util_adxcvr_xcm
     port map (
      qpll2ch_clk => qpll2ch_clk_0,
      qpll2ch_locked => qpll2ch_locked_0,
      qpll2ch_ref_clk => qpll2ch_ref_clk_0,
      qpll_ref_clk_0 => qpll_ref_clk_0,
      up_clk => up_clk,
      up_cm_addr_0(7 downto 0) => up_cm_addr_0(7 downto 0),
      up_cm_enb_0 => up_cm_enb_0,
      up_cm_rdata_0(15 downto 0) => up_cm_rdata_0(15 downto 0),
      up_cm_ready_0 => up_cm_ready_0,
      up_cm_wdata_0(15 downto 0) => up_cm_wdata_0(15 downto 0),
      up_cm_wr_0 => up_cm_wr_0,
      up_qpll_rst_0 => up_qpll_rst_0,
      \up_rdata_int_reg[15]_0\ => i_xch_3_n_49
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity util_adxcvr_0 is
  port (
    up_rstn : in STD_LOGIC;
    up_clk : in STD_LOGIC;
    qpll_ref_clk_0 : in STD_LOGIC;
    up_qpll_rst_0 : in STD_LOGIC;
    cpll_ref_clk_0 : in STD_LOGIC;
    up_cpll_rst_0 : in STD_LOGIC;
    rx_0_p : in STD_LOGIC;
    rx_0_n : in STD_LOGIC;
    rx_out_clk_0 : out STD_LOGIC;
    rx_clk_0 : in STD_LOGIC;
    rx_charisk_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_data_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_calign_0 : in STD_LOGIC;
    tx_0_p : out STD_LOGIC;
    tx_0_n : out STD_LOGIC;
    tx_out_clk_0 : out STD_LOGIC;
    tx_clk_0 : in STD_LOGIC;
    tx_charisk_0 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tx_data_0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    up_cm_enb_0 : in STD_LOGIC;
    up_cm_addr_0 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_cm_wr_0 : in STD_LOGIC;
    up_cm_wdata_0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_cm_rdata_0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_cm_ready_0 : out STD_LOGIC;
    up_es_enb_0 : in STD_LOGIC;
    up_es_addr_0 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_es_wr_0 : in STD_LOGIC;
    up_es_wdata_0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_rdata_0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_ready_0 : out STD_LOGIC;
    up_es_reset_0 : in STD_LOGIC;
    up_rx_pll_locked_0 : out STD_LOGIC;
    up_rx_rst_0 : in STD_LOGIC;
    up_rx_user_ready_0 : in STD_LOGIC;
    up_rx_rst_done_0 : out STD_LOGIC;
    up_rx_lpm_dfe_n_0 : in STD_LOGIC;
    up_rx_rate_0 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_sys_clk_sel_0 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_0 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_enb_0 : in STD_LOGIC;
    up_rx_addr_0 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_rx_wr_0 : in STD_LOGIC;
    up_rx_wdata_0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_ready_0 : out STD_LOGIC;
    up_tx_pll_locked_0 : out STD_LOGIC;
    up_tx_rst_0 : in STD_LOGIC;
    up_tx_user_ready_0 : in STD_LOGIC;
    up_tx_rst_done_0 : out STD_LOGIC;
    up_tx_lpm_dfe_n_0 : in STD_LOGIC;
    up_tx_rate_0 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_sys_clk_sel_0 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_out_clk_sel_0 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_0 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_postcursor_0 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_0 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_enb_0 : in STD_LOGIC;
    up_tx_addr_0 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_tx_wr_0 : in STD_LOGIC;
    up_tx_wdata_0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_ready_0 : out STD_LOGIC;
    cpll_ref_clk_1 : in STD_LOGIC;
    up_cpll_rst_1 : in STD_LOGIC;
    rx_1_p : in STD_LOGIC;
    rx_1_n : in STD_LOGIC;
    rx_out_clk_1 : out STD_LOGIC;
    rx_clk_1 : in STD_LOGIC;
    rx_charisk_1 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_1 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_1 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_data_1 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_calign_1 : in STD_LOGIC;
    tx_1_p : out STD_LOGIC;
    tx_1_n : out STD_LOGIC;
    tx_out_clk_1 : out STD_LOGIC;
    tx_clk_1 : in STD_LOGIC;
    tx_charisk_1 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tx_data_1 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    up_es_enb_1 : in STD_LOGIC;
    up_es_addr_1 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_es_wr_1 : in STD_LOGIC;
    up_es_wdata_1 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_rdata_1 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_ready_1 : out STD_LOGIC;
    up_es_reset_1 : in STD_LOGIC;
    up_rx_pll_locked_1 : out STD_LOGIC;
    up_rx_rst_1 : in STD_LOGIC;
    up_rx_user_ready_1 : in STD_LOGIC;
    up_rx_rst_done_1 : out STD_LOGIC;
    up_rx_lpm_dfe_n_1 : in STD_LOGIC;
    up_rx_rate_1 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_sys_clk_sel_1 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_1 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_enb_1 : in STD_LOGIC;
    up_rx_addr_1 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_rx_wr_1 : in STD_LOGIC;
    up_rx_wdata_1 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_1 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_ready_1 : out STD_LOGIC;
    up_tx_pll_locked_1 : out STD_LOGIC;
    up_tx_rst_1 : in STD_LOGIC;
    up_tx_user_ready_1 : in STD_LOGIC;
    up_tx_rst_done_1 : out STD_LOGIC;
    up_tx_lpm_dfe_n_1 : in STD_LOGIC;
    up_tx_rate_1 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_sys_clk_sel_1 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_out_clk_sel_1 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_1 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_postcursor_1 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_1 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_enb_1 : in STD_LOGIC;
    up_tx_addr_1 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_tx_wr_1 : in STD_LOGIC;
    up_tx_wdata_1 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_1 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_ready_1 : out STD_LOGIC;
    cpll_ref_clk_2 : in STD_LOGIC;
    up_cpll_rst_2 : in STD_LOGIC;
    rx_2_p : in STD_LOGIC;
    rx_2_n : in STD_LOGIC;
    rx_out_clk_2 : out STD_LOGIC;
    rx_clk_2 : in STD_LOGIC;
    rx_charisk_2 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_2 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_2 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_data_2 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_calign_2 : in STD_LOGIC;
    tx_2_p : out STD_LOGIC;
    tx_2_n : out STD_LOGIC;
    tx_out_clk_2 : out STD_LOGIC;
    tx_clk_2 : in STD_LOGIC;
    tx_charisk_2 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tx_data_2 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    up_es_enb_2 : in STD_LOGIC;
    up_es_addr_2 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_es_wr_2 : in STD_LOGIC;
    up_es_wdata_2 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_rdata_2 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_ready_2 : out STD_LOGIC;
    up_es_reset_2 : in STD_LOGIC;
    up_rx_pll_locked_2 : out STD_LOGIC;
    up_rx_rst_2 : in STD_LOGIC;
    up_rx_user_ready_2 : in STD_LOGIC;
    up_rx_rst_done_2 : out STD_LOGIC;
    up_rx_lpm_dfe_n_2 : in STD_LOGIC;
    up_rx_rate_2 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_sys_clk_sel_2 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_2 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_enb_2 : in STD_LOGIC;
    up_rx_addr_2 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_rx_wr_2 : in STD_LOGIC;
    up_rx_wdata_2 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_2 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_ready_2 : out STD_LOGIC;
    up_tx_pll_locked_2 : out STD_LOGIC;
    up_tx_rst_2 : in STD_LOGIC;
    up_tx_user_ready_2 : in STD_LOGIC;
    up_tx_rst_done_2 : out STD_LOGIC;
    up_tx_lpm_dfe_n_2 : in STD_LOGIC;
    up_tx_rate_2 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_sys_clk_sel_2 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_out_clk_sel_2 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_2 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_postcursor_2 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_2 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_enb_2 : in STD_LOGIC;
    up_tx_addr_2 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_tx_wr_2 : in STD_LOGIC;
    up_tx_wdata_2 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_2 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_ready_2 : out STD_LOGIC;
    cpll_ref_clk_3 : in STD_LOGIC;
    up_cpll_rst_3 : in STD_LOGIC;
    rx_3_p : in STD_LOGIC;
    rx_3_n : in STD_LOGIC;
    rx_out_clk_3 : out STD_LOGIC;
    rx_clk_3 : in STD_LOGIC;
    rx_charisk_3 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_disperr_3 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_notintable_3 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_data_3 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rx_calign_3 : in STD_LOGIC;
    tx_3_p : out STD_LOGIC;
    tx_3_n : out STD_LOGIC;
    tx_out_clk_3 : out STD_LOGIC;
    tx_clk_3 : in STD_LOGIC;
    tx_charisk_3 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tx_data_3 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    up_es_enb_3 : in STD_LOGIC;
    up_es_addr_3 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_es_wr_3 : in STD_LOGIC;
    up_es_wdata_3 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_rdata_3 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_es_ready_3 : out STD_LOGIC;
    up_es_reset_3 : in STD_LOGIC;
    up_rx_pll_locked_3 : out STD_LOGIC;
    up_rx_rst_3 : in STD_LOGIC;
    up_rx_user_ready_3 : in STD_LOGIC;
    up_rx_rst_done_3 : out STD_LOGIC;
    up_rx_lpm_dfe_n_3 : in STD_LOGIC;
    up_rx_rate_3 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_sys_clk_sel_3 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_rx_out_clk_sel_3 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_rx_enb_3 : in STD_LOGIC;
    up_rx_addr_3 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_rx_wr_3 : in STD_LOGIC;
    up_rx_wdata_3 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_rdata_3 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_rx_ready_3 : out STD_LOGIC;
    up_tx_pll_locked_3 : out STD_LOGIC;
    up_tx_rst_3 : in STD_LOGIC;
    up_tx_user_ready_3 : in STD_LOGIC;
    up_tx_rst_done_3 : out STD_LOGIC;
    up_tx_lpm_dfe_n_3 : in STD_LOGIC;
    up_tx_rate_3 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_sys_clk_sel_3 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    up_tx_out_clk_sel_3 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    up_tx_diffctrl_3 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_postcursor_3 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_precursor_3 : in STD_LOGIC_VECTOR ( 4 downto 0 );
    up_tx_enb_3 : in STD_LOGIC;
    up_tx_addr_3 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    up_tx_wr_3 : in STD_LOGIC;
    up_tx_wdata_3 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_rdata_3 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    up_tx_ready_3 : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of util_adxcvr_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of util_adxcvr_0 : entity is "util_adxcvr_0,util_adxcvr,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of util_adxcvr_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of util_adxcvr_0 : entity is "package_project";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of util_adxcvr_0 : entity is "util_adxcvr,Vivado 2019.2";
end util_adxcvr_0;

architecture STRUCTURE of util_adxcvr_0 is
  signal NLW_inst_rx_out_clk_10_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_rx_out_clk_11_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_rx_out_clk_12_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_rx_out_clk_13_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_rx_out_clk_14_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_rx_out_clk_15_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_rx_out_clk_4_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_rx_out_clk_5_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_rx_out_clk_6_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_rx_out_clk_7_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_rx_out_clk_8_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_rx_out_clk_9_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_10_n_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_10_p_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_11_n_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_11_p_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_12_n_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_12_p_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_13_n_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_13_p_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_14_n_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_14_p_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_15_n_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_15_p_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_4_n_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_4_p_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_5_n_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_5_p_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_6_n_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_6_p_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_7_n_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_7_p_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_8_n_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_8_p_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_9_n_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_9_p_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_out_clk_10_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_out_clk_11_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_out_clk_12_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_out_clk_13_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_out_clk_14_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_out_clk_15_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_out_clk_4_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_out_clk_5_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_out_clk_6_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_out_clk_7_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_out_clk_8_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_tx_out_clk_9_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_cm_ready_12_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_cm_ready_4_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_cm_ready_8_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_es_ready_10_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_es_ready_11_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_es_ready_12_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_es_ready_13_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_es_ready_14_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_es_ready_15_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_es_ready_4_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_es_ready_5_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_es_ready_6_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_es_ready_7_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_es_ready_8_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_es_ready_9_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_pll_locked_10_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_pll_locked_11_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_pll_locked_12_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_pll_locked_13_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_pll_locked_14_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_pll_locked_15_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_pll_locked_4_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_pll_locked_5_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_pll_locked_6_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_pll_locked_7_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_pll_locked_8_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_pll_locked_9_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_ready_10_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_ready_11_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_ready_12_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_ready_13_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_ready_14_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_ready_15_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_ready_4_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_ready_5_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_ready_6_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_ready_7_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_ready_8_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_ready_9_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_rst_done_10_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_rst_done_11_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_rst_done_12_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_rst_done_13_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_rst_done_14_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_rst_done_15_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_rst_done_4_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_rst_done_5_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_rst_done_6_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_rst_done_7_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_rst_done_8_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_rx_rst_done_9_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_pll_locked_10_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_pll_locked_11_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_pll_locked_12_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_pll_locked_13_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_pll_locked_14_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_pll_locked_15_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_pll_locked_4_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_pll_locked_5_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_pll_locked_6_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_pll_locked_7_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_pll_locked_8_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_pll_locked_9_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_ready_10_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_ready_11_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_ready_12_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_ready_13_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_ready_14_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_ready_15_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_ready_4_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_ready_5_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_ready_6_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_ready_7_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_ready_8_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_ready_9_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_rst_done_10_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_rst_done_11_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_rst_done_12_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_rst_done_13_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_rst_done_14_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_rst_done_15_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_rst_done_4_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_rst_done_5_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_rst_done_6_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_rst_done_7_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_rst_done_8_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_up_tx_rst_done_9_UNCONNECTED : STD_LOGIC;
  signal NLW_inst_rx_charisk_10_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_charisk_11_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_charisk_12_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_charisk_13_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_charisk_14_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_charisk_15_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_charisk_4_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_charisk_5_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_charisk_6_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_charisk_7_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_charisk_8_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_charisk_9_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_data_10_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_inst_rx_data_11_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_inst_rx_data_12_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_inst_rx_data_13_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_inst_rx_data_14_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_inst_rx_data_15_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_inst_rx_data_4_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_inst_rx_data_5_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_inst_rx_data_6_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_inst_rx_data_7_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_inst_rx_data_8_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_inst_rx_data_9_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_inst_rx_disperr_10_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_disperr_11_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_disperr_12_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_disperr_13_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_disperr_14_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_disperr_15_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_disperr_4_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_disperr_5_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_disperr_6_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_disperr_7_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_disperr_8_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_disperr_9_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_notintable_10_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_notintable_11_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_notintable_12_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_notintable_13_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_notintable_14_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_notintable_15_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_notintable_4_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_notintable_5_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_notintable_6_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_notintable_7_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_notintable_8_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_rx_notintable_9_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_inst_up_cm_rdata_12_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_cm_rdata_4_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_cm_rdata_8_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_es_rdata_10_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_es_rdata_11_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_es_rdata_12_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_es_rdata_13_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_es_rdata_14_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_es_rdata_15_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_es_rdata_4_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_es_rdata_5_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_es_rdata_6_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_es_rdata_7_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_es_rdata_8_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_es_rdata_9_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_rx_rdata_10_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_rx_rdata_11_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_rx_rdata_12_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_rx_rdata_13_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_rx_rdata_14_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_rx_rdata_15_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_rx_rdata_4_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_rx_rdata_5_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_rx_rdata_6_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_rx_rdata_7_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_rx_rdata_8_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_rx_rdata_9_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_tx_rdata_10_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_tx_rdata_11_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_tx_rdata_12_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_tx_rdata_13_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_tx_rdata_14_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_tx_rdata_15_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_tx_rdata_4_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_tx_rdata_5_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_tx_rdata_6_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_tx_rdata_7_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_tx_rdata_8_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_up_tx_rdata_9_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  attribute A_TXDIFFCTRL : string;
  attribute A_TXDIFFCTRL of inst : label is "16'b0000000000010110";
  attribute CH_HSPMUX : string;
  attribute CH_HSPMUX of inst : label is "16'b0000000000000000";
  attribute CPLL_CFG0 : string;
  attribute CPLL_CFG0 of inst : label is "16'b0000000111111010";
  attribute CPLL_CFG1 : string;
  attribute CPLL_CFG1 of inst : label is "16'b0000000000100011";
  attribute CPLL_CFG2 : string;
  attribute CPLL_CFG2 of inst : label is "16'b0000000000000010";
  attribute CPLL_CFG3 : string;
  attribute CPLL_CFG3 of inst : label is "16'b0000000000000000";
  attribute CPLL_FBDIV : integer;
  attribute CPLL_FBDIV of inst : label is 2;
  attribute CPLL_FBDIV_4_5 : integer;
  attribute CPLL_FBDIV_4_5 of inst : label is 5;
  attribute NUM_OF_LANES : integer;
  attribute NUM_OF_LANES of inst : label is 4;
  attribute POR_CFG : string;
  attribute POR_CFG of inst : label is "16'b0000000000000110";
  attribute PPF0_CFG : string;
  attribute PPF0_CFG of inst : label is "16'b0000011000000000";
  attribute PREIQ_FREQ_BST : integer;
  attribute PREIQ_FREQ_BST of inst : label is 0;
  attribute QPLL_CFG : string;
  attribute QPLL_CFG of inst : label is "27'b000011010000000000111000001";
  attribute QPLL_CFG0 : string;
  attribute QPLL_CFG0 of inst : label is "16'b0011001100011100";
  attribute QPLL_CFG1 : string;
  attribute QPLL_CFG1 of inst : label is "16'b1101000000111000";
  attribute QPLL_CFG1_G3 : string;
  attribute QPLL_CFG1_G3 of inst : label is "16'b1101000000111000";
  attribute QPLL_CFG2 : string;
  attribute QPLL_CFG2 of inst : label is "16'b0000111111000000";
  attribute QPLL_CFG2_G3 : string;
  attribute QPLL_CFG2_G3 of inst : label is "16'b0000111111000000";
  attribute QPLL_CFG3 : string;
  attribute QPLL_CFG3 of inst : label is "16'b0000000100100000";
  attribute QPLL_CFG4 : string;
  attribute QPLL_CFG4 of inst : label is "16'b0000000000000011";
  attribute QPLL_CP : string;
  attribute QPLL_CP of inst : label is "16'b0000000001111111";
  attribute QPLL_CP_G3 : string;
  attribute QPLL_CP_G3 of inst : label is "16'b0000000000011111";
  attribute QPLL_FBDIV : string;
  attribute QPLL_FBDIV of inst : label is "10'b0000110000";
  attribute QPLL_FBDIV_RATIO : integer;
  attribute QPLL_FBDIV_RATIO of inst : label is 1;
  attribute QPLL_LPF : string;
  attribute QPLL_LPF of inst : label is "16'b0000000100110111";
  attribute QPLL_REFCLK_DIV : integer;
  attribute QPLL_REFCLK_DIV of inst : label is 1;
  attribute RTX_BUF_CML_CTRL : string;
  attribute RTX_BUF_CML_CTRL of inst : label is "3'b000";
  attribute RXCDR_CFG0 : string;
  attribute RXCDR_CFG0 of inst : label is "16'b0000000000000010";
  attribute RXCDR_CFG2 : string;
  attribute RXCDR_CFG2 of inst : label is "16'b0000001001101001";
  attribute RXCDR_CFG2_GEN2 : string;
  attribute RXCDR_CFG2_GEN2 of inst : label is "10'b1001100101";
  attribute RXCDR_CFG2_GEN4 : string;
  attribute RXCDR_CFG2_GEN4 of inst : label is "16'b0000000010110100";
  attribute RXCDR_CFG3 : string;
  attribute RXCDR_CFG3 of inst : label is "16'b0000000000010010";
  attribute RXCDR_CFG3_GEN2 : string;
  attribute RXCDR_CFG3_GEN2 of inst : label is "6'b011010";
  attribute RXCDR_CFG3_GEN3 : string;
  attribute RXCDR_CFG3_GEN3 of inst : label is "16'b0000000000010010";
  attribute RXCDR_CFG3_GEN4 : string;
  attribute RXCDR_CFG3_GEN4 of inst : label is "16'b0000000000100100";
  attribute RXPI_CFG0 : string;
  attribute RXPI_CFG0 of inst : label is "16'b0000000000000000";
  attribute RXPI_CFG1 : string;
  attribute RXPI_CFG1 of inst : label is "16'b0000000000000000";
  attribute RX_CDR_CFG : string;
  attribute RX_CDR_CFG of inst : label is "73'b0000010110000000000000000001000111111111100010000010000000000000000100000";
  attribute RX_CLK25_DIV : integer;
  attribute RX_CLK25_DIV of inst : label is 20;
  attribute RX_DFE_LPM_CFG : string;
  attribute RX_DFE_LPM_CFG of inst : label is "16'b0000000100000100";
  attribute RX_LANE_INVERT : integer;
  attribute RX_LANE_INVERT of inst : label is 0;
  attribute RX_NUM_OF_LANES : integer;
  attribute RX_NUM_OF_LANES of inst : label is 4;
  attribute RX_OUT_DIV : integer;
  attribute RX_OUT_DIV of inst : label is 1;
  attribute RX_PMA_CFG : integer;
  attribute RX_PMA_CFG of inst : label is 1994880;
  attribute RX_WIDEMODE_CDR : string;
  attribute RX_WIDEMODE_CDR of inst : label is "2'b00";
  attribute RX_XMODE_SEL : string;
  attribute RX_XMODE_SEL of inst : label is "1'b1";
  attribute TXDRV_FREQBAND : integer;
  attribute TXDRV_FREQBAND of inst : label is 0;
  attribute TXFE_CFG1 : string;
  attribute TXFE_CFG1 of inst : label is "16'b0110110000000000";
  attribute TXFE_CFG2 : string;
  attribute TXFE_CFG2 of inst : label is "16'b0110110000000000";
  attribute TXFE_CFG3 : string;
  attribute TXFE_CFG3 of inst : label is "16'b0110110000000000";
  attribute TXPI_CFG : string;
  attribute TXPI_CFG of inst : label is "16'b0000000001010100";
  attribute TXPI_CFG0 : string;
  attribute TXPI_CFG0 of inst : label is "16'b0000001100000000";
  attribute TXPI_CFG1 : string;
  attribute TXPI_CFG1 of inst : label is "16'b0001000000000000";
  attribute TX_CLK25_DIV : integer;
  attribute TX_CLK25_DIV of inst : label is 20;
  attribute TX_LANE_INVERT : integer;
  attribute TX_LANE_INVERT of inst : label is 0;
  attribute TX_NUM_OF_LANES : integer;
  attribute TX_NUM_OF_LANES of inst : label is 4;
  attribute TX_OUT_DIV : integer;
  attribute TX_OUT_DIV of inst : label is 1;
  attribute TX_PI_BIASSET : string;
  attribute TX_PI_BIASSET of inst : label is "16'b0000000000000001";
  attribute XCVR_TYPE : integer;
  attribute XCVR_TYPE of inst : label is 2;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of cpll_ref_clk_0 : signal is "xilinx.com:signal:clock:1.0 cpll_ref_clk_0 CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of cpll_ref_clk_0 : signal is "XIL_INTERFACENAME cpll_ref_clk_0, ASSOCIATED_RESET up_rx_rst_0:up_tx_rst_0, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of cpll_ref_clk_1 : signal is "xilinx.com:signal:clock:1.0 cpll_ref_clk_1 CLK";
  attribute X_INTERFACE_PARAMETER of cpll_ref_clk_1 : signal is "XIL_INTERFACENAME cpll_ref_clk_1, ASSOCIATED_RESET up_rx_rst_1:up_tx_rst_1, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of cpll_ref_clk_2 : signal is "xilinx.com:signal:clock:1.0 cpll_ref_clk_2 CLK";
  attribute X_INTERFACE_PARAMETER of cpll_ref_clk_2 : signal is "XIL_INTERFACENAME cpll_ref_clk_2, ASSOCIATED_RESET up_rx_rst_2:up_tx_rst_2, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of cpll_ref_clk_3 : signal is "xilinx.com:signal:clock:1.0 cpll_ref_clk_3 CLK";
  attribute X_INTERFACE_PARAMETER of cpll_ref_clk_3 : signal is "XIL_INTERFACENAME cpll_ref_clk_3, ASSOCIATED_RESET up_rx_rst_3:up_tx_rst_3, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of qpll_ref_clk_0 : signal is "xilinx.com:signal:clock:1.0 qpll_ref_clk_0 CLK";
  attribute X_INTERFACE_PARAMETER of qpll_ref_clk_0 : signal is "XIL_INTERFACENAME qpll_ref_clk_0, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rx_clk_0 : signal is "xilinx.com:signal:clock:1.0 rx_clk_0 CLK";
  attribute X_INTERFACE_PARAMETER of rx_clk_0 : signal is "XIL_INTERFACENAME rx_clk_0, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rx_clk_1 : signal is "xilinx.com:signal:clock:1.0 rx_clk_1 CLK";
  attribute X_INTERFACE_PARAMETER of rx_clk_1 : signal is "XIL_INTERFACENAME rx_clk_1, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rx_clk_2 : signal is "xilinx.com:signal:clock:1.0 rx_clk_2 CLK";
  attribute X_INTERFACE_PARAMETER of rx_clk_2 : signal is "XIL_INTERFACENAME rx_clk_2, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rx_clk_3 : signal is "xilinx.com:signal:clock:1.0 rx_clk_3 CLK";
  attribute X_INTERFACE_PARAMETER of rx_clk_3 : signal is "XIL_INTERFACENAME rx_clk_3, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rx_out_clk_0 : signal is "xilinx.com:signal:clock:1.0 rx_out_clk_0 CLK";
  attribute X_INTERFACE_PARAMETER of rx_out_clk_0 : signal is "XIL_INTERFACENAME rx_out_clk_0, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rx_out_clk_1 : signal is "xilinx.com:signal:clock:1.0 rx_out_clk_1 CLK";
  attribute X_INTERFACE_PARAMETER of rx_out_clk_1 : signal is "XIL_INTERFACENAME rx_out_clk_1, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rx_out_clk_2 : signal is "xilinx.com:signal:clock:1.0 rx_out_clk_2 CLK";
  attribute X_INTERFACE_PARAMETER of rx_out_clk_2 : signal is "XIL_INTERFACENAME rx_out_clk_2, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rx_out_clk_3 : signal is "xilinx.com:signal:clock:1.0 rx_out_clk_3 CLK";
  attribute X_INTERFACE_PARAMETER of rx_out_clk_3 : signal is "XIL_INTERFACENAME rx_out_clk_3, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of tx_clk_0 : signal is "xilinx.com:signal:clock:1.0 tx_clk_0 CLK";
  attribute X_INTERFACE_PARAMETER of tx_clk_0 : signal is "XIL_INTERFACENAME tx_clk_0, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of tx_clk_1 : signal is "xilinx.com:signal:clock:1.0 tx_clk_1 CLK";
  attribute X_INTERFACE_PARAMETER of tx_clk_1 : signal is "XIL_INTERFACENAME tx_clk_1, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of tx_clk_2 : signal is "xilinx.com:signal:clock:1.0 tx_clk_2 CLK";
  attribute X_INTERFACE_PARAMETER of tx_clk_2 : signal is "XIL_INTERFACENAME tx_clk_2, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of tx_clk_3 : signal is "xilinx.com:signal:clock:1.0 tx_clk_3 CLK";
  attribute X_INTERFACE_PARAMETER of tx_clk_3 : signal is "XIL_INTERFACENAME tx_clk_3, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of tx_out_clk_0 : signal is "xilinx.com:signal:clock:1.0 tx_out_clk_0 CLK";
  attribute X_INTERFACE_PARAMETER of tx_out_clk_0 : signal is "XIL_INTERFACENAME tx_out_clk_0, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of tx_out_clk_1 : signal is "xilinx.com:signal:clock:1.0 tx_out_clk_1 CLK";
  attribute X_INTERFACE_PARAMETER of tx_out_clk_1 : signal is "XIL_INTERFACENAME tx_out_clk_1, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of tx_out_clk_2 : signal is "xilinx.com:signal:clock:1.0 tx_out_clk_2 CLK";
  attribute X_INTERFACE_PARAMETER of tx_out_clk_2 : signal is "XIL_INTERFACENAME tx_out_clk_2, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of tx_out_clk_3 : signal is "xilinx.com:signal:clock:1.0 tx_out_clk_3 CLK";
  attribute X_INTERFACE_PARAMETER of tx_out_clk_3 : signal is "XIL_INTERFACENAME tx_out_clk_3, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of up_clk : signal is "xilinx.com:signal:clock:1.0 up_clk CLK";
  attribute X_INTERFACE_PARAMETER of up_clk : signal is "XIL_INTERFACENAME up_clk, ASSOCIATED_RESET up_rstn, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of up_cm_enb_0 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_cm_0 enb";
  attribute X_INTERFACE_INFO of up_cm_ready_0 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_cm_0 ready";
  attribute X_INTERFACE_INFO of up_cm_wr_0 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_cm_0 wr";
  attribute X_INTERFACE_INFO of up_es_enb_0 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_0 enb";
  attribute X_INTERFACE_INFO of up_es_enb_1 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_1 enb";
  attribute X_INTERFACE_INFO of up_es_enb_2 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_2 enb";
  attribute X_INTERFACE_INFO of up_es_enb_3 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_3 enb";
  attribute X_INTERFACE_INFO of up_es_ready_0 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_0 ready";
  attribute X_INTERFACE_INFO of up_es_ready_1 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_1 ready";
  attribute X_INTERFACE_INFO of up_es_ready_2 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_2 ready";
  attribute X_INTERFACE_INFO of up_es_ready_3 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_3 ready";
  attribute X_INTERFACE_INFO of up_es_reset_0 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_0 reset";
  attribute X_INTERFACE_INFO of up_es_reset_1 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_1 reset";
  attribute X_INTERFACE_INFO of up_es_reset_2 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_2 reset";
  attribute X_INTERFACE_INFO of up_es_reset_3 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_3 reset";
  attribute X_INTERFACE_INFO of up_es_wr_0 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_0 wr";
  attribute X_INTERFACE_INFO of up_es_wr_1 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_1 wr";
  attribute X_INTERFACE_INFO of up_es_wr_2 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_2 wr";
  attribute X_INTERFACE_INFO of up_es_wr_3 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_3 wr";
  attribute X_INTERFACE_INFO of up_rstn : signal is "xilinx.com:signal:reset:1.0 up_rstn RST";
  attribute X_INTERFACE_PARAMETER of up_rstn : signal is "XIL_INTERFACENAME up_rstn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of up_rx_enb_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 enb";
  attribute X_INTERFACE_INFO of up_rx_enb_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 enb";
  attribute X_INTERFACE_INFO of up_rx_enb_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 enb";
  attribute X_INTERFACE_INFO of up_rx_enb_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 enb";
  attribute X_INTERFACE_INFO of up_rx_lpm_dfe_n_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 lpm_dfe_n";
  attribute X_INTERFACE_INFO of up_rx_lpm_dfe_n_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 lpm_dfe_n";
  attribute X_INTERFACE_INFO of up_rx_lpm_dfe_n_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 lpm_dfe_n";
  attribute X_INTERFACE_INFO of up_rx_lpm_dfe_n_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 lpm_dfe_n";
  attribute X_INTERFACE_INFO of up_rx_pll_locked_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 pll_locked";
  attribute X_INTERFACE_INFO of up_rx_pll_locked_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 pll_locked";
  attribute X_INTERFACE_INFO of up_rx_pll_locked_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 pll_locked";
  attribute X_INTERFACE_INFO of up_rx_pll_locked_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 pll_locked";
  attribute X_INTERFACE_INFO of up_rx_ready_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 ready";
  attribute X_INTERFACE_INFO of up_rx_ready_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 ready";
  attribute X_INTERFACE_INFO of up_rx_ready_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 ready";
  attribute X_INTERFACE_INFO of up_rx_ready_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 ready";
  attribute X_INTERFACE_INFO of up_rx_rst_0 : signal is "xilinx.com:signal:reset:1.0 up_rx_rst_0 RST, analog.com:interface:if_xcvr_ch:1.0 up_rx_0 rst";
  attribute X_INTERFACE_PARAMETER of up_rx_rst_0 : signal is "XIL_INTERFACENAME up_rx_rst_0, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of up_rx_rst_1 : signal is "xilinx.com:signal:reset:1.0 up_rx_rst_1 RST, analog.com:interface:if_xcvr_ch:1.0 up_rx_1 rst";
  attribute X_INTERFACE_PARAMETER of up_rx_rst_1 : signal is "XIL_INTERFACENAME up_rx_rst_1, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of up_rx_rst_2 : signal is "xilinx.com:signal:reset:1.0 up_rx_rst_2 RST, analog.com:interface:if_xcvr_ch:1.0 up_rx_2 rst";
  attribute X_INTERFACE_PARAMETER of up_rx_rst_2 : signal is "XIL_INTERFACENAME up_rx_rst_2, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of up_rx_rst_3 : signal is "xilinx.com:signal:reset:1.0 up_rx_rst_3 RST, analog.com:interface:if_xcvr_ch:1.0 up_rx_3 rst";
  attribute X_INTERFACE_PARAMETER of up_rx_rst_3 : signal is "XIL_INTERFACENAME up_rx_rst_3, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of up_rx_rst_done_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 rst_done";
  attribute X_INTERFACE_INFO of up_rx_rst_done_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 rst_done";
  attribute X_INTERFACE_INFO of up_rx_rst_done_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 rst_done";
  attribute X_INTERFACE_INFO of up_rx_rst_done_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 rst_done";
  attribute X_INTERFACE_INFO of up_rx_user_ready_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 user_ready";
  attribute X_INTERFACE_INFO of up_rx_user_ready_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 user_ready";
  attribute X_INTERFACE_INFO of up_rx_user_ready_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 user_ready";
  attribute X_INTERFACE_INFO of up_rx_user_ready_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 user_ready";
  attribute X_INTERFACE_INFO of up_rx_wr_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 wr";
  attribute X_INTERFACE_INFO of up_rx_wr_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 wr";
  attribute X_INTERFACE_INFO of up_rx_wr_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 wr";
  attribute X_INTERFACE_INFO of up_rx_wr_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 wr";
  attribute X_INTERFACE_INFO of up_tx_enb_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 enb";
  attribute X_INTERFACE_INFO of up_tx_enb_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 enb";
  attribute X_INTERFACE_INFO of up_tx_enb_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 enb";
  attribute X_INTERFACE_INFO of up_tx_enb_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 enb";
  attribute X_INTERFACE_INFO of up_tx_lpm_dfe_n_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 lpm_dfe_n";
  attribute X_INTERFACE_INFO of up_tx_lpm_dfe_n_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 lpm_dfe_n";
  attribute X_INTERFACE_INFO of up_tx_lpm_dfe_n_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 lpm_dfe_n";
  attribute X_INTERFACE_INFO of up_tx_lpm_dfe_n_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 lpm_dfe_n";
  attribute X_INTERFACE_INFO of up_tx_pll_locked_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 pll_locked";
  attribute X_INTERFACE_INFO of up_tx_pll_locked_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 pll_locked";
  attribute X_INTERFACE_INFO of up_tx_pll_locked_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 pll_locked";
  attribute X_INTERFACE_INFO of up_tx_pll_locked_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 pll_locked";
  attribute X_INTERFACE_INFO of up_tx_ready_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 ready";
  attribute X_INTERFACE_INFO of up_tx_ready_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 ready";
  attribute X_INTERFACE_INFO of up_tx_ready_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 ready";
  attribute X_INTERFACE_INFO of up_tx_ready_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 ready";
  attribute X_INTERFACE_INFO of up_tx_rst_0 : signal is "xilinx.com:signal:reset:1.0 up_tx_rst_0 RST, analog.com:interface:if_xcvr_ch:1.0 up_tx_0 rst";
  attribute X_INTERFACE_PARAMETER of up_tx_rst_0 : signal is "XIL_INTERFACENAME up_tx_rst_0, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of up_tx_rst_1 : signal is "xilinx.com:signal:reset:1.0 up_tx_rst_1 RST, analog.com:interface:if_xcvr_ch:1.0 up_tx_1 rst";
  attribute X_INTERFACE_PARAMETER of up_tx_rst_1 : signal is "XIL_INTERFACENAME up_tx_rst_1, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of up_tx_rst_2 : signal is "xilinx.com:signal:reset:1.0 up_tx_rst_2 RST, analog.com:interface:if_xcvr_ch:1.0 up_tx_2 rst";
  attribute X_INTERFACE_PARAMETER of up_tx_rst_2 : signal is "XIL_INTERFACENAME up_tx_rst_2, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of up_tx_rst_3 : signal is "xilinx.com:signal:reset:1.0 up_tx_rst_3 RST, analog.com:interface:if_xcvr_ch:1.0 up_tx_3 rst";
  attribute X_INTERFACE_PARAMETER of up_tx_rst_3 : signal is "XIL_INTERFACENAME up_tx_rst_3, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of up_tx_rst_done_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 rst_done";
  attribute X_INTERFACE_INFO of up_tx_rst_done_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 rst_done";
  attribute X_INTERFACE_INFO of up_tx_rst_done_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 rst_done";
  attribute X_INTERFACE_INFO of up_tx_rst_done_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 rst_done";
  attribute X_INTERFACE_INFO of up_tx_user_ready_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 user_ready";
  attribute X_INTERFACE_INFO of up_tx_user_ready_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 user_ready";
  attribute X_INTERFACE_INFO of up_tx_user_ready_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 user_ready";
  attribute X_INTERFACE_INFO of up_tx_user_ready_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 user_ready";
  attribute X_INTERFACE_INFO of up_tx_wr_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 wr";
  attribute X_INTERFACE_INFO of up_tx_wr_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 wr";
  attribute X_INTERFACE_INFO of up_tx_wr_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 wr";
  attribute X_INTERFACE_INFO of up_tx_wr_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 wr";
  attribute X_INTERFACE_INFO of rx_charisk_0 : signal is "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_0 rxcharisk";
  attribute X_INTERFACE_INFO of rx_charisk_1 : signal is "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_1 rxcharisk";
  attribute X_INTERFACE_INFO of rx_charisk_2 : signal is "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_2 rxcharisk";
  attribute X_INTERFACE_INFO of rx_charisk_3 : signal is "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_3 rxcharisk";
  attribute X_INTERFACE_INFO of rx_data_0 : signal is "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_0 rxdata";
  attribute X_INTERFACE_INFO of rx_data_1 : signal is "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_1 rxdata";
  attribute X_INTERFACE_INFO of rx_data_2 : signal is "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_2 rxdata";
  attribute X_INTERFACE_INFO of rx_data_3 : signal is "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_3 rxdata";
  attribute X_INTERFACE_INFO of rx_disperr_0 : signal is "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_0 rxdisperr";
  attribute X_INTERFACE_INFO of rx_disperr_1 : signal is "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_1 rxdisperr";
  attribute X_INTERFACE_INFO of rx_disperr_2 : signal is "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_2 rxdisperr";
  attribute X_INTERFACE_INFO of rx_disperr_3 : signal is "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_3 rxdisperr";
  attribute X_INTERFACE_INFO of rx_notintable_0 : signal is "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_0 rxnotintable";
  attribute X_INTERFACE_INFO of rx_notintable_1 : signal is "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_1 rxnotintable";
  attribute X_INTERFACE_INFO of rx_notintable_2 : signal is "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_2 rxnotintable";
  attribute X_INTERFACE_INFO of rx_notintable_3 : signal is "xilinx.com:display_jesd204:jesd204_rx_bus:1.0 rx_3 rxnotintable";
  attribute X_INTERFACE_INFO of tx_charisk_0 : signal is "xilinx.com:display_jesd204:jesd204_tx_bus:1.0 tx_0 txcharisk";
  attribute X_INTERFACE_INFO of tx_charisk_1 : signal is "xilinx.com:display_jesd204:jesd204_tx_bus:1.0 tx_1 txcharisk";
  attribute X_INTERFACE_INFO of tx_charisk_2 : signal is "xilinx.com:display_jesd204:jesd204_tx_bus:1.0 tx_2 txcharisk";
  attribute X_INTERFACE_INFO of tx_charisk_3 : signal is "xilinx.com:display_jesd204:jesd204_tx_bus:1.0 tx_3 txcharisk";
  attribute X_INTERFACE_INFO of tx_data_0 : signal is "xilinx.com:display_jesd204:jesd204_tx_bus:1.0 tx_0 txdata";
  attribute X_INTERFACE_INFO of tx_data_1 : signal is "xilinx.com:display_jesd204:jesd204_tx_bus:1.0 tx_1 txdata";
  attribute X_INTERFACE_INFO of tx_data_2 : signal is "xilinx.com:display_jesd204:jesd204_tx_bus:1.0 tx_2 txdata";
  attribute X_INTERFACE_INFO of tx_data_3 : signal is "xilinx.com:display_jesd204:jesd204_tx_bus:1.0 tx_3 txdata";
  attribute X_INTERFACE_INFO of up_cm_addr_0 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_cm_0 addr";
  attribute X_INTERFACE_INFO of up_cm_rdata_0 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_cm_0 rdata";
  attribute X_INTERFACE_INFO of up_cm_wdata_0 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_cm_0 wdata";
  attribute X_INTERFACE_INFO of up_es_addr_0 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_0 addr";
  attribute X_INTERFACE_INFO of up_es_addr_1 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_1 addr";
  attribute X_INTERFACE_INFO of up_es_addr_2 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_2 addr";
  attribute X_INTERFACE_INFO of up_es_addr_3 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_3 addr";
  attribute X_INTERFACE_INFO of up_es_rdata_0 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_0 rdata";
  attribute X_INTERFACE_INFO of up_es_rdata_1 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_1 rdata";
  attribute X_INTERFACE_INFO of up_es_rdata_2 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_2 rdata";
  attribute X_INTERFACE_INFO of up_es_rdata_3 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_3 rdata";
  attribute X_INTERFACE_INFO of up_es_wdata_0 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_0 wdata";
  attribute X_INTERFACE_INFO of up_es_wdata_1 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_1 wdata";
  attribute X_INTERFACE_INFO of up_es_wdata_2 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_2 wdata";
  attribute X_INTERFACE_INFO of up_es_wdata_3 : signal is "analog.com:interface:if_xcvr_cm:1.0 up_es_3 wdata";
  attribute X_INTERFACE_INFO of up_rx_addr_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 addr";
  attribute X_INTERFACE_INFO of up_rx_addr_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 addr";
  attribute X_INTERFACE_INFO of up_rx_addr_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 addr";
  attribute X_INTERFACE_INFO of up_rx_addr_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 addr";
  attribute X_INTERFACE_INFO of up_rx_out_clk_sel_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 out_clk_sel";
  attribute X_INTERFACE_INFO of up_rx_out_clk_sel_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 out_clk_sel";
  attribute X_INTERFACE_INFO of up_rx_out_clk_sel_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 out_clk_sel";
  attribute X_INTERFACE_INFO of up_rx_out_clk_sel_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 out_clk_sel";
  attribute X_INTERFACE_INFO of up_rx_rate_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 rate";
  attribute X_INTERFACE_INFO of up_rx_rate_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 rate";
  attribute X_INTERFACE_INFO of up_rx_rate_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 rate";
  attribute X_INTERFACE_INFO of up_rx_rate_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 rate";
  attribute X_INTERFACE_INFO of up_rx_rdata_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 rdata";
  attribute X_INTERFACE_INFO of up_rx_rdata_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 rdata";
  attribute X_INTERFACE_INFO of up_rx_rdata_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 rdata";
  attribute X_INTERFACE_INFO of up_rx_rdata_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 rdata";
  attribute X_INTERFACE_INFO of up_rx_sys_clk_sel_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 sys_clk_sel";
  attribute X_INTERFACE_INFO of up_rx_sys_clk_sel_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 sys_clk_sel";
  attribute X_INTERFACE_INFO of up_rx_sys_clk_sel_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 sys_clk_sel";
  attribute X_INTERFACE_INFO of up_rx_sys_clk_sel_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 sys_clk_sel";
  attribute X_INTERFACE_INFO of up_rx_wdata_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_0 wdata";
  attribute X_INTERFACE_INFO of up_rx_wdata_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_1 wdata";
  attribute X_INTERFACE_INFO of up_rx_wdata_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_2 wdata";
  attribute X_INTERFACE_INFO of up_rx_wdata_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_rx_3 wdata";
  attribute X_INTERFACE_INFO of up_tx_addr_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 addr";
  attribute X_INTERFACE_INFO of up_tx_addr_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 addr";
  attribute X_INTERFACE_INFO of up_tx_addr_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 addr";
  attribute X_INTERFACE_INFO of up_tx_addr_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 addr";
  attribute X_INTERFACE_INFO of up_tx_diffctrl_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 tx_diffctrl";
  attribute X_INTERFACE_INFO of up_tx_diffctrl_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 tx_diffctrl";
  attribute X_INTERFACE_INFO of up_tx_diffctrl_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 tx_diffctrl";
  attribute X_INTERFACE_INFO of up_tx_diffctrl_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 tx_diffctrl";
  attribute X_INTERFACE_INFO of up_tx_out_clk_sel_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 out_clk_sel";
  attribute X_INTERFACE_INFO of up_tx_out_clk_sel_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 out_clk_sel";
  attribute X_INTERFACE_INFO of up_tx_out_clk_sel_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 out_clk_sel";
  attribute X_INTERFACE_INFO of up_tx_out_clk_sel_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 out_clk_sel";
  attribute X_INTERFACE_INFO of up_tx_postcursor_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 tx_postcursor";
  attribute X_INTERFACE_INFO of up_tx_postcursor_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 tx_postcursor";
  attribute X_INTERFACE_INFO of up_tx_postcursor_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 tx_postcursor";
  attribute X_INTERFACE_INFO of up_tx_postcursor_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 tx_postcursor";
  attribute X_INTERFACE_INFO of up_tx_precursor_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 tx_precursor";
  attribute X_INTERFACE_INFO of up_tx_precursor_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 tx_precursor";
  attribute X_INTERFACE_INFO of up_tx_precursor_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 tx_precursor";
  attribute X_INTERFACE_INFO of up_tx_precursor_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 tx_precursor";
  attribute X_INTERFACE_INFO of up_tx_rate_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 rate";
  attribute X_INTERFACE_INFO of up_tx_rate_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 rate";
  attribute X_INTERFACE_INFO of up_tx_rate_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 rate";
  attribute X_INTERFACE_INFO of up_tx_rate_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 rate";
  attribute X_INTERFACE_INFO of up_tx_rdata_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 rdata";
  attribute X_INTERFACE_INFO of up_tx_rdata_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 rdata";
  attribute X_INTERFACE_INFO of up_tx_rdata_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 rdata";
  attribute X_INTERFACE_INFO of up_tx_rdata_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 rdata";
  attribute X_INTERFACE_INFO of up_tx_sys_clk_sel_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 sys_clk_sel";
  attribute X_INTERFACE_INFO of up_tx_sys_clk_sel_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 sys_clk_sel";
  attribute X_INTERFACE_INFO of up_tx_sys_clk_sel_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 sys_clk_sel";
  attribute X_INTERFACE_INFO of up_tx_sys_clk_sel_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 sys_clk_sel";
  attribute X_INTERFACE_INFO of up_tx_wdata_0 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_0 wdata";
  attribute X_INTERFACE_INFO of up_tx_wdata_1 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_1 wdata";
  attribute X_INTERFACE_INFO of up_tx_wdata_2 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_2 wdata";
  attribute X_INTERFACE_INFO of up_tx_wdata_3 : signal is "analog.com:interface:if_xcvr_ch:1.0 up_tx_3 wdata";
begin
inst: entity work.util_adxcvr_0_util_adxcvr
     port map (
      cpll_ref_clk_0 => cpll_ref_clk_0,
      cpll_ref_clk_1 => cpll_ref_clk_1,
      cpll_ref_clk_10 => '0',
      cpll_ref_clk_11 => '0',
      cpll_ref_clk_12 => '0',
      cpll_ref_clk_13 => '0',
      cpll_ref_clk_14 => '0',
      cpll_ref_clk_15 => '0',
      cpll_ref_clk_2 => cpll_ref_clk_2,
      cpll_ref_clk_3 => cpll_ref_clk_3,
      cpll_ref_clk_4 => '0',
      cpll_ref_clk_5 => '0',
      cpll_ref_clk_6 => '0',
      cpll_ref_clk_7 => '0',
      cpll_ref_clk_8 => '0',
      cpll_ref_clk_9 => '0',
      qpll_ref_clk_0 => qpll_ref_clk_0,
      qpll_ref_clk_12 => '0',
      qpll_ref_clk_4 => '0',
      qpll_ref_clk_8 => '0',
      rx_0_n => rx_0_n,
      rx_0_p => rx_0_p,
      rx_10_n => '0',
      rx_10_p => '0',
      rx_11_n => '0',
      rx_11_p => '0',
      rx_12_n => '0',
      rx_12_p => '0',
      rx_13_n => '0',
      rx_13_p => '0',
      rx_14_n => '0',
      rx_14_p => '0',
      rx_15_n => '0',
      rx_15_p => '0',
      rx_1_n => rx_1_n,
      rx_1_p => rx_1_p,
      rx_2_n => rx_2_n,
      rx_2_p => rx_2_p,
      rx_3_n => rx_3_n,
      rx_3_p => rx_3_p,
      rx_4_n => '0',
      rx_4_p => '0',
      rx_5_n => '0',
      rx_5_p => '0',
      rx_6_n => '0',
      rx_6_p => '0',
      rx_7_n => '0',
      rx_7_p => '0',
      rx_8_n => '0',
      rx_8_p => '0',
      rx_9_n => '0',
      rx_9_p => '0',
      rx_calign_0 => rx_calign_0,
      rx_calign_1 => rx_calign_1,
      rx_calign_10 => '0',
      rx_calign_11 => '0',
      rx_calign_12 => '0',
      rx_calign_13 => '0',
      rx_calign_14 => '0',
      rx_calign_15 => '0',
      rx_calign_2 => rx_calign_2,
      rx_calign_3 => rx_calign_3,
      rx_calign_4 => '0',
      rx_calign_5 => '0',
      rx_calign_6 => '0',
      rx_calign_7 => '0',
      rx_calign_8 => '0',
      rx_calign_9 => '0',
      rx_charisk_0(3 downto 0) => rx_charisk_0(3 downto 0),
      rx_charisk_1(3 downto 0) => rx_charisk_1(3 downto 0),
      rx_charisk_10(3 downto 0) => NLW_inst_rx_charisk_10_UNCONNECTED(3 downto 0),
      rx_charisk_11(3 downto 0) => NLW_inst_rx_charisk_11_UNCONNECTED(3 downto 0),
      rx_charisk_12(3 downto 0) => NLW_inst_rx_charisk_12_UNCONNECTED(3 downto 0),
      rx_charisk_13(3 downto 0) => NLW_inst_rx_charisk_13_UNCONNECTED(3 downto 0),
      rx_charisk_14(3 downto 0) => NLW_inst_rx_charisk_14_UNCONNECTED(3 downto 0),
      rx_charisk_15(3 downto 0) => NLW_inst_rx_charisk_15_UNCONNECTED(3 downto 0),
      rx_charisk_2(3 downto 0) => rx_charisk_2(3 downto 0),
      rx_charisk_3(3 downto 0) => rx_charisk_3(3 downto 0),
      rx_charisk_4(3 downto 0) => NLW_inst_rx_charisk_4_UNCONNECTED(3 downto 0),
      rx_charisk_5(3 downto 0) => NLW_inst_rx_charisk_5_UNCONNECTED(3 downto 0),
      rx_charisk_6(3 downto 0) => NLW_inst_rx_charisk_6_UNCONNECTED(3 downto 0),
      rx_charisk_7(3 downto 0) => NLW_inst_rx_charisk_7_UNCONNECTED(3 downto 0),
      rx_charisk_8(3 downto 0) => NLW_inst_rx_charisk_8_UNCONNECTED(3 downto 0),
      rx_charisk_9(3 downto 0) => NLW_inst_rx_charisk_9_UNCONNECTED(3 downto 0),
      rx_clk_0 => rx_clk_0,
      rx_clk_1 => rx_clk_1,
      rx_clk_10 => '0',
      rx_clk_11 => '0',
      rx_clk_12 => '0',
      rx_clk_13 => '0',
      rx_clk_14 => '0',
      rx_clk_15 => '0',
      rx_clk_2 => rx_clk_2,
      rx_clk_3 => rx_clk_3,
      rx_clk_4 => '0',
      rx_clk_5 => '0',
      rx_clk_6 => '0',
      rx_clk_7 => '0',
      rx_clk_8 => '0',
      rx_clk_9 => '0',
      rx_data_0(31 downto 0) => rx_data_0(31 downto 0),
      rx_data_1(31 downto 0) => rx_data_1(31 downto 0),
      rx_data_10(31 downto 0) => NLW_inst_rx_data_10_UNCONNECTED(31 downto 0),
      rx_data_11(31 downto 0) => NLW_inst_rx_data_11_UNCONNECTED(31 downto 0),
      rx_data_12(31 downto 0) => NLW_inst_rx_data_12_UNCONNECTED(31 downto 0),
      rx_data_13(31 downto 0) => NLW_inst_rx_data_13_UNCONNECTED(31 downto 0),
      rx_data_14(31 downto 0) => NLW_inst_rx_data_14_UNCONNECTED(31 downto 0),
      rx_data_15(31 downto 0) => NLW_inst_rx_data_15_UNCONNECTED(31 downto 0),
      rx_data_2(31 downto 0) => rx_data_2(31 downto 0),
      rx_data_3(31 downto 0) => rx_data_3(31 downto 0),
      rx_data_4(31 downto 0) => NLW_inst_rx_data_4_UNCONNECTED(31 downto 0),
      rx_data_5(31 downto 0) => NLW_inst_rx_data_5_UNCONNECTED(31 downto 0),
      rx_data_6(31 downto 0) => NLW_inst_rx_data_6_UNCONNECTED(31 downto 0),
      rx_data_7(31 downto 0) => NLW_inst_rx_data_7_UNCONNECTED(31 downto 0),
      rx_data_8(31 downto 0) => NLW_inst_rx_data_8_UNCONNECTED(31 downto 0),
      rx_data_9(31 downto 0) => NLW_inst_rx_data_9_UNCONNECTED(31 downto 0),
      rx_disperr_0(3 downto 0) => rx_disperr_0(3 downto 0),
      rx_disperr_1(3 downto 0) => rx_disperr_1(3 downto 0),
      rx_disperr_10(3 downto 0) => NLW_inst_rx_disperr_10_UNCONNECTED(3 downto 0),
      rx_disperr_11(3 downto 0) => NLW_inst_rx_disperr_11_UNCONNECTED(3 downto 0),
      rx_disperr_12(3 downto 0) => NLW_inst_rx_disperr_12_UNCONNECTED(3 downto 0),
      rx_disperr_13(3 downto 0) => NLW_inst_rx_disperr_13_UNCONNECTED(3 downto 0),
      rx_disperr_14(3 downto 0) => NLW_inst_rx_disperr_14_UNCONNECTED(3 downto 0),
      rx_disperr_15(3 downto 0) => NLW_inst_rx_disperr_15_UNCONNECTED(3 downto 0),
      rx_disperr_2(3 downto 0) => rx_disperr_2(3 downto 0),
      rx_disperr_3(3 downto 0) => rx_disperr_3(3 downto 0),
      rx_disperr_4(3 downto 0) => NLW_inst_rx_disperr_4_UNCONNECTED(3 downto 0),
      rx_disperr_5(3 downto 0) => NLW_inst_rx_disperr_5_UNCONNECTED(3 downto 0),
      rx_disperr_6(3 downto 0) => NLW_inst_rx_disperr_6_UNCONNECTED(3 downto 0),
      rx_disperr_7(3 downto 0) => NLW_inst_rx_disperr_7_UNCONNECTED(3 downto 0),
      rx_disperr_8(3 downto 0) => NLW_inst_rx_disperr_8_UNCONNECTED(3 downto 0),
      rx_disperr_9(3 downto 0) => NLW_inst_rx_disperr_9_UNCONNECTED(3 downto 0),
      rx_notintable_0(3 downto 0) => rx_notintable_0(3 downto 0),
      rx_notintable_1(3 downto 0) => rx_notintable_1(3 downto 0),
      rx_notintable_10(3 downto 0) => NLW_inst_rx_notintable_10_UNCONNECTED(3 downto 0),
      rx_notintable_11(3 downto 0) => NLW_inst_rx_notintable_11_UNCONNECTED(3 downto 0),
      rx_notintable_12(3 downto 0) => NLW_inst_rx_notintable_12_UNCONNECTED(3 downto 0),
      rx_notintable_13(3 downto 0) => NLW_inst_rx_notintable_13_UNCONNECTED(3 downto 0),
      rx_notintable_14(3 downto 0) => NLW_inst_rx_notintable_14_UNCONNECTED(3 downto 0),
      rx_notintable_15(3 downto 0) => NLW_inst_rx_notintable_15_UNCONNECTED(3 downto 0),
      rx_notintable_2(3 downto 0) => rx_notintable_2(3 downto 0),
      rx_notintable_3(3 downto 0) => rx_notintable_3(3 downto 0),
      rx_notintable_4(3 downto 0) => NLW_inst_rx_notintable_4_UNCONNECTED(3 downto 0),
      rx_notintable_5(3 downto 0) => NLW_inst_rx_notintable_5_UNCONNECTED(3 downto 0),
      rx_notintable_6(3 downto 0) => NLW_inst_rx_notintable_6_UNCONNECTED(3 downto 0),
      rx_notintable_7(3 downto 0) => NLW_inst_rx_notintable_7_UNCONNECTED(3 downto 0),
      rx_notintable_8(3 downto 0) => NLW_inst_rx_notintable_8_UNCONNECTED(3 downto 0),
      rx_notintable_9(3 downto 0) => NLW_inst_rx_notintable_9_UNCONNECTED(3 downto 0),
      rx_out_clk_0 => rx_out_clk_0,
      rx_out_clk_1 => rx_out_clk_1,
      rx_out_clk_10 => NLW_inst_rx_out_clk_10_UNCONNECTED,
      rx_out_clk_11 => NLW_inst_rx_out_clk_11_UNCONNECTED,
      rx_out_clk_12 => NLW_inst_rx_out_clk_12_UNCONNECTED,
      rx_out_clk_13 => NLW_inst_rx_out_clk_13_UNCONNECTED,
      rx_out_clk_14 => NLW_inst_rx_out_clk_14_UNCONNECTED,
      rx_out_clk_15 => NLW_inst_rx_out_clk_15_UNCONNECTED,
      rx_out_clk_2 => rx_out_clk_2,
      rx_out_clk_3 => rx_out_clk_3,
      rx_out_clk_4 => NLW_inst_rx_out_clk_4_UNCONNECTED,
      rx_out_clk_5 => NLW_inst_rx_out_clk_5_UNCONNECTED,
      rx_out_clk_6 => NLW_inst_rx_out_clk_6_UNCONNECTED,
      rx_out_clk_7 => NLW_inst_rx_out_clk_7_UNCONNECTED,
      rx_out_clk_8 => NLW_inst_rx_out_clk_8_UNCONNECTED,
      rx_out_clk_9 => NLW_inst_rx_out_clk_9_UNCONNECTED,
      tx_0_n => tx_0_n,
      tx_0_p => tx_0_p,
      tx_10_n => NLW_inst_tx_10_n_UNCONNECTED,
      tx_10_p => NLW_inst_tx_10_p_UNCONNECTED,
      tx_11_n => NLW_inst_tx_11_n_UNCONNECTED,
      tx_11_p => NLW_inst_tx_11_p_UNCONNECTED,
      tx_12_n => NLW_inst_tx_12_n_UNCONNECTED,
      tx_12_p => NLW_inst_tx_12_p_UNCONNECTED,
      tx_13_n => NLW_inst_tx_13_n_UNCONNECTED,
      tx_13_p => NLW_inst_tx_13_p_UNCONNECTED,
      tx_14_n => NLW_inst_tx_14_n_UNCONNECTED,
      tx_14_p => NLW_inst_tx_14_p_UNCONNECTED,
      tx_15_n => NLW_inst_tx_15_n_UNCONNECTED,
      tx_15_p => NLW_inst_tx_15_p_UNCONNECTED,
      tx_1_n => tx_1_n,
      tx_1_p => tx_1_p,
      tx_2_n => tx_2_n,
      tx_2_p => tx_2_p,
      tx_3_n => tx_3_n,
      tx_3_p => tx_3_p,
      tx_4_n => NLW_inst_tx_4_n_UNCONNECTED,
      tx_4_p => NLW_inst_tx_4_p_UNCONNECTED,
      tx_5_n => NLW_inst_tx_5_n_UNCONNECTED,
      tx_5_p => NLW_inst_tx_5_p_UNCONNECTED,
      tx_6_n => NLW_inst_tx_6_n_UNCONNECTED,
      tx_6_p => NLW_inst_tx_6_p_UNCONNECTED,
      tx_7_n => NLW_inst_tx_7_n_UNCONNECTED,
      tx_7_p => NLW_inst_tx_7_p_UNCONNECTED,
      tx_8_n => NLW_inst_tx_8_n_UNCONNECTED,
      tx_8_p => NLW_inst_tx_8_p_UNCONNECTED,
      tx_9_n => NLW_inst_tx_9_n_UNCONNECTED,
      tx_9_p => NLW_inst_tx_9_p_UNCONNECTED,
      tx_charisk_0(3 downto 0) => tx_charisk_0(3 downto 0),
      tx_charisk_1(3 downto 0) => tx_charisk_1(3 downto 0),
      tx_charisk_10(3 downto 0) => B"0000",
      tx_charisk_11(3 downto 0) => B"0000",
      tx_charisk_12(3 downto 0) => B"0000",
      tx_charisk_13(3 downto 0) => B"0000",
      tx_charisk_14(3 downto 0) => B"0000",
      tx_charisk_15(3 downto 0) => B"0000",
      tx_charisk_2(3 downto 0) => tx_charisk_2(3 downto 0),
      tx_charisk_3(3 downto 0) => tx_charisk_3(3 downto 0),
      tx_charisk_4(3 downto 0) => B"0000",
      tx_charisk_5(3 downto 0) => B"0000",
      tx_charisk_6(3 downto 0) => B"0000",
      tx_charisk_7(3 downto 0) => B"0000",
      tx_charisk_8(3 downto 0) => B"0000",
      tx_charisk_9(3 downto 0) => B"0000",
      tx_clk_0 => tx_clk_0,
      tx_clk_1 => tx_clk_1,
      tx_clk_10 => '0',
      tx_clk_11 => '0',
      tx_clk_12 => '0',
      tx_clk_13 => '0',
      tx_clk_14 => '0',
      tx_clk_15 => '0',
      tx_clk_2 => tx_clk_2,
      tx_clk_3 => tx_clk_3,
      tx_clk_4 => '0',
      tx_clk_5 => '0',
      tx_clk_6 => '0',
      tx_clk_7 => '0',
      tx_clk_8 => '0',
      tx_clk_9 => '0',
      tx_data_0(31 downto 0) => tx_data_0(31 downto 0),
      tx_data_1(31 downto 0) => tx_data_1(31 downto 0),
      tx_data_10(31 downto 0) => B"00000000000000000000000000000000",
      tx_data_11(31 downto 0) => B"00000000000000000000000000000000",
      tx_data_12(31 downto 0) => B"00000000000000000000000000000000",
      tx_data_13(31 downto 0) => B"00000000000000000000000000000000",
      tx_data_14(31 downto 0) => B"00000000000000000000000000000000",
      tx_data_15(31 downto 0) => B"00000000000000000000000000000000",
      tx_data_2(31 downto 0) => tx_data_2(31 downto 0),
      tx_data_3(31 downto 0) => tx_data_3(31 downto 0),
      tx_data_4(31 downto 0) => B"00000000000000000000000000000000",
      tx_data_5(31 downto 0) => B"00000000000000000000000000000000",
      tx_data_6(31 downto 0) => B"00000000000000000000000000000000",
      tx_data_7(31 downto 0) => B"00000000000000000000000000000000",
      tx_data_8(31 downto 0) => B"00000000000000000000000000000000",
      tx_data_9(31 downto 0) => B"00000000000000000000000000000000",
      tx_out_clk_0 => tx_out_clk_0,
      tx_out_clk_1 => tx_out_clk_1,
      tx_out_clk_10 => NLW_inst_tx_out_clk_10_UNCONNECTED,
      tx_out_clk_11 => NLW_inst_tx_out_clk_11_UNCONNECTED,
      tx_out_clk_12 => NLW_inst_tx_out_clk_12_UNCONNECTED,
      tx_out_clk_13 => NLW_inst_tx_out_clk_13_UNCONNECTED,
      tx_out_clk_14 => NLW_inst_tx_out_clk_14_UNCONNECTED,
      tx_out_clk_15 => NLW_inst_tx_out_clk_15_UNCONNECTED,
      tx_out_clk_2 => tx_out_clk_2,
      tx_out_clk_3 => tx_out_clk_3,
      tx_out_clk_4 => NLW_inst_tx_out_clk_4_UNCONNECTED,
      tx_out_clk_5 => NLW_inst_tx_out_clk_5_UNCONNECTED,
      tx_out_clk_6 => NLW_inst_tx_out_clk_6_UNCONNECTED,
      tx_out_clk_7 => NLW_inst_tx_out_clk_7_UNCONNECTED,
      tx_out_clk_8 => NLW_inst_tx_out_clk_8_UNCONNECTED,
      tx_out_clk_9 => NLW_inst_tx_out_clk_9_UNCONNECTED,
      up_clk => up_clk,
      up_cm_addr_0(11 downto 0) => up_cm_addr_0(11 downto 0),
      up_cm_addr_12(11 downto 0) => B"000000000000",
      up_cm_addr_4(11 downto 0) => B"000000000000",
      up_cm_addr_8(11 downto 0) => B"000000000000",
      up_cm_enb_0 => up_cm_enb_0,
      up_cm_enb_12 => '0',
      up_cm_enb_4 => '0',
      up_cm_enb_8 => '0',
      up_cm_rdata_0(15 downto 0) => up_cm_rdata_0(15 downto 0),
      up_cm_rdata_12(15 downto 0) => NLW_inst_up_cm_rdata_12_UNCONNECTED(15 downto 0),
      up_cm_rdata_4(15 downto 0) => NLW_inst_up_cm_rdata_4_UNCONNECTED(15 downto 0),
      up_cm_rdata_8(15 downto 0) => NLW_inst_up_cm_rdata_8_UNCONNECTED(15 downto 0),
      up_cm_ready_0 => up_cm_ready_0,
      up_cm_ready_12 => NLW_inst_up_cm_ready_12_UNCONNECTED,
      up_cm_ready_4 => NLW_inst_up_cm_ready_4_UNCONNECTED,
      up_cm_ready_8 => NLW_inst_up_cm_ready_8_UNCONNECTED,
      up_cm_wdata_0(15 downto 0) => up_cm_wdata_0(15 downto 0),
      up_cm_wdata_12(15 downto 0) => B"0000000000000000",
      up_cm_wdata_4(15 downto 0) => B"0000000000000000",
      up_cm_wdata_8(15 downto 0) => B"0000000000000000",
      up_cm_wr_0 => up_cm_wr_0,
      up_cm_wr_12 => '0',
      up_cm_wr_4 => '0',
      up_cm_wr_8 => '0',
      up_cpll_rst_0 => up_cpll_rst_0,
      up_cpll_rst_1 => up_cpll_rst_1,
      up_cpll_rst_10 => '0',
      up_cpll_rst_11 => '0',
      up_cpll_rst_12 => '0',
      up_cpll_rst_13 => '0',
      up_cpll_rst_14 => '0',
      up_cpll_rst_15 => '0',
      up_cpll_rst_2 => up_cpll_rst_2,
      up_cpll_rst_3 => up_cpll_rst_3,
      up_cpll_rst_4 => '0',
      up_cpll_rst_5 => '0',
      up_cpll_rst_6 => '0',
      up_cpll_rst_7 => '0',
      up_cpll_rst_8 => '0',
      up_cpll_rst_9 => '0',
      up_es_addr_0(11 downto 0) => up_es_addr_0(11 downto 0),
      up_es_addr_1(11 downto 0) => up_es_addr_1(11 downto 0),
      up_es_addr_10(11 downto 0) => B"000000000000",
      up_es_addr_11(11 downto 0) => B"000000000000",
      up_es_addr_12(11 downto 0) => B"000000000000",
      up_es_addr_13(11 downto 0) => B"000000000000",
      up_es_addr_14(11 downto 0) => B"000000000000",
      up_es_addr_15(11 downto 0) => B"000000000000",
      up_es_addr_2(11 downto 0) => up_es_addr_2(11 downto 0),
      up_es_addr_3(11 downto 0) => up_es_addr_3(11 downto 0),
      up_es_addr_4(11 downto 0) => B"000000000000",
      up_es_addr_5(11 downto 0) => B"000000000000",
      up_es_addr_6(11 downto 0) => B"000000000000",
      up_es_addr_7(11 downto 0) => B"000000000000",
      up_es_addr_8(11 downto 0) => B"000000000000",
      up_es_addr_9(11 downto 0) => B"000000000000",
      up_es_enb_0 => up_es_enb_0,
      up_es_enb_1 => up_es_enb_1,
      up_es_enb_10 => '0',
      up_es_enb_11 => '0',
      up_es_enb_12 => '0',
      up_es_enb_13 => '0',
      up_es_enb_14 => '0',
      up_es_enb_15 => '0',
      up_es_enb_2 => up_es_enb_2,
      up_es_enb_3 => up_es_enb_3,
      up_es_enb_4 => '0',
      up_es_enb_5 => '0',
      up_es_enb_6 => '0',
      up_es_enb_7 => '0',
      up_es_enb_8 => '0',
      up_es_enb_9 => '0',
      up_es_rdata_0(15 downto 0) => up_es_rdata_0(15 downto 0),
      up_es_rdata_1(15 downto 0) => up_es_rdata_1(15 downto 0),
      up_es_rdata_10(15 downto 0) => NLW_inst_up_es_rdata_10_UNCONNECTED(15 downto 0),
      up_es_rdata_11(15 downto 0) => NLW_inst_up_es_rdata_11_UNCONNECTED(15 downto 0),
      up_es_rdata_12(15 downto 0) => NLW_inst_up_es_rdata_12_UNCONNECTED(15 downto 0),
      up_es_rdata_13(15 downto 0) => NLW_inst_up_es_rdata_13_UNCONNECTED(15 downto 0),
      up_es_rdata_14(15 downto 0) => NLW_inst_up_es_rdata_14_UNCONNECTED(15 downto 0),
      up_es_rdata_15(15 downto 0) => NLW_inst_up_es_rdata_15_UNCONNECTED(15 downto 0),
      up_es_rdata_2(15 downto 0) => up_es_rdata_2(15 downto 0),
      up_es_rdata_3(15 downto 0) => up_es_rdata_3(15 downto 0),
      up_es_rdata_4(15 downto 0) => NLW_inst_up_es_rdata_4_UNCONNECTED(15 downto 0),
      up_es_rdata_5(15 downto 0) => NLW_inst_up_es_rdata_5_UNCONNECTED(15 downto 0),
      up_es_rdata_6(15 downto 0) => NLW_inst_up_es_rdata_6_UNCONNECTED(15 downto 0),
      up_es_rdata_7(15 downto 0) => NLW_inst_up_es_rdata_7_UNCONNECTED(15 downto 0),
      up_es_rdata_8(15 downto 0) => NLW_inst_up_es_rdata_8_UNCONNECTED(15 downto 0),
      up_es_rdata_9(15 downto 0) => NLW_inst_up_es_rdata_9_UNCONNECTED(15 downto 0),
      up_es_ready_0 => up_es_ready_0,
      up_es_ready_1 => up_es_ready_1,
      up_es_ready_10 => NLW_inst_up_es_ready_10_UNCONNECTED,
      up_es_ready_11 => NLW_inst_up_es_ready_11_UNCONNECTED,
      up_es_ready_12 => NLW_inst_up_es_ready_12_UNCONNECTED,
      up_es_ready_13 => NLW_inst_up_es_ready_13_UNCONNECTED,
      up_es_ready_14 => NLW_inst_up_es_ready_14_UNCONNECTED,
      up_es_ready_15 => NLW_inst_up_es_ready_15_UNCONNECTED,
      up_es_ready_2 => up_es_ready_2,
      up_es_ready_3 => up_es_ready_3,
      up_es_ready_4 => NLW_inst_up_es_ready_4_UNCONNECTED,
      up_es_ready_5 => NLW_inst_up_es_ready_5_UNCONNECTED,
      up_es_ready_6 => NLW_inst_up_es_ready_6_UNCONNECTED,
      up_es_ready_7 => NLW_inst_up_es_ready_7_UNCONNECTED,
      up_es_ready_8 => NLW_inst_up_es_ready_8_UNCONNECTED,
      up_es_ready_9 => NLW_inst_up_es_ready_9_UNCONNECTED,
      up_es_reset_0 => up_es_reset_0,
      up_es_reset_1 => up_es_reset_1,
      up_es_reset_10 => '0',
      up_es_reset_11 => '0',
      up_es_reset_12 => '0',
      up_es_reset_13 => '0',
      up_es_reset_14 => '0',
      up_es_reset_15 => '0',
      up_es_reset_2 => up_es_reset_2,
      up_es_reset_3 => up_es_reset_3,
      up_es_reset_4 => '0',
      up_es_reset_5 => '0',
      up_es_reset_6 => '0',
      up_es_reset_7 => '0',
      up_es_reset_8 => '0',
      up_es_reset_9 => '0',
      up_es_wdata_0(15 downto 0) => up_es_wdata_0(15 downto 0),
      up_es_wdata_1(15 downto 0) => up_es_wdata_1(15 downto 0),
      up_es_wdata_10(15 downto 0) => B"0000000000000000",
      up_es_wdata_11(15 downto 0) => B"0000000000000000",
      up_es_wdata_12(15 downto 0) => B"0000000000000000",
      up_es_wdata_13(15 downto 0) => B"0000000000000000",
      up_es_wdata_14(15 downto 0) => B"0000000000000000",
      up_es_wdata_15(15 downto 0) => B"0000000000000000",
      up_es_wdata_2(15 downto 0) => up_es_wdata_2(15 downto 0),
      up_es_wdata_3(15 downto 0) => up_es_wdata_3(15 downto 0),
      up_es_wdata_4(15 downto 0) => B"0000000000000000",
      up_es_wdata_5(15 downto 0) => B"0000000000000000",
      up_es_wdata_6(15 downto 0) => B"0000000000000000",
      up_es_wdata_7(15 downto 0) => B"0000000000000000",
      up_es_wdata_8(15 downto 0) => B"0000000000000000",
      up_es_wdata_9(15 downto 0) => B"0000000000000000",
      up_es_wr_0 => up_es_wr_0,
      up_es_wr_1 => up_es_wr_1,
      up_es_wr_10 => '0',
      up_es_wr_11 => '0',
      up_es_wr_12 => '0',
      up_es_wr_13 => '0',
      up_es_wr_14 => '0',
      up_es_wr_15 => '0',
      up_es_wr_2 => up_es_wr_2,
      up_es_wr_3 => up_es_wr_3,
      up_es_wr_4 => '0',
      up_es_wr_5 => '0',
      up_es_wr_6 => '0',
      up_es_wr_7 => '0',
      up_es_wr_8 => '0',
      up_es_wr_9 => '0',
      up_qpll_rst_0 => up_qpll_rst_0,
      up_qpll_rst_12 => '0',
      up_qpll_rst_4 => '0',
      up_qpll_rst_8 => '0',
      up_rstn => up_rstn,
      up_rx_addr_0(11 downto 0) => up_rx_addr_0(11 downto 0),
      up_rx_addr_1(11 downto 0) => up_rx_addr_1(11 downto 0),
      up_rx_addr_10(11 downto 0) => B"000000000000",
      up_rx_addr_11(11 downto 0) => B"000000000000",
      up_rx_addr_12(11 downto 0) => B"000000000000",
      up_rx_addr_13(11 downto 0) => B"000000000000",
      up_rx_addr_14(11 downto 0) => B"000000000000",
      up_rx_addr_15(11 downto 0) => B"000000000000",
      up_rx_addr_2(11 downto 0) => up_rx_addr_2(11 downto 0),
      up_rx_addr_3(11 downto 0) => up_rx_addr_3(11 downto 0),
      up_rx_addr_4(11 downto 0) => B"000000000000",
      up_rx_addr_5(11 downto 0) => B"000000000000",
      up_rx_addr_6(11 downto 0) => B"000000000000",
      up_rx_addr_7(11 downto 0) => B"000000000000",
      up_rx_addr_8(11 downto 0) => B"000000000000",
      up_rx_addr_9(11 downto 0) => B"000000000000",
      up_rx_enb_0 => up_rx_enb_0,
      up_rx_enb_1 => up_rx_enb_1,
      up_rx_enb_10 => '0',
      up_rx_enb_11 => '0',
      up_rx_enb_12 => '0',
      up_rx_enb_13 => '0',
      up_rx_enb_14 => '0',
      up_rx_enb_15 => '0',
      up_rx_enb_2 => up_rx_enb_2,
      up_rx_enb_3 => up_rx_enb_3,
      up_rx_enb_4 => '0',
      up_rx_enb_5 => '0',
      up_rx_enb_6 => '0',
      up_rx_enb_7 => '0',
      up_rx_enb_8 => '0',
      up_rx_enb_9 => '0',
      up_rx_lpm_dfe_n_0 => up_rx_lpm_dfe_n_0,
      up_rx_lpm_dfe_n_1 => up_rx_lpm_dfe_n_1,
      up_rx_lpm_dfe_n_10 => '0',
      up_rx_lpm_dfe_n_11 => '0',
      up_rx_lpm_dfe_n_12 => '0',
      up_rx_lpm_dfe_n_13 => '0',
      up_rx_lpm_dfe_n_14 => '0',
      up_rx_lpm_dfe_n_15 => '0',
      up_rx_lpm_dfe_n_2 => up_rx_lpm_dfe_n_2,
      up_rx_lpm_dfe_n_3 => up_rx_lpm_dfe_n_3,
      up_rx_lpm_dfe_n_4 => '0',
      up_rx_lpm_dfe_n_5 => '0',
      up_rx_lpm_dfe_n_6 => '0',
      up_rx_lpm_dfe_n_7 => '0',
      up_rx_lpm_dfe_n_8 => '0',
      up_rx_lpm_dfe_n_9 => '0',
      up_rx_out_clk_sel_0(2 downto 0) => up_rx_out_clk_sel_0(2 downto 0),
      up_rx_out_clk_sel_1(2 downto 0) => up_rx_out_clk_sel_1(2 downto 0),
      up_rx_out_clk_sel_10(2 downto 0) => B"000",
      up_rx_out_clk_sel_11(2 downto 0) => B"000",
      up_rx_out_clk_sel_12(2 downto 0) => B"000",
      up_rx_out_clk_sel_13(2 downto 0) => B"000",
      up_rx_out_clk_sel_14(2 downto 0) => B"000",
      up_rx_out_clk_sel_15(2 downto 0) => B"000",
      up_rx_out_clk_sel_2(2 downto 0) => up_rx_out_clk_sel_2(2 downto 0),
      up_rx_out_clk_sel_3(2 downto 0) => up_rx_out_clk_sel_3(2 downto 0),
      up_rx_out_clk_sel_4(2 downto 0) => B"000",
      up_rx_out_clk_sel_5(2 downto 0) => B"000",
      up_rx_out_clk_sel_6(2 downto 0) => B"000",
      up_rx_out_clk_sel_7(2 downto 0) => B"000",
      up_rx_out_clk_sel_8(2 downto 0) => B"000",
      up_rx_out_clk_sel_9(2 downto 0) => B"000",
      up_rx_pll_locked_0 => up_rx_pll_locked_0,
      up_rx_pll_locked_1 => up_rx_pll_locked_1,
      up_rx_pll_locked_10 => NLW_inst_up_rx_pll_locked_10_UNCONNECTED,
      up_rx_pll_locked_11 => NLW_inst_up_rx_pll_locked_11_UNCONNECTED,
      up_rx_pll_locked_12 => NLW_inst_up_rx_pll_locked_12_UNCONNECTED,
      up_rx_pll_locked_13 => NLW_inst_up_rx_pll_locked_13_UNCONNECTED,
      up_rx_pll_locked_14 => NLW_inst_up_rx_pll_locked_14_UNCONNECTED,
      up_rx_pll_locked_15 => NLW_inst_up_rx_pll_locked_15_UNCONNECTED,
      up_rx_pll_locked_2 => up_rx_pll_locked_2,
      up_rx_pll_locked_3 => up_rx_pll_locked_3,
      up_rx_pll_locked_4 => NLW_inst_up_rx_pll_locked_4_UNCONNECTED,
      up_rx_pll_locked_5 => NLW_inst_up_rx_pll_locked_5_UNCONNECTED,
      up_rx_pll_locked_6 => NLW_inst_up_rx_pll_locked_6_UNCONNECTED,
      up_rx_pll_locked_7 => NLW_inst_up_rx_pll_locked_7_UNCONNECTED,
      up_rx_pll_locked_8 => NLW_inst_up_rx_pll_locked_8_UNCONNECTED,
      up_rx_pll_locked_9 => NLW_inst_up_rx_pll_locked_9_UNCONNECTED,
      up_rx_rate_0(2 downto 0) => up_rx_rate_0(2 downto 0),
      up_rx_rate_1(2 downto 0) => up_rx_rate_1(2 downto 0),
      up_rx_rate_10(2 downto 0) => B"000",
      up_rx_rate_11(2 downto 0) => B"000",
      up_rx_rate_12(2 downto 0) => B"000",
      up_rx_rate_13(2 downto 0) => B"000",
      up_rx_rate_14(2 downto 0) => B"000",
      up_rx_rate_15(2 downto 0) => B"000",
      up_rx_rate_2(2 downto 0) => up_rx_rate_2(2 downto 0),
      up_rx_rate_3(2 downto 0) => up_rx_rate_3(2 downto 0),
      up_rx_rate_4(2 downto 0) => B"000",
      up_rx_rate_5(2 downto 0) => B"000",
      up_rx_rate_6(2 downto 0) => B"000",
      up_rx_rate_7(2 downto 0) => B"000",
      up_rx_rate_8(2 downto 0) => B"000",
      up_rx_rate_9(2 downto 0) => B"000",
      up_rx_rdata_0(15 downto 0) => up_rx_rdata_0(15 downto 0),
      up_rx_rdata_1(15 downto 0) => up_rx_rdata_1(15 downto 0),
      up_rx_rdata_10(15 downto 0) => NLW_inst_up_rx_rdata_10_UNCONNECTED(15 downto 0),
      up_rx_rdata_11(15 downto 0) => NLW_inst_up_rx_rdata_11_UNCONNECTED(15 downto 0),
      up_rx_rdata_12(15 downto 0) => NLW_inst_up_rx_rdata_12_UNCONNECTED(15 downto 0),
      up_rx_rdata_13(15 downto 0) => NLW_inst_up_rx_rdata_13_UNCONNECTED(15 downto 0),
      up_rx_rdata_14(15 downto 0) => NLW_inst_up_rx_rdata_14_UNCONNECTED(15 downto 0),
      up_rx_rdata_15(15 downto 0) => NLW_inst_up_rx_rdata_15_UNCONNECTED(15 downto 0),
      up_rx_rdata_2(15 downto 0) => up_rx_rdata_2(15 downto 0),
      up_rx_rdata_3(15 downto 0) => up_rx_rdata_3(15 downto 0),
      up_rx_rdata_4(15 downto 0) => NLW_inst_up_rx_rdata_4_UNCONNECTED(15 downto 0),
      up_rx_rdata_5(15 downto 0) => NLW_inst_up_rx_rdata_5_UNCONNECTED(15 downto 0),
      up_rx_rdata_6(15 downto 0) => NLW_inst_up_rx_rdata_6_UNCONNECTED(15 downto 0),
      up_rx_rdata_7(15 downto 0) => NLW_inst_up_rx_rdata_7_UNCONNECTED(15 downto 0),
      up_rx_rdata_8(15 downto 0) => NLW_inst_up_rx_rdata_8_UNCONNECTED(15 downto 0),
      up_rx_rdata_9(15 downto 0) => NLW_inst_up_rx_rdata_9_UNCONNECTED(15 downto 0),
      up_rx_ready_0 => up_rx_ready_0,
      up_rx_ready_1 => up_rx_ready_1,
      up_rx_ready_10 => NLW_inst_up_rx_ready_10_UNCONNECTED,
      up_rx_ready_11 => NLW_inst_up_rx_ready_11_UNCONNECTED,
      up_rx_ready_12 => NLW_inst_up_rx_ready_12_UNCONNECTED,
      up_rx_ready_13 => NLW_inst_up_rx_ready_13_UNCONNECTED,
      up_rx_ready_14 => NLW_inst_up_rx_ready_14_UNCONNECTED,
      up_rx_ready_15 => NLW_inst_up_rx_ready_15_UNCONNECTED,
      up_rx_ready_2 => up_rx_ready_2,
      up_rx_ready_3 => up_rx_ready_3,
      up_rx_ready_4 => NLW_inst_up_rx_ready_4_UNCONNECTED,
      up_rx_ready_5 => NLW_inst_up_rx_ready_5_UNCONNECTED,
      up_rx_ready_6 => NLW_inst_up_rx_ready_6_UNCONNECTED,
      up_rx_ready_7 => NLW_inst_up_rx_ready_7_UNCONNECTED,
      up_rx_ready_8 => NLW_inst_up_rx_ready_8_UNCONNECTED,
      up_rx_ready_9 => NLW_inst_up_rx_ready_9_UNCONNECTED,
      up_rx_rst_0 => up_rx_rst_0,
      up_rx_rst_1 => up_rx_rst_1,
      up_rx_rst_10 => '0',
      up_rx_rst_11 => '0',
      up_rx_rst_12 => '0',
      up_rx_rst_13 => '0',
      up_rx_rst_14 => '0',
      up_rx_rst_15 => '0',
      up_rx_rst_2 => up_rx_rst_2,
      up_rx_rst_3 => up_rx_rst_3,
      up_rx_rst_4 => '0',
      up_rx_rst_5 => '0',
      up_rx_rst_6 => '0',
      up_rx_rst_7 => '0',
      up_rx_rst_8 => '0',
      up_rx_rst_9 => '0',
      up_rx_rst_done_0 => up_rx_rst_done_0,
      up_rx_rst_done_1 => up_rx_rst_done_1,
      up_rx_rst_done_10 => NLW_inst_up_rx_rst_done_10_UNCONNECTED,
      up_rx_rst_done_11 => NLW_inst_up_rx_rst_done_11_UNCONNECTED,
      up_rx_rst_done_12 => NLW_inst_up_rx_rst_done_12_UNCONNECTED,
      up_rx_rst_done_13 => NLW_inst_up_rx_rst_done_13_UNCONNECTED,
      up_rx_rst_done_14 => NLW_inst_up_rx_rst_done_14_UNCONNECTED,
      up_rx_rst_done_15 => NLW_inst_up_rx_rst_done_15_UNCONNECTED,
      up_rx_rst_done_2 => up_rx_rst_done_2,
      up_rx_rst_done_3 => up_rx_rst_done_3,
      up_rx_rst_done_4 => NLW_inst_up_rx_rst_done_4_UNCONNECTED,
      up_rx_rst_done_5 => NLW_inst_up_rx_rst_done_5_UNCONNECTED,
      up_rx_rst_done_6 => NLW_inst_up_rx_rst_done_6_UNCONNECTED,
      up_rx_rst_done_7 => NLW_inst_up_rx_rst_done_7_UNCONNECTED,
      up_rx_rst_done_8 => NLW_inst_up_rx_rst_done_8_UNCONNECTED,
      up_rx_rst_done_9 => NLW_inst_up_rx_rst_done_9_UNCONNECTED,
      up_rx_sys_clk_sel_0(1 downto 0) => up_rx_sys_clk_sel_0(1 downto 0),
      up_rx_sys_clk_sel_1(1 downto 0) => up_rx_sys_clk_sel_1(1 downto 0),
      up_rx_sys_clk_sel_10(1 downto 0) => B"00",
      up_rx_sys_clk_sel_11(1 downto 0) => B"00",
      up_rx_sys_clk_sel_12(1 downto 0) => B"00",
      up_rx_sys_clk_sel_13(1 downto 0) => B"00",
      up_rx_sys_clk_sel_14(1 downto 0) => B"00",
      up_rx_sys_clk_sel_15(1 downto 0) => B"00",
      up_rx_sys_clk_sel_2(1 downto 0) => up_rx_sys_clk_sel_2(1 downto 0),
      up_rx_sys_clk_sel_3(1 downto 0) => up_rx_sys_clk_sel_3(1 downto 0),
      up_rx_sys_clk_sel_4(1 downto 0) => B"00",
      up_rx_sys_clk_sel_5(1 downto 0) => B"00",
      up_rx_sys_clk_sel_6(1 downto 0) => B"00",
      up_rx_sys_clk_sel_7(1 downto 0) => B"00",
      up_rx_sys_clk_sel_8(1 downto 0) => B"00",
      up_rx_sys_clk_sel_9(1 downto 0) => B"00",
      up_rx_user_ready_0 => up_rx_user_ready_0,
      up_rx_user_ready_1 => up_rx_user_ready_1,
      up_rx_user_ready_10 => '0',
      up_rx_user_ready_11 => '0',
      up_rx_user_ready_12 => '0',
      up_rx_user_ready_13 => '0',
      up_rx_user_ready_14 => '0',
      up_rx_user_ready_15 => '0',
      up_rx_user_ready_2 => up_rx_user_ready_2,
      up_rx_user_ready_3 => up_rx_user_ready_3,
      up_rx_user_ready_4 => '0',
      up_rx_user_ready_5 => '0',
      up_rx_user_ready_6 => '0',
      up_rx_user_ready_7 => '0',
      up_rx_user_ready_8 => '0',
      up_rx_user_ready_9 => '0',
      up_rx_wdata_0(15 downto 0) => up_rx_wdata_0(15 downto 0),
      up_rx_wdata_1(15 downto 0) => up_rx_wdata_1(15 downto 0),
      up_rx_wdata_10(15 downto 0) => B"0000000000000000",
      up_rx_wdata_11(15 downto 0) => B"0000000000000000",
      up_rx_wdata_12(15 downto 0) => B"0000000000000000",
      up_rx_wdata_13(15 downto 0) => B"0000000000000000",
      up_rx_wdata_14(15 downto 0) => B"0000000000000000",
      up_rx_wdata_15(15 downto 0) => B"0000000000000000",
      up_rx_wdata_2(15 downto 0) => up_rx_wdata_2(15 downto 0),
      up_rx_wdata_3(15 downto 0) => up_rx_wdata_3(15 downto 0),
      up_rx_wdata_4(15 downto 0) => B"0000000000000000",
      up_rx_wdata_5(15 downto 0) => B"0000000000000000",
      up_rx_wdata_6(15 downto 0) => B"0000000000000000",
      up_rx_wdata_7(15 downto 0) => B"0000000000000000",
      up_rx_wdata_8(15 downto 0) => B"0000000000000000",
      up_rx_wdata_9(15 downto 0) => B"0000000000000000",
      up_rx_wr_0 => up_rx_wr_0,
      up_rx_wr_1 => up_rx_wr_1,
      up_rx_wr_10 => '0',
      up_rx_wr_11 => '0',
      up_rx_wr_12 => '0',
      up_rx_wr_13 => '0',
      up_rx_wr_14 => '0',
      up_rx_wr_15 => '0',
      up_rx_wr_2 => up_rx_wr_2,
      up_rx_wr_3 => up_rx_wr_3,
      up_rx_wr_4 => '0',
      up_rx_wr_5 => '0',
      up_rx_wr_6 => '0',
      up_rx_wr_7 => '0',
      up_rx_wr_8 => '0',
      up_rx_wr_9 => '0',
      up_tx_addr_0(11 downto 0) => up_tx_addr_0(11 downto 0),
      up_tx_addr_1(11 downto 0) => up_tx_addr_1(11 downto 0),
      up_tx_addr_10(11 downto 0) => B"000000000000",
      up_tx_addr_11(11 downto 0) => B"000000000000",
      up_tx_addr_12(11 downto 0) => B"000000000000",
      up_tx_addr_13(11 downto 0) => B"000000000000",
      up_tx_addr_14(11 downto 0) => B"000000000000",
      up_tx_addr_15(11 downto 0) => B"000000000000",
      up_tx_addr_2(11 downto 0) => up_tx_addr_2(11 downto 0),
      up_tx_addr_3(11 downto 0) => up_tx_addr_3(11 downto 0),
      up_tx_addr_4(11 downto 0) => B"000000000000",
      up_tx_addr_5(11 downto 0) => B"000000000000",
      up_tx_addr_6(11 downto 0) => B"000000000000",
      up_tx_addr_7(11 downto 0) => B"000000000000",
      up_tx_addr_8(11 downto 0) => B"000000000000",
      up_tx_addr_9(11 downto 0) => B"000000000000",
      up_tx_diffctrl_0(4 downto 0) => up_tx_diffctrl_0(4 downto 0),
      up_tx_diffctrl_1(4 downto 0) => up_tx_diffctrl_1(4 downto 0),
      up_tx_diffctrl_10(4 downto 0) => B"00000",
      up_tx_diffctrl_11(4 downto 0) => B"00000",
      up_tx_diffctrl_12(4 downto 0) => B"00000",
      up_tx_diffctrl_13(4 downto 0) => B"00000",
      up_tx_diffctrl_14(4 downto 0) => B"00000",
      up_tx_diffctrl_15(4 downto 0) => B"00000",
      up_tx_diffctrl_2(4 downto 0) => up_tx_diffctrl_2(4 downto 0),
      up_tx_diffctrl_3(4 downto 0) => up_tx_diffctrl_3(4 downto 0),
      up_tx_diffctrl_4(4 downto 0) => B"00000",
      up_tx_diffctrl_5(4 downto 0) => B"00000",
      up_tx_diffctrl_6(4 downto 0) => B"00000",
      up_tx_diffctrl_7(4 downto 0) => B"00000",
      up_tx_diffctrl_8(4 downto 0) => B"00000",
      up_tx_diffctrl_9(4 downto 0) => B"00000",
      up_tx_enb_0 => up_tx_enb_0,
      up_tx_enb_1 => up_tx_enb_1,
      up_tx_enb_10 => '0',
      up_tx_enb_11 => '0',
      up_tx_enb_12 => '0',
      up_tx_enb_13 => '0',
      up_tx_enb_14 => '0',
      up_tx_enb_15 => '0',
      up_tx_enb_2 => up_tx_enb_2,
      up_tx_enb_3 => up_tx_enb_3,
      up_tx_enb_4 => '0',
      up_tx_enb_5 => '0',
      up_tx_enb_6 => '0',
      up_tx_enb_7 => '0',
      up_tx_enb_8 => '0',
      up_tx_enb_9 => '0',
      up_tx_lpm_dfe_n_0 => up_tx_lpm_dfe_n_0,
      up_tx_lpm_dfe_n_1 => up_tx_lpm_dfe_n_1,
      up_tx_lpm_dfe_n_10 => '0',
      up_tx_lpm_dfe_n_11 => '0',
      up_tx_lpm_dfe_n_12 => '0',
      up_tx_lpm_dfe_n_13 => '0',
      up_tx_lpm_dfe_n_14 => '0',
      up_tx_lpm_dfe_n_15 => '0',
      up_tx_lpm_dfe_n_2 => up_tx_lpm_dfe_n_2,
      up_tx_lpm_dfe_n_3 => up_tx_lpm_dfe_n_3,
      up_tx_lpm_dfe_n_4 => '0',
      up_tx_lpm_dfe_n_5 => '0',
      up_tx_lpm_dfe_n_6 => '0',
      up_tx_lpm_dfe_n_7 => '0',
      up_tx_lpm_dfe_n_8 => '0',
      up_tx_lpm_dfe_n_9 => '0',
      up_tx_out_clk_sel_0(2 downto 0) => up_tx_out_clk_sel_0(2 downto 0),
      up_tx_out_clk_sel_1(2 downto 0) => up_tx_out_clk_sel_1(2 downto 0),
      up_tx_out_clk_sel_10(2 downto 0) => B"000",
      up_tx_out_clk_sel_11(2 downto 0) => B"000",
      up_tx_out_clk_sel_12(2 downto 0) => B"000",
      up_tx_out_clk_sel_13(2 downto 0) => B"000",
      up_tx_out_clk_sel_14(2 downto 0) => B"000",
      up_tx_out_clk_sel_15(2 downto 0) => B"000",
      up_tx_out_clk_sel_2(2 downto 0) => up_tx_out_clk_sel_2(2 downto 0),
      up_tx_out_clk_sel_3(2 downto 0) => up_tx_out_clk_sel_3(2 downto 0),
      up_tx_out_clk_sel_4(2 downto 0) => B"000",
      up_tx_out_clk_sel_5(2 downto 0) => B"000",
      up_tx_out_clk_sel_6(2 downto 0) => B"000",
      up_tx_out_clk_sel_7(2 downto 0) => B"000",
      up_tx_out_clk_sel_8(2 downto 0) => B"000",
      up_tx_out_clk_sel_9(2 downto 0) => B"000",
      up_tx_pll_locked_0 => up_tx_pll_locked_0,
      up_tx_pll_locked_1 => up_tx_pll_locked_1,
      up_tx_pll_locked_10 => NLW_inst_up_tx_pll_locked_10_UNCONNECTED,
      up_tx_pll_locked_11 => NLW_inst_up_tx_pll_locked_11_UNCONNECTED,
      up_tx_pll_locked_12 => NLW_inst_up_tx_pll_locked_12_UNCONNECTED,
      up_tx_pll_locked_13 => NLW_inst_up_tx_pll_locked_13_UNCONNECTED,
      up_tx_pll_locked_14 => NLW_inst_up_tx_pll_locked_14_UNCONNECTED,
      up_tx_pll_locked_15 => NLW_inst_up_tx_pll_locked_15_UNCONNECTED,
      up_tx_pll_locked_2 => up_tx_pll_locked_2,
      up_tx_pll_locked_3 => up_tx_pll_locked_3,
      up_tx_pll_locked_4 => NLW_inst_up_tx_pll_locked_4_UNCONNECTED,
      up_tx_pll_locked_5 => NLW_inst_up_tx_pll_locked_5_UNCONNECTED,
      up_tx_pll_locked_6 => NLW_inst_up_tx_pll_locked_6_UNCONNECTED,
      up_tx_pll_locked_7 => NLW_inst_up_tx_pll_locked_7_UNCONNECTED,
      up_tx_pll_locked_8 => NLW_inst_up_tx_pll_locked_8_UNCONNECTED,
      up_tx_pll_locked_9 => NLW_inst_up_tx_pll_locked_9_UNCONNECTED,
      up_tx_postcursor_0(4 downto 0) => up_tx_postcursor_0(4 downto 0),
      up_tx_postcursor_1(4 downto 0) => up_tx_postcursor_1(4 downto 0),
      up_tx_postcursor_10(4 downto 0) => B"00000",
      up_tx_postcursor_11(4 downto 0) => B"00000",
      up_tx_postcursor_12(4 downto 0) => B"00000",
      up_tx_postcursor_13(4 downto 0) => B"00000",
      up_tx_postcursor_14(4 downto 0) => B"00000",
      up_tx_postcursor_15(4 downto 0) => B"00000",
      up_tx_postcursor_2(4 downto 0) => up_tx_postcursor_2(4 downto 0),
      up_tx_postcursor_3(4 downto 0) => up_tx_postcursor_3(4 downto 0),
      up_tx_postcursor_4(4 downto 0) => B"00000",
      up_tx_postcursor_5(4 downto 0) => B"00000",
      up_tx_postcursor_6(4 downto 0) => B"00000",
      up_tx_postcursor_7(4 downto 0) => B"00000",
      up_tx_postcursor_8(4 downto 0) => B"00000",
      up_tx_postcursor_9(4 downto 0) => B"00000",
      up_tx_precursor_0(4 downto 0) => up_tx_precursor_0(4 downto 0),
      up_tx_precursor_1(4 downto 0) => up_tx_precursor_1(4 downto 0),
      up_tx_precursor_10(4 downto 0) => B"00000",
      up_tx_precursor_11(4 downto 0) => B"00000",
      up_tx_precursor_12(4 downto 0) => B"00000",
      up_tx_precursor_13(4 downto 0) => B"00000",
      up_tx_precursor_14(4 downto 0) => B"00000",
      up_tx_precursor_15(4 downto 0) => B"00000",
      up_tx_precursor_2(4 downto 0) => up_tx_precursor_2(4 downto 0),
      up_tx_precursor_3(4 downto 0) => up_tx_precursor_3(4 downto 0),
      up_tx_precursor_4(4 downto 0) => B"00000",
      up_tx_precursor_5(4 downto 0) => B"00000",
      up_tx_precursor_6(4 downto 0) => B"00000",
      up_tx_precursor_7(4 downto 0) => B"00000",
      up_tx_precursor_8(4 downto 0) => B"00000",
      up_tx_precursor_9(4 downto 0) => B"00000",
      up_tx_rate_0(2 downto 0) => up_tx_rate_0(2 downto 0),
      up_tx_rate_1(2 downto 0) => up_tx_rate_1(2 downto 0),
      up_tx_rate_10(2 downto 0) => B"000",
      up_tx_rate_11(2 downto 0) => B"000",
      up_tx_rate_12(2 downto 0) => B"000",
      up_tx_rate_13(2 downto 0) => B"000",
      up_tx_rate_14(2 downto 0) => B"000",
      up_tx_rate_15(2 downto 0) => B"000",
      up_tx_rate_2(2 downto 0) => up_tx_rate_2(2 downto 0),
      up_tx_rate_3(2 downto 0) => up_tx_rate_3(2 downto 0),
      up_tx_rate_4(2 downto 0) => B"000",
      up_tx_rate_5(2 downto 0) => B"000",
      up_tx_rate_6(2 downto 0) => B"000",
      up_tx_rate_7(2 downto 0) => B"000",
      up_tx_rate_8(2 downto 0) => B"000",
      up_tx_rate_9(2 downto 0) => B"000",
      up_tx_rdata_0(15 downto 0) => up_tx_rdata_0(15 downto 0),
      up_tx_rdata_1(15 downto 0) => up_tx_rdata_1(15 downto 0),
      up_tx_rdata_10(15 downto 0) => NLW_inst_up_tx_rdata_10_UNCONNECTED(15 downto 0),
      up_tx_rdata_11(15 downto 0) => NLW_inst_up_tx_rdata_11_UNCONNECTED(15 downto 0),
      up_tx_rdata_12(15 downto 0) => NLW_inst_up_tx_rdata_12_UNCONNECTED(15 downto 0),
      up_tx_rdata_13(15 downto 0) => NLW_inst_up_tx_rdata_13_UNCONNECTED(15 downto 0),
      up_tx_rdata_14(15 downto 0) => NLW_inst_up_tx_rdata_14_UNCONNECTED(15 downto 0),
      up_tx_rdata_15(15 downto 0) => NLW_inst_up_tx_rdata_15_UNCONNECTED(15 downto 0),
      up_tx_rdata_2(15 downto 0) => up_tx_rdata_2(15 downto 0),
      up_tx_rdata_3(15 downto 0) => up_tx_rdata_3(15 downto 0),
      up_tx_rdata_4(15 downto 0) => NLW_inst_up_tx_rdata_4_UNCONNECTED(15 downto 0),
      up_tx_rdata_5(15 downto 0) => NLW_inst_up_tx_rdata_5_UNCONNECTED(15 downto 0),
      up_tx_rdata_6(15 downto 0) => NLW_inst_up_tx_rdata_6_UNCONNECTED(15 downto 0),
      up_tx_rdata_7(15 downto 0) => NLW_inst_up_tx_rdata_7_UNCONNECTED(15 downto 0),
      up_tx_rdata_8(15 downto 0) => NLW_inst_up_tx_rdata_8_UNCONNECTED(15 downto 0),
      up_tx_rdata_9(15 downto 0) => NLW_inst_up_tx_rdata_9_UNCONNECTED(15 downto 0),
      up_tx_ready_0 => up_tx_ready_0,
      up_tx_ready_1 => up_tx_ready_1,
      up_tx_ready_10 => NLW_inst_up_tx_ready_10_UNCONNECTED,
      up_tx_ready_11 => NLW_inst_up_tx_ready_11_UNCONNECTED,
      up_tx_ready_12 => NLW_inst_up_tx_ready_12_UNCONNECTED,
      up_tx_ready_13 => NLW_inst_up_tx_ready_13_UNCONNECTED,
      up_tx_ready_14 => NLW_inst_up_tx_ready_14_UNCONNECTED,
      up_tx_ready_15 => NLW_inst_up_tx_ready_15_UNCONNECTED,
      up_tx_ready_2 => up_tx_ready_2,
      up_tx_ready_3 => up_tx_ready_3,
      up_tx_ready_4 => NLW_inst_up_tx_ready_4_UNCONNECTED,
      up_tx_ready_5 => NLW_inst_up_tx_ready_5_UNCONNECTED,
      up_tx_ready_6 => NLW_inst_up_tx_ready_6_UNCONNECTED,
      up_tx_ready_7 => NLW_inst_up_tx_ready_7_UNCONNECTED,
      up_tx_ready_8 => NLW_inst_up_tx_ready_8_UNCONNECTED,
      up_tx_ready_9 => NLW_inst_up_tx_ready_9_UNCONNECTED,
      up_tx_rst_0 => up_tx_rst_0,
      up_tx_rst_1 => up_tx_rst_1,
      up_tx_rst_10 => '0',
      up_tx_rst_11 => '0',
      up_tx_rst_12 => '0',
      up_tx_rst_13 => '0',
      up_tx_rst_14 => '0',
      up_tx_rst_15 => '0',
      up_tx_rst_2 => up_tx_rst_2,
      up_tx_rst_3 => up_tx_rst_3,
      up_tx_rst_4 => '0',
      up_tx_rst_5 => '0',
      up_tx_rst_6 => '0',
      up_tx_rst_7 => '0',
      up_tx_rst_8 => '0',
      up_tx_rst_9 => '0',
      up_tx_rst_done_0 => up_tx_rst_done_0,
      up_tx_rst_done_1 => up_tx_rst_done_1,
      up_tx_rst_done_10 => NLW_inst_up_tx_rst_done_10_UNCONNECTED,
      up_tx_rst_done_11 => NLW_inst_up_tx_rst_done_11_UNCONNECTED,
      up_tx_rst_done_12 => NLW_inst_up_tx_rst_done_12_UNCONNECTED,
      up_tx_rst_done_13 => NLW_inst_up_tx_rst_done_13_UNCONNECTED,
      up_tx_rst_done_14 => NLW_inst_up_tx_rst_done_14_UNCONNECTED,
      up_tx_rst_done_15 => NLW_inst_up_tx_rst_done_15_UNCONNECTED,
      up_tx_rst_done_2 => up_tx_rst_done_2,
      up_tx_rst_done_3 => up_tx_rst_done_3,
      up_tx_rst_done_4 => NLW_inst_up_tx_rst_done_4_UNCONNECTED,
      up_tx_rst_done_5 => NLW_inst_up_tx_rst_done_5_UNCONNECTED,
      up_tx_rst_done_6 => NLW_inst_up_tx_rst_done_6_UNCONNECTED,
      up_tx_rst_done_7 => NLW_inst_up_tx_rst_done_7_UNCONNECTED,
      up_tx_rst_done_8 => NLW_inst_up_tx_rst_done_8_UNCONNECTED,
      up_tx_rst_done_9 => NLW_inst_up_tx_rst_done_9_UNCONNECTED,
      up_tx_sys_clk_sel_0(1 downto 0) => up_tx_sys_clk_sel_0(1 downto 0),
      up_tx_sys_clk_sel_1(1 downto 0) => up_tx_sys_clk_sel_1(1 downto 0),
      up_tx_sys_clk_sel_10(1 downto 0) => B"00",
      up_tx_sys_clk_sel_11(1 downto 0) => B"00",
      up_tx_sys_clk_sel_12(1 downto 0) => B"00",
      up_tx_sys_clk_sel_13(1 downto 0) => B"00",
      up_tx_sys_clk_sel_14(1 downto 0) => B"00",
      up_tx_sys_clk_sel_15(1 downto 0) => B"00",
      up_tx_sys_clk_sel_2(1 downto 0) => up_tx_sys_clk_sel_2(1 downto 0),
      up_tx_sys_clk_sel_3(1 downto 0) => up_tx_sys_clk_sel_3(1 downto 0),
      up_tx_sys_clk_sel_4(1 downto 0) => B"00",
      up_tx_sys_clk_sel_5(1 downto 0) => B"00",
      up_tx_sys_clk_sel_6(1 downto 0) => B"00",
      up_tx_sys_clk_sel_7(1 downto 0) => B"00",
      up_tx_sys_clk_sel_8(1 downto 0) => B"00",
      up_tx_sys_clk_sel_9(1 downto 0) => B"00",
      up_tx_user_ready_0 => up_tx_user_ready_0,
      up_tx_user_ready_1 => up_tx_user_ready_1,
      up_tx_user_ready_10 => '0',
      up_tx_user_ready_11 => '0',
      up_tx_user_ready_12 => '0',
      up_tx_user_ready_13 => '0',
      up_tx_user_ready_14 => '0',
      up_tx_user_ready_15 => '0',
      up_tx_user_ready_2 => up_tx_user_ready_2,
      up_tx_user_ready_3 => up_tx_user_ready_3,
      up_tx_user_ready_4 => '0',
      up_tx_user_ready_5 => '0',
      up_tx_user_ready_6 => '0',
      up_tx_user_ready_7 => '0',
      up_tx_user_ready_8 => '0',
      up_tx_user_ready_9 => '0',
      up_tx_wdata_0(15 downto 0) => up_tx_wdata_0(15 downto 0),
      up_tx_wdata_1(15 downto 0) => up_tx_wdata_1(15 downto 0),
      up_tx_wdata_10(15 downto 0) => B"0000000000000000",
      up_tx_wdata_11(15 downto 0) => B"0000000000000000",
      up_tx_wdata_12(15 downto 0) => B"0000000000000000",
      up_tx_wdata_13(15 downto 0) => B"0000000000000000",
      up_tx_wdata_14(15 downto 0) => B"0000000000000000",
      up_tx_wdata_15(15 downto 0) => B"0000000000000000",
      up_tx_wdata_2(15 downto 0) => up_tx_wdata_2(15 downto 0),
      up_tx_wdata_3(15 downto 0) => up_tx_wdata_3(15 downto 0),
      up_tx_wdata_4(15 downto 0) => B"0000000000000000",
      up_tx_wdata_5(15 downto 0) => B"0000000000000000",
      up_tx_wdata_6(15 downto 0) => B"0000000000000000",
      up_tx_wdata_7(15 downto 0) => B"0000000000000000",
      up_tx_wdata_8(15 downto 0) => B"0000000000000000",
      up_tx_wdata_9(15 downto 0) => B"0000000000000000",
      up_tx_wr_0 => up_tx_wr_0,
      up_tx_wr_1 => up_tx_wr_1,
      up_tx_wr_10 => '0',
      up_tx_wr_11 => '0',
      up_tx_wr_12 => '0',
      up_tx_wr_13 => '0',
      up_tx_wr_14 => '0',
      up_tx_wr_15 => '0',
      up_tx_wr_2 => up_tx_wr_2,
      up_tx_wr_3 => up_tx_wr_3,
      up_tx_wr_4 => '0',
      up_tx_wr_5 => '0',
      up_tx_wr_6 => '0',
      up_tx_wr_7 => '0',
      up_tx_wr_8 => '0',
      up_tx_wr_9 => '0'
    );
end STRUCTURE;
