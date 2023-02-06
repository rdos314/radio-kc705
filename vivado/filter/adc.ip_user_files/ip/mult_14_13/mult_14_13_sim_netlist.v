// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Thu Feb  2 18:41:17 2023
// Host        : Leif-I7 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               C:/rdos/vivado/filter/adc.runs/mult_14_13_synth_1/mult_14_13_sim_netlist.v
// Design      : mult_14_13
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7k325tffg900-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "mult_14_13,xbip_dsp48_macro_v3_0_17,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "xbip_dsp48_macro_v3_0_17,Vivado 2019.2" *) 
(* NotValidForBitStream *)
module mult_14_13
   (CLK,
    A,
    B,
    P);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF p_intf:pcout_intf:carrycascout_intf:carryout_intf:bcout_intf:acout_intf:concat_intf:d_intf:c_intf:b_intf:a_intf:bcin_intf:acin_intf:pcin_intf:carryin_intf:carrycascin_intf:sel_intf, ASSOCIATED_RESET SCLR:SCLRD:SCLRA:SCLRB:SCLRCONCAT:SCLRC:SCLRM:SCLRP:SCLRSEL, ASSOCIATED_CLKEN CE:CED:CED1:CED2:CED3:CEA:CEA1:CEA2:CEA3:CEA4:CEB:CEB1:CEB2:CEB3:CEB4:CECONCAT:CECONCAT3:CECONCAT4:CECONCAT5:CEC:CEC1:CEC2:CEC3:CEC4:CEC5:CEM:CEP:CESEL:CESEL1:CESEL2:CESEL3:CESEL4:CESEL5, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [13:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [12:0]B;
  (* x_interface_info = "xilinx.com:signal:data:1.0 p_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME p_intf, LAYERED_METADATA undef" *) output [26:0]P;

  wire [13:0]A;
  wire [12:0]B;
  wire CLK;
  wire [26:0]P;
  wire NLW_U0_CARRYCASCOUT_UNCONNECTED;
  wire NLW_U0_CARRYOUT_UNCONNECTED;
  wire [29:0]NLW_U0_ACOUT_UNCONNECTED;
  wire [17:0]NLW_U0_BCOUT_UNCONNECTED;
  wire [47:0]NLW_U0_PCOUT_UNCONNECTED;

  (* C_A_WIDTH = "14" *) 
  (* C_B_WIDTH = "13" *) 
  (* C_CONCAT_WIDTH = "48" *) 
  (* C_CONSTANT_1 = "1" *) 
  (* C_C_WIDTH = "48" *) 
  (* C_D_WIDTH = "18" *) 
  (* C_HAS_A = "1" *) 
  (* C_HAS_ACIN = "0" *) 
  (* C_HAS_ACOUT = "0" *) 
  (* C_HAS_B = "1" *) 
  (* C_HAS_BCIN = "0" *) 
  (* C_HAS_BCOUT = "0" *) 
  (* C_HAS_C = "0" *) 
  (* C_HAS_CARRYCASCIN = "0" *) 
  (* C_HAS_CARRYCASCOUT = "0" *) 
  (* C_HAS_CARRYIN = "0" *) 
  (* C_HAS_CARRYOUT = "0" *) 
  (* C_HAS_CE = "0" *) 
  (* C_HAS_CEA = "0" *) 
  (* C_HAS_CEB = "0" *) 
  (* C_HAS_CEC = "0" *) 
  (* C_HAS_CECONCAT = "0" *) 
  (* C_HAS_CED = "0" *) 
  (* C_HAS_CEM = "0" *) 
  (* C_HAS_CEP = "0" *) 
  (* C_HAS_CESEL = "0" *) 
  (* C_HAS_CONCAT = "0" *) 
  (* C_HAS_D = "0" *) 
  (* C_HAS_INDEP_CE = "0" *) 
  (* C_HAS_INDEP_SCLR = "0" *) 
  (* C_HAS_PCIN = "0" *) 
  (* C_HAS_PCOUT = "0" *) 
  (* C_HAS_SCLR = "0" *) 
  (* C_HAS_SCLRA = "0" *) 
  (* C_HAS_SCLRB = "0" *) 
  (* C_HAS_SCLRC = "0" *) 
  (* C_HAS_SCLRCONCAT = "0" *) 
  (* C_HAS_SCLRD = "0" *) 
  (* C_HAS_SCLRM = "0" *) 
  (* C_HAS_SCLRP = "0" *) 
  (* C_HAS_SCLRSEL = "0" *) 
  (* C_LATENCY = "-1" *) 
  (* C_MODEL_TYPE = "0" *) 
  (* C_OPMODES = "000100100000010100000000" *) 
  (* C_P_LSB = "0" *) 
  (* C_P_MSB = "26" *) 
  (* C_REG_CONFIG = "00000000000011000011000001000100" *) 
  (* C_SEL_WIDTH = "0" *) 
  (* C_TEST_CORE = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "kintex7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  mult_14_13_xbip_dsp48_macro_v3_0_17 U0
       (.A(A),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_U0_ACOUT_UNCONNECTED[29:0]),
        .B(B),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_U0_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_U0_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYOUT(NLW_U0_CARRYOUT_UNCONNECTED),
        .CE(1'b1),
        .CEA(1'b1),
        .CEA1(1'b1),
        .CEA2(1'b1),
        .CEA3(1'b1),
        .CEA4(1'b1),
        .CEB(1'b1),
        .CEB1(1'b1),
        .CEB2(1'b1),
        .CEB3(1'b1),
        .CEB4(1'b1),
        .CEC(1'b1),
        .CEC1(1'b1),
        .CEC2(1'b1),
        .CEC3(1'b1),
        .CEC4(1'b1),
        .CEC5(1'b1),
        .CECONCAT(1'b1),
        .CECONCAT3(1'b1),
        .CECONCAT4(1'b1),
        .CECONCAT5(1'b1),
        .CED(1'b1),
        .CED1(1'b1),
        .CED2(1'b1),
        .CED3(1'b1),
        .CEM(1'b1),
        .CEP(1'b1),
        .CESEL(1'b1),
        .CESEL1(1'b1),
        .CESEL2(1'b1),
        .CESEL3(1'b1),
        .CESEL4(1'b1),
        .CESEL5(1'b1),
        .CLK(CLK),
        .CONCAT({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .P(P),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_U0_PCOUT_UNCONNECTED[47:0]),
        .SCLR(1'b0),
        .SCLRA(1'b0),
        .SCLRB(1'b0),
        .SCLRC(1'b0),
        .SCLRCONCAT(1'b0),
        .SCLRD(1'b0),
        .SCLRM(1'b0),
        .SCLRP(1'b0),
        .SCLRSEL(1'b0),
        .SEL(1'b0));
endmodule

(* C_A_WIDTH = "14" *) (* C_B_WIDTH = "13" *) (* C_CONCAT_WIDTH = "48" *) 
(* C_CONSTANT_1 = "1" *) (* C_C_WIDTH = "48" *) (* C_D_WIDTH = "18" *) 
(* C_HAS_A = "1" *) (* C_HAS_ACIN = "0" *) (* C_HAS_ACOUT = "0" *) 
(* C_HAS_B = "1" *) (* C_HAS_BCIN = "0" *) (* C_HAS_BCOUT = "0" *) 
(* C_HAS_C = "0" *) (* C_HAS_CARRYCASCIN = "0" *) (* C_HAS_CARRYCASCOUT = "0" *) 
(* C_HAS_CARRYIN = "0" *) (* C_HAS_CARRYOUT = "0" *) (* C_HAS_CE = "0" *) 
(* C_HAS_CEA = "0" *) (* C_HAS_CEB = "0" *) (* C_HAS_CEC = "0" *) 
(* C_HAS_CECONCAT = "0" *) (* C_HAS_CED = "0" *) (* C_HAS_CEM = "0" *) 
(* C_HAS_CEP = "0" *) (* C_HAS_CESEL = "0" *) (* C_HAS_CONCAT = "0" *) 
(* C_HAS_D = "0" *) (* C_HAS_INDEP_CE = "0" *) (* C_HAS_INDEP_SCLR = "0" *) 
(* C_HAS_PCIN = "0" *) (* C_HAS_PCOUT = "0" *) (* C_HAS_SCLR = "0" *) 
(* C_HAS_SCLRA = "0" *) (* C_HAS_SCLRB = "0" *) (* C_HAS_SCLRC = "0" *) 
(* C_HAS_SCLRCONCAT = "0" *) (* C_HAS_SCLRD = "0" *) (* C_HAS_SCLRM = "0" *) 
(* C_HAS_SCLRP = "0" *) (* C_HAS_SCLRSEL = "0" *) (* C_LATENCY = "-1" *) 
(* C_MODEL_TYPE = "0" *) (* C_OPMODES = "000100100000010100000000" *) (* C_P_LSB = "0" *) 
(* C_P_MSB = "26" *) (* C_REG_CONFIG = "00000000000011000011000001000100" *) (* C_SEL_WIDTH = "0" *) 
(* C_TEST_CORE = "0" *) (* C_VERBOSITY = "0" *) (* C_XDEVICEFAMILY = "kintex7" *) 
(* ORIG_REF_NAME = "xbip_dsp48_macro_v3_0_17" *) (* downgradeipidentifiedwarnings = "yes" *) 
module mult_14_13_xbip_dsp48_macro_v3_0_17
   (CLK,
    CE,
    SCLR,
    SEL,
    CARRYCASCIN,
    CARRYIN,
    PCIN,
    ACIN,
    BCIN,
    A,
    B,
    C,
    D,
    CONCAT,
    ACOUT,
    BCOUT,
    CARRYOUT,
    CARRYCASCOUT,
    PCOUT,
    P,
    CED,
    CED1,
    CED2,
    CED3,
    CEA,
    CEA1,
    CEA2,
    CEA3,
    CEA4,
    CEB,
    CEB1,
    CEB2,
    CEB3,
    CEB4,
    CECONCAT,
    CECONCAT3,
    CECONCAT4,
    CECONCAT5,
    CEC,
    CEC1,
    CEC2,
    CEC3,
    CEC4,
    CEC5,
    CEM,
    CEP,
    CESEL,
    CESEL1,
    CESEL2,
    CESEL3,
    CESEL4,
    CESEL5,
    SCLRD,
    SCLRA,
    SCLRB,
    SCLRCONCAT,
    SCLRC,
    SCLRM,
    SCLRP,
    SCLRSEL);
  input CLK;
  input CE;
  input SCLR;
  input [0:0]SEL;
  input CARRYCASCIN;
  input CARRYIN;
  input [47:0]PCIN;
  input [29:0]ACIN;
  input [17:0]BCIN;
  input [13:0]A;
  input [12:0]B;
  input [47:0]C;
  input [17:0]D;
  input [47:0]CONCAT;
  output [29:0]ACOUT;
  output [17:0]BCOUT;
  output CARRYOUT;
  output CARRYCASCOUT;
  output [47:0]PCOUT;
  output [26:0]P;
  input CED;
  input CED1;
  input CED2;
  input CED3;
  input CEA;
  input CEA1;
  input CEA2;
  input CEA3;
  input CEA4;
  input CEB;
  input CEB1;
  input CEB2;
  input CEB3;
  input CEB4;
  input CECONCAT;
  input CECONCAT3;
  input CECONCAT4;
  input CECONCAT5;
  input CEC;
  input CEC1;
  input CEC2;
  input CEC3;
  input CEC4;
  input CEC5;
  input CEM;
  input CEP;
  input CESEL;
  input CESEL1;
  input CESEL2;
  input CESEL3;
  input CESEL4;
  input CESEL5;
  input SCLRD;
  input SCLRA;
  input SCLRB;
  input SCLRCONCAT;
  input SCLRC;
  input SCLRM;
  input SCLRP;
  input SCLRSEL;

  wire [13:0]A;
  wire [29:0]ACIN;
  wire [29:0]ACOUT;
  wire [12:0]B;
  wire [17:0]BCIN;
  wire [17:0]BCOUT;
  wire CARRYCASCIN;
  wire CARRYCASCOUT;
  wire CARRYIN;
  wire CARRYOUT;
  wire CLK;
  wire [26:0]P;
  wire [47:0]PCIN;
  wire [47:0]PCOUT;

  (* C_A_WIDTH = "14" *) 
  (* C_B_WIDTH = "13" *) 
  (* C_CONCAT_WIDTH = "48" *) 
  (* C_CONSTANT_1 = "1" *) 
  (* C_C_WIDTH = "48" *) 
  (* C_D_WIDTH = "18" *) 
  (* C_HAS_A = "1" *) 
  (* C_HAS_ACIN = "0" *) 
  (* C_HAS_ACOUT = "0" *) 
  (* C_HAS_B = "1" *) 
  (* C_HAS_BCIN = "0" *) 
  (* C_HAS_BCOUT = "0" *) 
  (* C_HAS_C = "0" *) 
  (* C_HAS_CARRYCASCIN = "0" *) 
  (* C_HAS_CARRYCASCOUT = "0" *) 
  (* C_HAS_CARRYIN = "0" *) 
  (* C_HAS_CARRYOUT = "0" *) 
  (* C_HAS_CE = "0" *) 
  (* C_HAS_CEA = "0" *) 
  (* C_HAS_CEB = "0" *) 
  (* C_HAS_CEC = "0" *) 
  (* C_HAS_CECONCAT = "0" *) 
  (* C_HAS_CED = "0" *) 
  (* C_HAS_CEM = "0" *) 
  (* C_HAS_CEP = "0" *) 
  (* C_HAS_CESEL = "0" *) 
  (* C_HAS_CONCAT = "0" *) 
  (* C_HAS_D = "0" *) 
  (* C_HAS_INDEP_CE = "0" *) 
  (* C_HAS_INDEP_SCLR = "0" *) 
  (* C_HAS_PCIN = "0" *) 
  (* C_HAS_PCOUT = "0" *) 
  (* C_HAS_SCLR = "0" *) 
  (* C_HAS_SCLRA = "0" *) 
  (* C_HAS_SCLRB = "0" *) 
  (* C_HAS_SCLRC = "0" *) 
  (* C_HAS_SCLRCONCAT = "0" *) 
  (* C_HAS_SCLRD = "0" *) 
  (* C_HAS_SCLRM = "0" *) 
  (* C_HAS_SCLRP = "0" *) 
  (* C_HAS_SCLRSEL = "0" *) 
  (* C_LATENCY = "-1" *) 
  (* C_MODEL_TYPE = "0" *) 
  (* C_OPMODES = "000100100000010100000000" *) 
  (* C_P_LSB = "0" *) 
  (* C_P_MSB = "26" *) 
  (* C_REG_CONFIG = "00000000000011000011000001000100" *) 
  (* C_SEL_WIDTH = "0" *) 
  (* C_TEST_CORE = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "kintex7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  mult_14_13_xbip_dsp48_macro_v3_0_17_viv i_synth
       (.A(A),
        .ACIN(ACIN),
        .ACOUT(ACOUT),
        .B(B),
        .BCIN(BCIN),
        .BCOUT(BCOUT),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(CARRYCASCIN),
        .CARRYCASCOUT(CARRYCASCOUT),
        .CARRYIN(CARRYIN),
        .CARRYOUT(CARRYOUT),
        .CE(1'b0),
        .CEA(1'b0),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEA3(1'b0),
        .CEA4(1'b0),
        .CEB(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEB3(1'b0),
        .CEB4(1'b0),
        .CEC(1'b0),
        .CEC1(1'b0),
        .CEC2(1'b0),
        .CEC3(1'b0),
        .CEC4(1'b0),
        .CEC5(1'b0),
        .CECONCAT(1'b0),
        .CECONCAT3(1'b0),
        .CECONCAT4(1'b0),
        .CECONCAT5(1'b0),
        .CED(1'b0),
        .CED1(1'b0),
        .CED2(1'b0),
        .CED3(1'b0),
        .CEM(1'b0),
        .CEP(1'b0),
        .CESEL(1'b0),
        .CESEL1(1'b0),
        .CESEL2(1'b0),
        .CESEL3(1'b0),
        .CESEL4(1'b0),
        .CESEL5(1'b0),
        .CLK(CLK),
        .CONCAT({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .P(P),
        .PCIN(PCIN),
        .PCOUT(PCOUT),
        .SCLR(1'b0),
        .SCLRA(1'b0),
        .SCLRB(1'b0),
        .SCLRC(1'b0),
        .SCLRCONCAT(1'b0),
        .SCLRD(1'b0),
        .SCLRM(1'b0),
        .SCLRP(1'b0),
        .SCLRSEL(1'b0),
        .SEL(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2019.1"
`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="cds_rsa_key", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=64)
`pragma protect key_block
o95kQsykeBnv/6RKTex/4MyOqp3EGnPFH/nv5raMenbKASm/6owCQp4giB3JGq3yU+Peuq4HmH2a
zCDpR2ue0Q==

`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
VB9GXqz76JcxGkDIhWmf/Tvu6ktxli9qmz3kvoomNuowfSnKyyUf21nolwdhnVr1C2+5yMJGWxPZ
BLZG0iRJeqsy39qwM9osyuU+SIaK3ZNZlXHldcb5bqAcCuJ+kdyh182BY5RLREoDcjBSaH6et2y0
nHwnoYvMurbi5069L7o=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
xRZ06DbUma6Yw1PiSnZUG2PGjSadC3LNKsDhEzPo8eyEaE9nHgZw/3DDvJK29nvTv83gI0iUR83s
DsWaX9kx/1Ncn4XbmSdT8+ji+OZrf49Rig/ID8665qlNZBqow90+wIcAD4bOqRrXrA1K59qrwHvT
HjF7LoHC546/c3M96yI1UmGveOEfoOIgajP6XX7KY7mxUrsrAoYckHW83+iWbeBUCWMWQkQHuGlA
pkJa7gi2QS5qK1xo/K1KptSjNKWEcDFKsQLQ0NrqR8Wc3xWjV9RkH6EV4AAjqgx4aW1aiTi6aDCV
R//ORC0dbwb38TBnvY0dK2NwJ9AndoUpVf0ZFg==

`pragma protect key_keyowner="ATRENTA", key_keyname="ATR-SG-2015-RSA-3", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
ctpu7OT3NYFV50M7g3X5OWgzfC+1lvHtpPPrHYvfD4BdZUOZtoWbRVMYSofIc3yuOpx1VVcEmRr/
TnKkV/uYIbG4TaOQ6J02lm6ilU0VHOky/Li1McDu0RZw0Ym3gBtycWQulvxZmJPkYKOdQkolKxS2
jt0O51yRobPY6/N1kQhzEZxou6hMzAUa4xc+wECnWdAy6L4Xa7QaVNQGQYFvi6pXqDdNwgODZGXV
5IthUoYOPE4oo8tmSbvgOpIx9hwhoF2s9j0YUqc9z5WDcrLuIl33wuxjH9d1akOqv6Jbd35TUycY
EQqcSWCRs1KWhT2dlakG8g64BkZHy8Jiv0tc+w==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2019_02", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
KBrCiroMzB0+0nGnzcg92RWUMI8YS6FFqefgILdK30KYEgKgP8lepDeGmJjACZ9cZn7KH7Y56rOZ
3EGE6Ha7toC7ZtEIAJyZd6DO+Tkv/f42zt5Fq4pNzMIbgRDlzMjiEiEnIYrgwku58DE8qUIJ3B9W
2jOTjFiJcu/375a6hszX+ndN4lQcDcn3FIRME2BcbfHSYXv/KeBn/ikpyK99TnHjwjYNKfVU3f1s
8U1dtN43mHPq1V/p7H2k4VgNO66O2TAxqrQLk7ET+p4au9Q8p9kGatxXPKHX45+4TZ+IvLas4jOs
5tUxRs9+HyKayPE8oEuQNe70m5jjSzYyt8AtuQ==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
ljpgiVbqME/DDt2YubRDsiAaUvvd0luRm1Kyn0zXi5Oi5H+daHLhjdtMKs7UXT4hOyMtBPXvIHzO
r3gvIW1qQXCE9n01v8P7aUKDZWCDsuc8k1+1gf6LDZ6q1vDWNFnrEp12ZZOMWzKLj8BUfqSDayNa
cjbp1Qs1t9jdv8TVPvI=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Df6Zc2J6DGn8PimsfKk8mQ+cpGIR1yrpcw5QseDEQJ4mE8uqo8cLRqffFGcLqTX/B1Vnkh1zy8xG
q2t9DwcdlrbPZvTj6RWyWp3oTBVBqAAriOEphkMP775Jrl1gYe/XFWYC8bce89oTVSt9VI8dqzVe
DMMbb0kX66Rabi08xQhUh9Jpf8v6we/rN6jUKKJDGvZaK3mRBx7yzs6QFFk/kzUVNg0OGyiWqITi
+ku5Dvvn4QhDeP6hu9E6Qjw0Q7i23BjvONLiQ5H9kbefLDIA8CwOsmjZ4gggEIYYgBpAIP0Fbt2j
o+kGZlTAq7P7yrZGTKNPS0BKI+JsCX8NJ0OWHg==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
dq7KDgd134IyGuCX1+RhFxXxAPr9vqLex10Nngq3feVDBCLFxJ/JXYEh7jTmUBXZQOdASytF08EH
SO+w1Is1cxQsti/FmNiauEPgjoRq5wsqNMWbCm4flZRONPn8J2PeWlbgolgFaQQEQVS4CCq7CsKj
/rDM/jgVtgnKCkbabtq/ivobGvVa/xOG7V3VkW7ouxzozBspI437g30tRNux4+AQ+Fn8AnBkcA2y
E06hXTFA/DYA5ZKTk1R7S5JbEOyKubRtpN0R9MTQdnZzwCLnNOO3Ew75HG+cqMmieZYwjdlN4Dwl
VUaDYFkm15DHeBfjYc+2SQhYtTsm2W/5dS4XpA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
BWqc+dDoYiIKhgS5+mHGocN3fAaGrBKdpwNLtsaJiTcK3xaMGHEFWyg3jeOmvKCa3rAhd9CvEdmO
DJE2QirFw/HuPc9GNPVPmd44j5gw2GvURGL6zBfaCWmMvNZWe3d28rdmzOLLj8TQz8QWvScA9OKi
1QMqt8Y3cZUvWDrcdS+fI/fjMa8tWkhncAevjOLuanlc7MuLdk7zVIUiPws904K/7bA59ogndSMZ
LcKDwBtFe7GYgr0iw1RdImkoRm7Auiw3NNI2+SMYU739L3mI5jdnOPZhbxfDnr3l3yOIoI5rZlwB
lAHJ2QsZdaTwnIcq5SCFjGzIf4O5H2PsHlmprw==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Nvs/Gid455BsXY+fhbtu5Mdt/Ntc+JPlvOl5Vur+potbUHJboIvQk8fGAhe3ouJbl+YS8q+bcaJj
ebS16+xIzBNP3POtHTfcRdplcbOVzMZnLCGN0NSxywbSQNDgn0BJ7cDZjW78GC4zSMFVfVMgk2bR
RLH9268r+D7f1fIMkiIpa1Hv9U8OQtxYU7Zpmc+F6bpDMz0AiPdn0pSry0PvNL0fNAiM+LeiGb9a
gDRE7eBx2RSyB0veb/tvIo17KZDva6wqylmDwBXrYOqR3bik1OwJY6XHGNQS/k98Kkj8o4DCr/rU
vBj9wkct5N2p2dcMNr6c3w4PaTXwaiW8EDmzgQ==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 30144)
`pragma protect data_block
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
`pragma protect end_protected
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
