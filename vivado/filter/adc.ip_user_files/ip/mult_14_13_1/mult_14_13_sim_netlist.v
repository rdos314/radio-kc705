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
DxsFNvECJf77g//NuotvgaYy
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
