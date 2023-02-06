// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Thu Feb  2 18:41:16 2023
// Host        : Leif-I7 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top mult_14_13 -prefix
//               mult_14_13_ mult_14_13_sim_netlist.v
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
(* downgradeipidentifiedwarnings = "yes" *) 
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
M5UywTtOKAJ7yiKsd3DJxkscLjYQKxNnkYbA7M8VX6iwqQQlZCj7W+uIBZ0FxAhksjXrS8u22hg8
HDJn5V5eYT8MsEqN+6H96J8fmpmd/zpUQXVhV3KvBH3qzvzH/L9qzRop8mHNYY7A4p11iDxbVnnV
KNuDEezV+c72TJ6C1enD+wfM8cZgY36Me5AJIOzn/R/O8sjl4FZvbwx63nFHLukllo13SSVLnIZU
0/wrRE7y8evFc1iGlbn4zPoqUxmu4I2JzGw3Tn0uE+4PI8CULYSUUnBAafWjhS+ujfwIgcEtKoQ7
C2Vgkk9/ilM5h7urpf1lw/2ILlOsDduAfWzD6g==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
IMPO70Mfqa4dw21Si+azymQsbYbzRrTDyuvAVxKxBjthSY06mAlGDAa7gPAbclwP9EcYBBA+x+pm
rt3dL0WASs5hJb1lvFjqhXhBAyyADEOHv3IWkKPEugdXeDhwhAjK8/JPTQyHPmZnMJPOFb21XreR
jojdJKOTMfQ+4zPRV3GKlxIjKVhgiBo/gbJ+rhvwIUAf50La/fE4675jNz5UmzBtbyAA9eTQrbAE
0NTNHn+39mhVnmbZeQBedTeMUnAV5L2xJmY+Vaz+s2ifVzSbeeZaDZZjZ4hSGMPlHL/FTSo5A3IP
mnI8Ql8TMw7tUjf+BylmWHYg5pHSTfddSlQZoA==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 30464)
`pragma protect data_block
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
V/3Ec22L+UQtkX0E+lwYTlXS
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
