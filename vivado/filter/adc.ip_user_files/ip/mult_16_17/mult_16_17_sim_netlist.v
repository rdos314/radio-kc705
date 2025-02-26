// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Wed Feb 26 20:09:19 2025
// Host        : DESKTOP-SA3FM6F running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               C:/radio/vivado/filter/adc.runs/mult_16_17_synth_1/mult_16_17_sim_netlist.v
// Design      : mult_16_17
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7k325tffg900-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "mult_16_17,xbip_dsp48_macro_v3_0_17,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "xbip_dsp48_macro_v3_0_17,Vivado 2019.2" *) 
(* NotValidForBitStream *)
module mult_16_17
   (CLK,
    A,
    B,
    P);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF p_intf:pcout_intf:carrycascout_intf:carryout_intf:bcout_intf:acout_intf:concat_intf:d_intf:c_intf:b_intf:a_intf:bcin_intf:acin_intf:pcin_intf:carryin_intf:carrycascin_intf:sel_intf, ASSOCIATED_RESET SCLR:SCLRD:SCLRA:SCLRB:SCLRCONCAT:SCLRC:SCLRM:SCLRP:SCLRSEL, ASSOCIATED_CLKEN CE:CED:CED1:CED2:CED3:CEA:CEA1:CEA2:CEA3:CEA4:CEB:CEB1:CEB2:CEB3:CEB4:CECONCAT:CECONCAT3:CECONCAT4:CECONCAT5:CEC:CEC1:CEC2:CEC3:CEC4:CEC5:CEM:CEP:CESEL:CESEL1:CESEL2:CESEL3:CESEL4:CESEL5, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [15:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [16:0]B;
  (* x_interface_info = "xilinx.com:signal:data:1.0 p_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME p_intf, LAYERED_METADATA undef" *) output [32:0]P;

  wire [15:0]A;
  wire [16:0]B;
  wire CLK;
  wire [32:0]P;
  wire NLW_U0_CARRYCASCOUT_UNCONNECTED;
  wire NLW_U0_CARRYOUT_UNCONNECTED;
  wire [29:0]NLW_U0_ACOUT_UNCONNECTED;
  wire [17:0]NLW_U0_BCOUT_UNCONNECTED;
  wire [47:0]NLW_U0_PCOUT_UNCONNECTED;

  (* C_A_WIDTH = "16" *) 
  (* C_B_WIDTH = "17" *) 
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
  (* C_P_MSB = "32" *) 
  (* C_REG_CONFIG = "00000000000011000011000001000100" *) 
  (* C_SEL_WIDTH = "0" *) 
  (* C_TEST_CORE = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "kintex7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  mult_16_17_xbip_dsp48_macro_v3_0_17 U0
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

(* C_A_WIDTH = "16" *) (* C_B_WIDTH = "17" *) (* C_CONCAT_WIDTH = "48" *) 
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
(* C_P_MSB = "32" *) (* C_REG_CONFIG = "00000000000011000011000001000100" *) (* C_SEL_WIDTH = "0" *) 
(* C_TEST_CORE = "0" *) (* C_VERBOSITY = "0" *) (* C_XDEVICEFAMILY = "kintex7" *) 
(* ORIG_REF_NAME = "xbip_dsp48_macro_v3_0_17" *) (* downgradeipidentifiedwarnings = "yes" *) 
module mult_16_17_xbip_dsp48_macro_v3_0_17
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
  input [16:0]B;
  input [47:0]C;
  input [17:0]D;
  input [47:0]CONCAT;
  output [29:0]ACOUT;
  output [17:0]BCOUT;
  output CARRYOUT;
  output CARRYCASCOUT;
  output [47:0]PCOUT;
  output [32:0]P;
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
  wire [16:0]B;
  wire [17:0]BCIN;
  wire [17:0]BCOUT;
  wire CARRYCASCIN;
  wire CARRYCASCOUT;
  wire CARRYIN;
  wire CARRYOUT;
  wire CLK;
  wire [32:0]P;
  wire [47:0]PCIN;
  wire [47:0]PCOUT;

  (* C_A_WIDTH = "16" *) 
  (* C_B_WIDTH = "17" *) 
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
  (* C_P_MSB = "32" *) 
  (* C_REG_CONFIG = "00000000000011000011000001000100" *) 
  (* C_SEL_WIDTH = "0" *) 
  (* C_TEST_CORE = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "kintex7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  mult_16_17_xbip_dsp48_macro_v3_0_17_viv i_synth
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
YZ0KkDN6fK7juKg80hJ5YaZLIPwVSnHSRVVg0svy6RMlBULznSUVE3DQ35I3G0hD7KU4x4wm10UU
4eM/vuerj960WpGYtk6ZSIy1+/aUy7qOZYzjTpOtd+es/P0lrGhx3fuNF6MBcweC5Ro2nZdHC6mX
8CeubqsvtbQj+ybadUeDzRBXulucIRcGYeUsDsCUMUlNPRh1Li0YWWlyV1Y1HH0VmKpY+9U6q8FJ
fD9f7MHcIm8LPQCq+z/onYjBtKbQ92CQlMBkKLO70kdSEb9mgvnAOSbqSZF1ChRVXQ89JmKzMdrN
HIhZQEemWpMn2GQze8xfER0GFKUe/Mc/kwJIPA==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
QZY3rCVnMKrFc5736HFDQmL5hceI+p/WVW+b70Pxzwh6XxhW3N/4eM7YEnBbo+1bEDZoPbd9JQQC
LAT7XWA4/rKMiweq9loi7iw9GW0lyVe6DEGtRKG8DLAALs2wD6oD0/YHgZd1HcOqeWdOOLOX9JA5
klbn4TQTVtQ1+iL6MU8OaumhtoOm3CbBhg6GoUONjPSzp6xEq5pgTQtoP3U3wiufjyttZMcfDiuH
76GCblMmsO6oWLPAXrqVS/yg5TnPY1t/qPDuYXOTafhQta3VoRe4YrqhvyWR+Gr6uJsD5imfArlu
gL9p/q7ELZsd7TP108uBmoAyH0i+498jRXxuqQ==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 29856)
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
