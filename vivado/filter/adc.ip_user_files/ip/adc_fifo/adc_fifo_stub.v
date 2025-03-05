// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Tue Mar  4 17:51:15 2025
// Host        : DESKTOP-SA3FM6F running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub -rename_top adc_fifo -prefix
//               adc_fifo_ adc_fifo_stub.v
// Design      : adc_fifo
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7k325tffg900-2
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "fifo_generator_v13_2_5,Vivado 2019.2" *)
module adc_fifo(rst, wr_clk, rd_clk, din, wr_en, rd_en, 
  prog_empty_thresh, dout, full, empty, prog_empty, wr_rst_busy, rd_rst_busy)
/* synthesis syn_black_box black_box_pad_pin="rst,wr_clk,rd_clk,din[111:0],wr_en,rd_en,prog_empty_thresh[10:0],dout[111:0],full,empty,prog_empty,wr_rst_busy,rd_rst_busy" */;
  input rst;
  input wr_clk;
  input rd_clk;
  input [111:0]din;
  input wr_en;
  input rd_en;
  input [10:0]prog_empty_thresh;
  output [111:0]dout;
  output full;
  output empty;
  output prog_empty;
  output wr_rst_busy;
  output rd_rst_busy;
endmodule
