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
WCMzZi7r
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
