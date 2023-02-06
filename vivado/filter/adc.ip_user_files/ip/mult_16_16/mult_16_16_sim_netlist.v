// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Wed Jan 18 22:34:16 2023
// Host        : Leif-I7 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top mult_16_16 -prefix
//               mult_16_16_ square_sim_netlist.v
// Design      : square
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7k325tffg900-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "square,xbip_dsp48_macro_v3_0_17,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "xbip_dsp48_macro_v3_0_17,Vivado 2019.2" *) 
(* NotValidForBitStream *)
module mult_16_16
   (CLK,
    A,
    B,
    P);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF p_intf:pcout_intf:carrycascout_intf:carryout_intf:bcout_intf:acout_intf:concat_intf:d_intf:c_intf:b_intf:a_intf:bcin_intf:acin_intf:pcin_intf:carryin_intf:carrycascin_intf:sel_intf, ASSOCIATED_RESET SCLR:SCLRD:SCLRA:SCLRB:SCLRCONCAT:SCLRC:SCLRM:SCLRP:SCLRSEL, ASSOCIATED_CLKEN CE:CED:CED1:CED2:CED3:CEA:CEA1:CEA2:CEA3:CEA4:CEB:CEB1:CEB2:CEB3:CEB4:CECONCAT:CECONCAT3:CECONCAT4:CECONCAT5:CEC:CEC1:CEC2:CEC3:CEC4:CEC5:CEM:CEP:CESEL:CESEL1:CESEL2:CESEL3:CESEL4:CESEL5, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [15:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [15:0]B;
  (* x_interface_info = "xilinx.com:signal:data:1.0 p_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME p_intf, LAYERED_METADATA undef" *) output [31:0]P;

  wire [15:0]A;
  wire [15:0]B;
  wire CLK;
  wire [31:0]P;
  wire NLW_U0_CARRYCASCOUT_UNCONNECTED;
  wire NLW_U0_CARRYOUT_UNCONNECTED;
  wire [29:0]NLW_U0_ACOUT_UNCONNECTED;
  wire [17:0]NLW_U0_BCOUT_UNCONNECTED;
  wire [47:0]NLW_U0_PCOUT_UNCONNECTED;

  (* C_A_WIDTH = "16" *) 
  (* C_B_WIDTH = "16" *) 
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
  (* C_P_MSB = "31" *) 
  (* C_REG_CONFIG = "00000000000011000011000001000100" *) 
  (* C_SEL_WIDTH = "0" *) 
  (* C_TEST_CORE = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "kintex7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  mult_16_16_xbip_dsp48_macro_v3_0_17 U0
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

(* C_A_WIDTH = "16" *) (* C_B_WIDTH = "16" *) (* C_CONCAT_WIDTH = "48" *) 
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
(* C_P_MSB = "31" *) (* C_REG_CONFIG = "00000000000011000011000001000100" *) (* C_SEL_WIDTH = "0" *) 
(* C_TEST_CORE = "0" *) (* C_VERBOSITY = "0" *) (* C_XDEVICEFAMILY = "kintex7" *) 
(* downgradeipidentifiedwarnings = "yes" *) 
module mult_16_16_xbip_dsp48_macro_v3_0_17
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
  input [15:0]A;
  input [15:0]B;
  input [47:0]C;
  input [17:0]D;
  input [47:0]CONCAT;
  output [29:0]ACOUT;
  output [17:0]BCOUT;
  output CARRYOUT;
  output CARRYCASCOUT;
  output [47:0]PCOUT;
  output [31:0]P;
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

  wire [15:0]A;
  wire [29:0]ACIN;
  wire [29:0]ACOUT;
  wire [15:0]B;
  wire [17:0]BCIN;
  wire [17:0]BCOUT;
  wire CARRYCASCIN;
  wire CARRYCASCOUT;
  wire CARRYIN;
  wire CARRYOUT;
  wire CLK;
  wire [31:0]P;
  wire [47:0]PCIN;
  wire [47:0]PCOUT;

  (* C_A_WIDTH = "16" *) 
  (* C_B_WIDTH = "16" *) 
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
  (* C_P_MSB = "31" *) 
  (* C_REG_CONFIG = "00000000000011000011000001000100" *) 
  (* C_SEL_WIDTH = "0" *) 
  (* C_TEST_CORE = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "kintex7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  mult_16_16_xbip_dsp48_macro_v3_0_17_viv i_synth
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
UM7oJfbQft4I7i4le8fdWw/1l+N1+1BXAIvXMR8HDE2rAAgMZtOWsbWFqvvNFYjmrEvpzEBj+Cke
L1bO7TBhUbblL/t/ISYnAIOm1UUFcekV0c0G0ZUujJTs7gAQ1vKrqngFsfHxA4NXiuYPMj+Hxx1Z
iEkeceBKokh86bBUQWlIG2tAkT9n8PbNFJ4JrMILwrpm27KXC/l3AT3tYoHfwo47K8CxqMwTgUFW
S6PctsaSQ1PvFG77MARP8xkvEPumV/darTH8jFRRTMJjSfrVd+kCsOMTMirhl9g1xmfnBK7ees/8
SXkXWkOrpbBz133Xp+yemvCNZdhomG84H39TFg==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
gMOPADvrsd8r12jxtA/6XoWKeDaOuVRmGj1S/T5VxUUsbU2fVygtUhcBzI3/6keC70kyPEoGigc5
Gs23Ge4LnSpnkk62kMYRi3vpqPpe2tvSKws54yZYP0jAUD0+yVvzA6oKOCnJAQ3vgDcgndLHrnsE
noMPyp89rqFBNfGxrpicNw6o0+3FXnySLA4tSIGKVXckjrh0NpuTh8xlmtcFKb/vM3/0WrqBxr35
aIQhGgTr43m12/1jfzv6DX5BoWbhd69XDNmCF472ke6UXEVaVl/SbTm1EmRJymK61DYHkPavEqsp
j17xXpUHcWk6Ddb08JoRVGD+UCXWabQM6WY+mQ==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 30224)
`pragma protect data_block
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
LqbWDNix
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
