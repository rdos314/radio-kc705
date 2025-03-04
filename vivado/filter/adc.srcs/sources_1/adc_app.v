////////////////////////////////////////////////////////////////////////////////
// RDOS operating system
// Copyright (C) 1988-2020, Leif Ekblad
//
// This program is free software; you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Fouconfig_channelndation; either version 2 of the License, or
// (at your option) any later version. The only exception to this rulef
// is for commercial usage in embedded systems. For information on
// usage in commercial embedded systems, contact embedded@rdos.net
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU General Public License for more details.
//
// You should have received a copy of the GNU General Public License
// along with this program; if not, write to the Free Software
// Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
//
// The author of this program may be contacted at leif@rdos.net
//
// adc_app.v
// ADC module
//
////////////////////////////////////////////////////////////////////////////////

module adc_app (
  input                   rx_reset,
  input                   rx_clk,
  input                   pci_reset,
  input                   pci_clk,
  input                   up_reset,
  input                   up_clk,

  output reg              spi_read,
  output reg              spi_write,
  output reg [11:0]       spi_adr,
  input wire [7:0]        spi_in_data,
  output reg [7:0]        spi_out_data,
  input wire              spi_running,
  input wire              spi_done,

  output reg              tx_control_msg,
  output reg [7:0]        tx_control_index,
  output reg [7:0]        tx_control_data,

  output reg              up_rstn,
  output reg              qpll_rst,

  output wire             adc_rst,
  output wire             adc_user_ready,
  input wire [3:0]        adc_pll_locked,
  input wire [3:0]        adc_rst_done,

  input wire              adc_sync_ok,
  input wire              adc_sync_fail,

  output reg              adc_started,
  output reg              adc_probing,
  output reg              adc_running,

  output wire [2:0]       state,
   
  input wire              adc_en,
  input wire [13:0]       adc_A0,
  input wire [13:0]       adc_A1,
  input wire [13:0]       adc_A2,
  input wire [13:0]       adc_A3,
  input wire [13:0]       adc_B0,
  input wire [13:0]       adc_B1,
  input wire [13:0]       adc_B2,
  input wire [13:0]       adc_B3,
  
  input wire              report_next_address,
  output wire  [47:0]     report_address,
  input wire              report_rd,
  output wire  [127:0]    report_data,
  output reg              report_almost_empty,
  
  output reg              pos_issue,
  output reg [31:0]       pos_adr,
  output reg [31:0]       pos_data,

  output reg              irq,

  input wire [7:0]        bar1_rd_address,
  input wire              bar1_rd,

  output reg [31:0]       bar1_rp_data,
  output reg              bar1_rp,

  input wire [7:0]        bar1_wr_address,
  input wire [31:0]       bar1_wr_data,
  input wire [3:0]        bar1_wr_be,
  input wire              bar1_wr
);

  localparam ST_WAIT = 0;
  localparam ST_IDLE = 1;
  localparam ST_HEADER = 2;
  localparam ST_CHAN = 3;
  localparam ST_PAD = 4;
  localparam ST_RAW = 5;
  localparam ST_IGNORE = 6;

// up domain

  reg [1:0]               up_req_state;
  reg [2:0]               up_curr_state;

  reg [7:0]               up_progr;
  reg [7:0]               up_curr_progr;

  reg [3:0]               up_bar_progr_cnt;
  reg                     up_bar_progr;

  reg                     up_req_start;
  reg                     up_req_stop;
  reg                     up_pend_start;

  reg                     up_adc_started;
  reg                     up_adc_probing;
  reg                     up_adc_running;
  reg                     up_adc_en;
  reg                     up_progr_state;
  
  reg                     up_adc_sync_ok;
  reg                     up_adc_sync_fail;
  
  reg                     up_on_2;
  reg                     up_on_3;

  reg                     up_spi_test_done;
  reg [3:0]               up_pll_rst_cnt; 
  reg [3:0]               up_adc_rst_cnt;
  reg [6:0]               up_adc_user_ready_cnt;  

// pci domain
  
  reg                     pci_en;
  reg                     pci_rd;
  reg                     pci_wr;
  reg                     pci_rd_pend;
  reg                     pci_wr_pend;
  reg  [7:0]              pci_adr;
  reg  [31:0]             pci_in;
  wire [31:0]             pci_out;
  reg  [3:0]              pci_be;

  reg                     pci_ana_req;
  reg  [3:0]              pci_ana_chan;

  reg  [10:0]             pci_pend;
  reg  [1:0]              pci_count;

  reg                     pci_adc_en;
  reg                     pci_req_freeze;
  reg                     pci_ack_freeze;
  
  reg  [26:0]             pci_phys_adr;
  reg  [13:0]             pci_out_pos;
  reg  [13:0]             pci_in_pos;

  reg  [19:0]             pci_pos_phys;

  reg  [15:0]             pci_amp_limit;
  reg  [4:0]              pci_channels;
  reg  [15:0]             pci_phase_limit;

  reg  [31:0]             bar_rp;
  reg                     bar_reply;

  assign report_address[47:21] = pci_phys_adr;
  assign report_address[20:7] = pci_out_pos;
  assign report_address[6:0] = 0;


  reg  [3:0]              pci_wr_delay;
  reg                     pci_block_done;

  reg                     pci_abort;
  reg                     pci_adc_start;
  reg                     pci_adc_stop;
  reg                     pci_adc_on;
  reg                     pci_active;
  reg                     pos_bar_changed;
  reg                     pos_active_changed;

  reg  [15:0]             pci_req_irq;
  reg  [15:0]             pci_irq_delay;

  reg  [3:0]              req_irq;
  reg  [3:0]              delay_irq;

  wire [83:0]             fifo_out;
  reg                     fifo_rd;
  wire                    fifo_empty;
  reg  [3:0]              fifo_count;

  wire [15:0]             pci_amp_A;
  wire [15:0]             pci_amp_B;
  wire [15:0]             pci_phase_A;
  wire [15:0]             pci_phase_B;
  wire [15:0]             pci_phase_diff;
  wire [3:0]              pci_chan;

  assign pci_amp_A = fifo_out[15:0];
  assign pci_amp_B = fifo_out[31:16];
  assign pci_phase_A = fifo_out[47:32];
  assign pci_phase_B = fifo_out[63:48];
  assign pci_phase_diff = fifo_out[79:64];
  assign pci_chan = fifo_out[83:80];

  wire                    pci_report;
  wire [4:0]              pci_report_count;
  wire                    pci_use_A;
  wire [15:0]             pci_phase_avg;
  reg                     pci_read_report;
  wire                    pci_report_done;
  wire [3:0]              pci_report_chan;
  wire [15:0]             pci_report_amp;
  wire [15:0]             pci_report_phase;
  wire [15:0]             pci_report_phase_diff;

  reg                     pci_adc_rd;
  wire [111:0]            pci_adc_data;
  wire                    pci_adc_empty;
  wire                    pci_adc_prog_empty;

  reg  [12:0]             pci_chan5_size;
  reg  [10:0]             pci_adc_thres;

  reg [2:0]               pci_state;

  reg  [63:0]             time_counter;

  reg  [127:0]            bus_in;
  reg                     bus_wr;
  wire                    bus_full;
  wire                    bus_empty;
  wire                    bus_almost_empty;

  reg  [10:0]             pci_raw_count;

  reg                     pci_chan_cached;
  reg  [63:0]             pci_chan_cache;

// rx domain
 
  reg  [10:0]             rx_req;
  reg  [10:0]             rx_init;
  reg  [10:0]             rx_conf;
  reg  [10:0]             rx_pend;
  reg  [10:0]             rx_pend_2;

  reg                     rx_active;
  reg                     rx_active_2;

  reg                     rx_en;
  reg                     rx_wr;
  reg  [5:0]              rx_adr;
  reg  [31:0]             rx_in;
  wire [31:0]             rx_out;

  reg  [83:0]             fifo_in;
  reg                     fifo_wr;
  wire                    fifo_full;

  reg                     rx_req_freeze;
  reg                     rx_pci_req_freeze;
  reg                     rx_ack_freeze;

  wire [10:0]             notify;
  reg  [10:0]             ack;
  reg  [10:0]             pending;

  wire                    adc_fifo_full;
  wire [111:0]            adc_data;

  assign adc_data[13:0] = adc_A0;
  assign adc_data[27:14] = adc_B0;
  assign adc_data[41:28] = adc_A1;
  assign adc_data[55:42] = adc_B1;
  assign adc_data[69:56] = adc_A2;
  assign adc_data[83:70] = adc_B2;
  assign adc_data[97:84] = adc_A3;
  assign adc_data[111:98] = adc_B3;

// channel 0

  reg  [12:0]             chan0_count;
  reg  [29:0]             chan0_incr;

  wire [15:0]             chan0_amp_A;
  wire [15:0]             chan0_amp_B;
  wire [15:0]             chan0_phase_A;
  wire [15:0]             chan0_phase_B;
  wire [15:0]             chan0_phase_diff;

// channel 1

  reg  [12:0]             chan1_count;
  reg  [29:0]             chan1_incr;

  wire [15:0]             chan1_amp_A;
  wire [15:0]             chan1_amp_B;
  wire [15:0]             chan1_phase_A;
  wire [15:0]             chan1_phase_B;
  wire [15:0]             chan1_phase_diff;

// channel 2

  reg  [12:0]             chan2_count;
  reg  [29:0]             chan2_incr;

  wire [15:0]             chan2_amp_A;
  wire [15:0]             chan2_amp_B;
  wire [15:0]             chan2_phase_A;
  wire [15:0]             chan2_phase_B;
  wire [15:0]             chan2_phase_diff;

// channel 3

  reg  [12:0]             chan3_count;
  reg  [29:0]             chan3_incr;

  wire [15:0]             chan3_amp_A;
  wire [15:0]             chan3_amp_B;
  wire [15:0]             chan3_phase_A;
  wire [15:0]             chan3_phase_B;
  wire [15:0]             chan3_phase_diff;

// channel 4

  reg  [12:0]             chan4_count;
  reg  [29:0]             chan4_incr;

  wire [15:0]             chan4_amp_A;
  wire [15:0]             chan4_amp_B;
  wire [15:0]             chan4_phase_A;
  wire [15:0]             chan4_phase_B;
  wire [15:0]             chan4_phase_diff;

// channel 5

  reg  [12:0]             chan5_count;
  reg  [29:0]             chan5_incr;

  wire [15:0]             chan5_amp_A;
  wire [15:0]             chan5_amp_B;
  wire [15:0]             chan5_phase_A;
  wire [15:0]             chan5_phase_B;
  wire [15:0]             chan5_phase_diff;

// channel 6

  reg  [12:0]             chan6_count;
  reg  [29:0]             chan6_incr;

  wire [15:0]             chan6_amp_A;
  wire [15:0]             chan6_amp_B;
  wire [15:0]             chan6_phase_A;
  wire [15:0]             chan6_phase_B;
  wire [15:0]             chan6_phase_diff;

// channel 7

  reg  [12:0]             chan7_count;
  reg  [29:0]             chan7_incr;

  wire [15:0]             chan7_amp_A;
  wire [15:0]             chan7_amp_B;
  wire [15:0]             chan7_phase_A;
  wire [15:0]             chan7_phase_B;
  wire [15:0]             chan7_phase_diff;

// channel 8

  reg  [12:0]             chan8_count;
  reg  [29:0]             chan8_incr;

  wire [15:0]             chan8_amp_A;
  wire [15:0]             chan8_amp_B;
  wire [15:0]             chan8_phase_A;
  wire [15:0]             chan8_phase_B;
  wire [15:0]             chan8_phase_diff;

// channel 9

  reg  [12:0]             chan9_count;
  reg  [29:0]             chan9_incr;

  wire [15:0]             chan9_amp_A;
  wire [15:0]             chan9_amp_B;
  wire [15:0]             chan9_phase_A;
  wire [15:0]             chan9_phase_B;
  wire [15:0]             chan9_phase_diff;

// channel 10

  reg  [12:0]             chan10_count;
  reg  [29:0]             chan10_incr;

  wire [15:0]             chan10_amp_A;
  wire [15:0]             chan10_amp_B;
  wire [15:0]             chan10_phase_A;
  wire [15:0]             chan10_phase_B;
  wire [15:0]             chan10_phase_diff;

// clock domain crossings


 (* ASYNC_REG="TRUE" *)  reg                  adc_started_1;
 (* ASYNC_REG="TRUE" *)  reg                  adc_probing_1;
 (* ASYNC_REG="TRUE" *)  reg                  adc_running_1;

 (* ASYNC_REG="TRUE" *)  reg                  up_adc_en_1;
 (* ASYNC_REG="TRUE" *)  reg                  pci_adc_en_1;
 (* ASYNC_REG="TRUE" *)  reg                  pci_req_freeze_1;
 (* ASYNC_REG="TRUE" *)  reg                  rx_ack_freeze_1;

 (* ASYNC_REG="TRUE" *)  reg                  up_on_1;

 (* ASYNC_REG="TRUE" *)  reg [15:0]           rx_pend_1;
 (* ASYNC_REG="TRUE" *)  reg                  rx_active_1;

 (* ASYNC_REG="TRUE" *)  reg                  adc_sync_ok_1;
 (* ASYNC_REG="TRUE" *)  reg                  adc_sync_fail_1;


  assign adc_rst = up_adc_rst_cnt[3];
  assign adc_user_ready = up_adc_user_ready_cnt[6];

  assign state[0] = up_adc_started;
  assign state[1] = up_adc_probing;
  assign state[2] = up_adc_running;

  assign fifo_reset = !adc_started;

adc_fifo adc_fifo_inst (
  .rst(fifo_reset),                 // input wire rst
  .wr_clk(rx_clk),                  // input wire wr_clk
  .rd_clk(pci_clk),                 // input wire rd_clk
  .din(adc_data),                   // input wire [111 : 0] din
  .wr_en(adc_en),                   // input wire wr_en
  .rd_en(pci_adc_rd),               // input wire rd_en
  .dout(pci_adc_data),              // output wire [111 : 0] dout
  .full(adc_fifo_full),             // output wire full
  .empty(pci_adc_empty),            // output wire empty
  .prog_empty_thresh(pci_adc_thres), // input wire [10:0] empty thresh
  .prog_empty(pci_adc_prog_empty)          // output wire empty
);


fifo_pci fifo_inst (
  .rst(pci_reset),          // input wire rst
  .wr_clk(rx_clk),          // input wire wr_clk
  .rd_clk(pci_clk),         // input wire rd_clk
  .din(fifo_in),            // input wire [83 : 0] din
  .wr_en(fifo_wr),          // input wire wr_en
  .rd_en(fifo_rd),          // input wire rd_en
  .dout(fifo_out),          // output wire [83 : 0] dout
  .full(fifo_full),         // output wire full
  .empty(fifo_empty)        // output wire empty
);

fifo_pci_bus fifo_pci_bus_inst (
  .rst(pci_reset),            // input wire rst
  .clk(pci_clk),              // input wire clk
  .din(bus_in),               // input wire [127 : 0] din
  .wr_en(bus_wr),             // input wire wr_en
  .rd_en(report_rd),          // input wire rd_en
  .dout(report_data),         // output wire [127 : 0] dout
  .empty(bus_empty),          // output wire empty
  .full(bus_full),            // output wire full
  .prog_empty(bus_almost_empty)    // output wire empty
);


bram_signal bram_signal_inst (
  .clka(pci_clk),    // input wire clka
  .ena(pci_en),      // input wire ena
  .wea(pci_wr),      // input wire [0 : 0] wea
  .addra(pci_adr[5:0]), // input wire [5 : 0] addra
  .dina(pci_in),     // input wire [31 : 0] dina
  .douta(pci_out),   // output wire [31 : 0] douta
  .clkb(rx_clk),     // input wire clkb
  .enb(rx_en),       // input wire enb
  .web(rx_wr),       // input wire [0 : 0] web
  .addrb(rx_adr),    // input wire [5 : 0] addrb
  .dinb(rx_in),      // input wire [31 : 0] dinb
  .doutb(rx_out)     // output wire [31 : 0] doutb
);

adc_validate adc_validate_inst (
  .reset(pci_reset),                    // input wire reset
  .clk(pci_clk),                        // input wire clk
  .amp_limit(pci_amp_limit),            // input wire [15:0] amp limit
  .phase_limit(pci_phase_limit),        // input wire [15:0] phase limit
  .min_channels(pci_channels),          // input wire [4:0] min channels
  .run(fifo_rd),                        // input wire run
  .amp_A(pci_amp_A),                    // input wire [15:0] amp_A
  .amp_B(pci_amp_B),                    // input wire [15:0] amp_B
  .phase_A(pci_phase_A),                // input wire [15:0] phase_A
  .phase_B(pci_phase_B),                // input wire [15:0] phase_B
  .phase_diff(pci_phase_diff),          // input wire [15:0] phase_diff
  .chan(pci_chan),                      // input wire [3:0] chan
  .report(pci_report),                  // output wire [0:0] report
  .count(pci_report_count),             // output wire [4:0] count
  .use_A(pci_use_A),                    // output wire [0:0] use_A
  .phase_avg(pci_phase_avg),            // output wire [15:0] phase_avg
  .read_report(pci_read_report),        // input wire [0:0] read report
  .report_done(pci_report_done),        // output wire [0:0] report done
  .report_chan(pci_report_chan),        // output wire [3:0] report_chan
  .report_amp(pci_report_amp),          // output wire [15:0] report_amp
  .report_phase(pci_report_phase),      // output wire [15:0] report_phase
  .report_phase_diff(pci_report_phase_diff)  // output wire [15:0] report_phase_diff
);

adc_ana ana_0 (
    .clk (rx_clk),
    .reset (rx_reset),

    .conf(rx_conf[0]),
    .incr(chan0_incr),
    .count(chan0_count),
    .active(rx_active),
    
    .in_A0(adc_A0),
    .in_A1(adc_A1),
    .in_A2(adc_A2),
    .in_A3(adc_A3),
    .in_B0(adc_B0),
    .in_B1(adc_B1),
    .in_B2(adc_B2),
    .in_B3(adc_B3),

    .ack(ack[0]),  
    .report(notify[0]),
    .amp_A(chan0_amp_A),
    .amp_B(chan0_amp_B),
    .phase_A(chan0_phase_A),
    .phase_B(chan0_phase_B),
    .phase_diff(chan0_phase_diff)
);

adc_ana ana_1 (
    .clk (rx_clk),
    .reset (rx_reset),

    .conf(rx_conf[1]),
    .incr(chan1_incr),
    .count(chan1_count),
    .active(rx_active),    

    .in_A0(adc_A0),
    .in_A1(adc_A1),
    .in_A2(adc_A2),
    .in_A3(adc_A3),
    .in_B0(adc_B0),
    .in_B1(adc_B1),
    .in_B2(adc_B2),
    .in_B3(adc_B3),

    .ack(ack[1]),  
    .report(notify[1]),
    .amp_A(chan1_amp_A),
    .amp_B(chan1_amp_B),
    .phase_A(chan1_phase_A),
    .phase_B(chan1_phase_B),
    .phase_diff(chan1_phase_diff)
);

adc_ana ana_2 (
    .clk (rx_clk),
    .reset (rx_reset),

    .conf(rx_conf[2]),
    .incr(chan2_incr),
    .count(chan2_count),
    .active(rx_active),   

    .in_A0(adc_A0),
    .in_A1(adc_A1),
    .in_A2(adc_A2),
    .in_A3(adc_A3),
    .in_B0(adc_B0),
    .in_B1(adc_B1),
    .in_B2(adc_B2),
    .in_B3(adc_B3),

    .ack(ack[2]),  
    .report(notify[2]),
    .amp_A(chan2_amp_A),
    .amp_B(chan2_amp_B),
    .phase_A(chan2_phase_A),
    .phase_B(chan2_phase_B),
    .phase_diff(chan2_phase_diff)
);

adc_ana ana_3 (
    .clk (rx_clk),
    .reset (rx_reset),

    .conf(rx_conf[3]),
    .incr(chan3_incr),
    .count(chan3_count),
    .active(rx_active),

    .in_A0(adc_A0),
    .in_A1(adc_A1),
    .in_A2(adc_A2),
    .in_A3(adc_A3),
    .in_B0(adc_B0),
    .in_B1(adc_B1),
    .in_B2(adc_B2),
    .in_B3(adc_B3),

    .ack(ack[3]),                                            
    .report(notify[3]),
    .amp_A(chan3_amp_A),
    .amp_B(chan3_amp_B),
    .phase_A(chan3_phase_A),
    .phase_B(chan3_phase_B),
    .phase_diff(chan3_phase_diff)
);

adc_ana ana_4 (
    .clk (rx_clk),
    .reset (rx_reset),

    .conf(rx_conf[4]),
    .incr(chan4_incr),
    .count(chan4_count),
    .active(rx_active),

    .in_A0(adc_A0),
    .in_A1(adc_A1),
    .in_A2(adc_A2),
    .in_A3(adc_A3),
    .in_B0(adc_B0),
    .in_B1(adc_B1),
    .in_B2(adc_B2),
    .in_B3(adc_B3),

    .ack(ack[4]),                                            
    .report(notify[4]),
    .amp_A(chan4_amp_A),
    .amp_B(chan4_amp_B),
    .phase_A(chan4_phase_A),
    .phase_B(chan4_phase_B),
    .phase_diff(chan4_phase_diff)
);

adc_ana ana_5 (
    .clk (rx_clk),
    .reset (rx_reset),

    .conf(rx_conf[5]),
    .incr(chan5_incr),
    .count(chan5_count),
    .active(rx_active),

    .in_A0(adc_A0),
    .in_A1(adc_A1),
    .in_A2(adc_A2),
    .in_A3(adc_A3),
    .in_B0(adc_B0),
    .in_B1(adc_B1),
    .in_B2(adc_B2),
    .in_B3(adc_B3),

    .ack(ack[5]),                                            
    .report(notify[5]),
    .amp_A(chan5_amp_A),
    .amp_B(chan5_amp_B),
    .phase_A(chan5_phase_A),
    .phase_B(chan5_phase_B),
    .phase_diff(chan5_phase_diff)
);

adc_ana ana_6 (
    .clk (rx_clk),
    .reset (rx_reset),

    .conf(rx_conf[6]),
    .incr(chan6_incr),
    .count(chan6_count),
    .active(rx_active),    

    .in_A0(adc_A0),
    .in_A1(adc_A1),
    .in_A2(adc_A2),
    .in_A3(adc_A3),
    .in_B0(adc_B0),
    .in_B1(adc_B1),
    .in_B2(adc_B2),
    .in_B3(adc_B3),

    .ack(ack[6]),                                            
    .report(notify[6]),
    .amp_A(chan6_amp_A),
    .amp_B(chan6_amp_B),
    .phase_A(chan6_phase_A),
    .phase_B(chan6_phase_B),
    .phase_diff(chan6_phase_diff)
);

adc_ana ana_7 (
    .clk (rx_clk),
    .reset (rx_reset),

    .conf(rx_conf[7]),
    .incr(chan7_incr),
    .count(chan7_count),
    .active(rx_active),

    .in_A0(adc_A0),
    .in_A1(adc_A1),
    .in_A2(adc_A2),
    .in_A3(adc_A3),
    .in_B0(adc_B0),
    .in_B1(adc_B1),
    .in_B2(adc_B2),
    .in_B3(adc_B3),

    .ack(ack[7]),                                            
    .report(notify[7]),
    .amp_A(chan7_amp_A),
    .amp_B(chan7_amp_B),
    .phase_A(chan7_phase_A),
    .phase_B(chan7_phase_B),
    .phase_diff(chan7_phase_diff)
);

adc_ana ana_8 (
    .clk (rx_clk),
    .reset (rx_reset),

    .conf(rx_conf[8]),
    .incr(chan8_incr),
    .count(chan8_count),
    .active(rx_active),

    .in_A0(adc_A0),
    .in_A1(adc_A1),
    .in_A2(adc_A2),
    .in_A3(adc_A3),
    .in_B0(adc_B0),
    .in_B1(adc_B1),
    .in_B2(adc_B2),
    .in_B3(adc_B3),

    .ack(ack[8]),                                            
    .report(notify[8]),
    .amp_A(chan8_amp_A),
    .amp_B(chan8_amp_B),
    .phase_A(chan8_phase_A),
    .phase_B(chan8_phase_B),
    .phase_diff(chan8_phase_diff)
);

adc_ana ana_9 (
    .clk (rx_clk),
    .reset (rx_reset),

    .conf(rx_conf[9]),
    .incr(chan9_incr),
    .count(chan9_count),
    .active(rx_active),

    .in_A0(adc_A0),
    .in_A1(adc_A1),
    .in_A2(adc_A2),
    .in_A3(adc_A3),
    .in_B0(adc_B0),
    .in_B1(adc_B1),
    .in_B2(adc_B2),
    .in_B3(adc_B3),

    .ack(ack[9]),                                            
    .report(notify[9]),
    .amp_A(chan9_amp_A),
    .amp_B(chan9_amp_B),
    .phase_A(chan9_phase_A),
    .phase_B(chan9_phase_B),
    .phase_diff(chan9_phase_diff)
);

adc_ana ana_10 (
    .clk (rx_clk),
    .reset (rx_reset),

    .conf(rx_conf[10]),
    .incr(chan10_incr),
    .count(chan10_count),
    .active(rx_active),

    .in_A0(adc_A0),
    .in_A1(adc_A1),
    .in_A2(adc_A2),
    .in_A3(adc_A3),
    .in_B0(adc_B0),
    .in_B1(adc_B1),
    .in_B2(adc_B2),
    .in_B3(adc_B3),

    .ack(ack[10]),                                            
    .report(notify[10]),
    .amp_A(chan10_amp_A),
    .amp_B(chan10_amp_B),
    .phase_A(chan10_phase_A),
    .phase_B(chan10_phase_B),
    .phase_diff(chan10_phase_diff)
);


ila_0 ila_0_inst (
  .clk(pci_clk),                 // input wire clk
  .probe0(pci_adc_start),          // input wire [0:0]
  .probe1(pci_adc_stop),         // input wire [0:0]
  .probe2(pci_adc_on),             // input wire [0:0]
  .probe3(pci_report),             // input wire [0:0]
  .probe4(pci_report_count),       // input wire [4:0]
  .probe5(pci_report_done),       // input wire [0:0]
  .probe6(pci_read_report),       // input wire [0:0]
  .probe7(pci_report_amp),       // input wire [15:0]
  .probe8(pci_report_phase),       // input wire [15:0]
  .probe9(pci_report_phase_diff),       // input wire [15:0]
  .probe10(pci_adc_rd),       // input wire [0:0]
  .probe11(pci_adc_empty),       // input wire [0:0]
  .probe12(pci_adc_prog_empty),       // input wire [0:0]
  .probe13(pci_chan5_size),       // input wire [12:0]
  .probe14(pci_adc_thres),       // input wire [10:0]
  .probe15(pci_chan_cached),          // input wire [0:0]
  .probe16(pci_chan_cache),          // input wire [63:0]
  .probe17(pci_state),          // input wire [2:0]
  .probe18(bus_wr),             // input wire [0:0]
  .probe19(bus_empty),             // input wire [0:0]
  .probe20(bus_full),             // input wire [0:0]
  .probe21(bus_almost_empty),        // input wire [0:0]
  .probe22(bus_in[31:0]),            // input wire [31:0]
  .probe23(bus_in[63:32]),           // input wire [31:0]
  .probe24(bus_in[95:64]),           // input wire [31:0]
  .probe25(bus_in[127:96]),          // input wire [31:0]
  .probe26(pci_raw_count)           // input wire [12:0]
 );


/*

ila_1 ila_1_inst (
  .clk(rx_clk),                 // input wire clk
  .probe0(rx_active),          // input wire [0:0]
  .probe1(pending),             // input wire [10:0]
  .probe2(notify),            // input wire [10:0]
  .probe3(ack),             // input wire [10:0]
  .probe4(fifo_wr),           // input wire [0:0]
  .probe5(fifo_in[15:0]),        // input wire [15:0]
  .probe6(fifo_in[31:16]),       // input wire [15:0]
  .probe7(fifo_in[47:32]),       // input wire [15:0]
  .probe8(fifo_in[63:48]),       // input wire [15:0]
  .probe9(fifo_in[79:64]),       // input wire [15:0]
  .probe10(fifo_in[83:80]),      // input wire [3:0]
  .probe11(rx_req_freeze),       // input wire [0:0]
  .probe12(rx_ack_freeze)        // input wire [0:0]
 );

*/

generate
begin : adc_app

    always @ ( posedge up_clk ) 
    begin
      up_adc_en_1 <= adc_en;
      up_adc_en <= up_adc_en_1;
    end

    always @ ( posedge up_clk )         
    begin
      adc_sync_ok_1 <= adc_sync_ok;
      up_adc_sync_ok <= adc_sync_ok_1;
    end

    always @ ( posedge up_clk ) 
    begin
      adc_sync_fail_1 <= adc_sync_fail;
      up_adc_sync_fail <= adc_sync_fail_1;
    end

    always @ ( posedge up_clk ) 
    begin
      if (up_reset)
      begin
        up_req_start <= 0;
        up_req_stop <= 0;
        up_on_1 <= 0;
        up_on_2 <= 0;
        up_on_3 <= 0;
      end
      else
      begin
        up_on_1 <= pci_adc_on;
        up_on_2 <= up_on_1;
        up_on_3 <= up_on_2;
      
        if (up_on_3 ^ up_on_2)
        begin
          if (up_on_2)
          begin
            up_req_start <= 1;
            up_req_stop <= 0;
          end
          else
          begin
            up_req_start <= 0;
            up_req_stop <= 1;
          end
        end
        else
        begin
          up_req_start <= 0;
          up_req_stop <= 0;
        end
      end
    end

    always @ ( posedge up_clk ) 
    begin
      if (up_reset)
      begin
        spi_write <= 0;
        up_adc_started <= 0;
        up_adc_probing <= 0;
        up_adc_running <= 0;
        up_rstn <= 0;
        qpll_rst <= 0;
        up_pend_start <= 0;
        up_spi_test_done <= 0;
        up_progr_state <= 0;
      end
      else
      begin
        if (up_req_start)
        begin
          up_adc_started <= 0;
          up_adc_probing <= 0;
          up_adc_running <= 0;
          up_spi_test_done <= 0;
          up_rstn <= 0;
          qpll_rst <= 1;
          up_pll_rst_cnt <= 4'h8; 
          up_adc_rst_cnt <= 4'h8;    
          up_adc_user_ready_cnt <= 7'h00;  
          up_pend_start <= 1;
          up_progr_state <= 0;
        end
        else
        begin
          qpll_rst <= 0;

          if (up_req_stop)
          begin
            up_adc_started <= 0;
            up_adc_probing <= 0;
            up_adc_running <= 0;
            up_rstn <= 0;
            up_progr_state <= up_progr_state | 8'h80;
          end
          else
          begin
            up_rstn <= 1;

            if (up_pend_start)
            begin
              if (up_adc_started)
              begin
                if (spi_done)
                begin
                  up_spi_test_done <= 1;
                  spi_write <= 0;
                end

                if (up_spi_test_done)
                begin
                  if (up_pll_rst_cnt[3] == 1'b1) 
                    up_pll_rst_cnt <= up_pll_rst_cnt + 1'b1;

                  if ((up_pll_rst_cnt[3] == 1'b1) || (adc_pll_locked != 4'b1111))
                    up_adc_rst_cnt <= 4'h8; 
                  else 
                    if (up_adc_rst_cnt[3] == 1'b1) 
                      up_adc_rst_cnt <= up_adc_rst_cnt + 1'b1;
 
                  if (up_adc_rst_cnt[3] == 1'b1) 
                    up_adc_user_ready_cnt <= 7'h00;   
                  else 
                  begin
                    if (up_adc_user_ready_cnt[6] == 1'b0) 
                      up_adc_user_ready_cnt <= up_adc_user_ready_cnt + 1'b1;
                    else
                    begin
                      if (adc_rst_done == 4'b1111)
                      begin
                        up_pend_start <= 0;
                        up_adc_probing <= 1;
                        up_progr_state <= up_progr_state | 8'h1;
                      end
                    end
                  end
                end
              end
              else
              begin
                spi_adr <= 12'h550;
                spi_out_data <= 8'h37;
                spi_write <= 1;
                up_adc_started <= 1;
                up_progr_state <= up_progr_state | 8'h2;
              end
            end
            else
            begin
              if (up_adc_en)
              begin
                up_adc_probing <= 0;
          
                if (spi_done)
                  spi_write <= 0;
              end
              else
              begin
                if (up_adc_sync_ok)
                begin
                  spi_adr <= 12'h550;
                  spi_out_data <= 0;  // test mode
                  spi_write <= 1;
                  up_adc_running <= 1;
                  up_progr_state <= up_progr_state | 8'h20;
                end
                else
                begin
                  if (spi_done)
                    spi_write <= 0;
 
                  if (up_adc_sync_fail)
                  begin
                    up_adc_started <= 0;
                    up_adc_probing <= 0;
                    up_progr_state <= up_progr_state | 8'h40;
                  end
                end
              end
            end
          end
        end
      end
    end

    always @ ( posedge up_clk ) 
    begin
      if (up_reset)
      begin
        tx_control_msg <= 0;
        up_curr_state <= 0;
        up_curr_progr <= 0;
        up_bar_progr <= 0;
      end
      else
      begin
        up_curr_progr <= up_progr_state;
        if (up_curr_progr != up_progr_state)
        begin
          tx_control_index <= 1;
          tx_control_data <= up_progr_state;
          tx_control_msg <= 1;
          up_bar_progr <= 1;
          up_bar_progr_cnt <= 0;
        end
        else
        begin
          up_curr_state <= state;
          if (up_curr_state != state)
          begin
            tx_control_index <= 0;
            tx_control_data <= state;
            tx_control_msg <= 1;
          end
          else
          begin
            tx_control_msg <= 0;

            if (up_bar_progr)
            begin
              if (up_bar_progr_cnt[3])
                up_bar_progr <= 0;
              else
                up_bar_progr_cnt <= up_bar_progr_cnt + 1;
            end
          end
        end
      end
    end


  always @ ( posedge pci_clk ) 
  begin
    if (pci_rd)
    begin
      bar1_rp <= 1;
      bar1_rp_data <= pci_out;
    end
    else
    begin
      if (bar_reply)
      begin
        bar1_rp <= 1;
        bar1_rp_data <= bar_rp;
      end
      else
        bar1_rp <= 0;
    end
    pci_rd <= pci_rd_pend;
  end

  always @ ( posedge pci_clk ) 
  begin
    if (pci_reset)
    begin
      pci_en <= 0;
      pci_rd_pend <= 0;
      pci_wr_pend <= 0;
      pci_wr <= 0;
      bar_reply <= 0;
      pci_in_pos <= 0;
      pci_adc_start <= 0;
      pci_adc_stop <= 0;
      pos_bar_changed <= 0;
      pci_req_irq <= 0;
      pci_phys_adr <= 0;
      pci_pos_phys <= 0;
      pci_amp_limit <= 0;
      pci_phase_limit <= 0;
      pci_channels <= 0;
      pci_chan5_size <= 0;
    end
    else
    begin
      if (bar1_wr)
      begin
        bar_reply <= 0;

        if (bar1_wr_address[7:6] == 0)
        begin
          if (bar1_wr_address[5:0] == 6'b010100)
            pci_chan5_size <= bar1_wr_data[12:0];

          pci_adc_start <= 0;
          pci_adc_stop <= 0;
          pci_adr <= bar1_wr_address;
          pci_in <= bar1_wr_data;

          if (bar1_wr_be == 4'b1111)
          begin
            pci_en <= 1;
            pci_rd_pend <= 0;
            pci_wr_pend <= 0;
            pci_wr <= 1;
          end
          else
          begin
            pci_en <= 1;
            pci_rd_pend <= 0;
            pci_wr_pend <= 1;
            pci_wr <= 0;
            pci_be <= bar1_wr_be;
          end
        end
        else
        begin
          if (bar1_wr_address[7:6] == 1)
          begin
            case (bar1_wr_address[5:0])
              0 : pci_phys_adr[10:0] <= bar1_wr_data[31:21];
              1 : pci_phys_adr[26:11] <= bar1_wr_data[15:0];
              2 : 
                begin
                  pci_pos_phys[19:0] <= bar1_wr_data[31:12];
                  pos_bar_changed <= 1;
                end
              3 : pci_in_pos <= bar1_wr_data[20:7];
              4 : 
                begin
                  pos_bar_changed <= 1;
                  if (bar1_wr_data[0])
                    pci_adc_start <= 1;
                  else
                    pci_adc_stop <= 1;
                end
              5 : pci_req_irq <= bar1_wr_data[15:0];
              6 : pci_amp_limit <= bar1_wr_data[15:0];
              7 : pci_phase_limit <= bar1_wr_data[15:0];
              8 : pci_channels <= bar1_wr_data[4:0];
            endcase
          end
        end
      end
      else
      begin
        pci_adc_start <= 0;
        pci_adc_stop <= 0;
        pos_bar_changed <= 0;
        pci_req_irq <= 0;

        if (bar1_rd)
        begin
          if (bar1_rd_address[7:6] == 0)
          begin
            pci_adr <= bar1_rd_address;
            pci_en <= 1;
            pci_rd_pend <= 1;
            pci_wr_pend <= 0;
            pci_wr <= 0;
            bar_reply <= 0;
          end
          else
          begin
            if (bar1_rd_address[7:6] == 1)
            begin
              case (bar1_rd_address[5:0])
                0 : 
                  begin
                    bar_rp[31:21] <= pci_phys_adr[10:0];
                    bar_rp[20:0] <= 0;
                    bar_reply <= 1;
                  end
                1 : 
                  begin
                    bar_rp[31:16] <= 0;
                    bar_rp[15:0] <= pci_phys_adr[26:11];
                    bar_reply <= 1;
                  end
                2 : 
                  begin
                    bar_rp[31:12] <= pci_pos_phys;
                    bar_rp[11:0] <= 0;
                    bar_reply <= 1;
                  end
                3 :
                  begin
                    bar_rp[31:21] <= 0;
                    bar_rp[20:7] <= pci_in_pos;
                    bar_rp[6:0] <= 0;
                    bar_reply <= 1;
                  end                     
                4 :
                  begin
                    bar_rp[31:1] <= 0;
                    bar_rp[0] <= pci_active;
                    bar_reply <= 1;
                  end                     

                5 :
                  begin
                    bar_rp[31:16] <= 0;
                    bar_rp[15:0] <= pci_irq_delay;
                    bar_reply <= 1;
                  end                     
                default: 
                  begin
                    bar_rp <= 0;
                    bar_reply <= 1;
                  end
              endcase
            end
            else
            begin
              bar_rp <= 0;
              bar_reply <= 1;
            end
          end
        end
        else
        begin
          bar_reply <= 0;
          if (pci_wr_pend)
          begin
            if (!pci_be[0])
              pci_in[7:0] <= pci_out[7:0];
              
            if (!pci_be[1])
              pci_in[15:8] <= pci_out[15:8];
          
            if (!pci_be[2])
              pci_in[23:16] <= pci_out[23:16];
            
            if (!pci_be[3])
              pci_in[31:24] <= pci_out[31:24];
              
            pci_en <= 1;
            pci_rd_pend <= 0;
            pci_wr_pend <= 0;
            pci_wr <= 1;
          end
          else
          begin
            pci_en <= 0;
            pci_rd_pend <= 0;
            pci_wr_pend <= 0;
            pci_wr <= 0;
          end
        end
      end
    end
  end

  always @ ( posedge pci_clk ) 
  begin
    if (pci_reset)
    begin
      pci_ana_req <= 0;
    end
    else
    begin
      if (pci_wr)
      begin
        case (pci_adr[1:0])
          3 :
            begin
              pci_ana_req <= 1;
              pci_ana_chan <= pci_adr[5:2];
            end
              
          default : 
            begin
              pci_ana_req <= 0;
            end
        endcase
      end
      else
      begin
        pci_ana_req <= 0;
      end
    end
  end

  always @ ( posedge pci_clk ) 
  begin
    if (pci_reset)
    begin
      pci_pend <= 0;
      pci_count <= 0;
    end
    else
    begin
      if (pci_ana_req)
      begin
        pci_count <= 2'b11;

        case (pci_ana_chan)
          4'h0: pci_pend[0] <= 1;
          4'h1: pci_pend[1] <= 1;
          4'h2: pci_pend[2] <= 1;
          4'h3: pci_pend[3] <= 1;
          4'h4: pci_pend[4] <= 1;
          4'h5: pci_pend[5] <= 1;
          4'h6: pci_pend[6] <= 1;
          4'h7: pci_pend[7] <= 1;
          4'h8: pci_pend[8] <= 1;
          4'h9: pci_pend[9] <= 1;
          4'hA: pci_pend[10] <= 1;
        endcase     
      end
      else
      begin
        if (pci_count)
          pci_count <= pci_count - 1;
        else
          pci_pend <= 0;
      end
    end
  end

  always @ ( posedge pci_clk ) 
  begin
    pci_adc_en_1 <= adc_en;
    pci_adc_en <= pci_adc_en_1;
  end

  always @ ( posedge pci_clk ) 
  begin
    pci_req_freeze_1 <= rx_pci_req_freeze;
    pci_req_freeze <= pci_req_freeze_1;
  end

  always @ ( posedge pci_clk ) 
  begin
    if (pci_reset)
    begin
      pci_adc_on <= 0;
      report_almost_empty <= 1;
    end
    else
    begin
      if (pci_adc_start)
        pci_adc_on <= 1;
      else
      begin
        if (pci_adc_stop | pci_abort)
        begin
          pci_adc_on <= 0;
          report_almost_empty <= 1;
        end
        else
        begin
          if (pci_active)
            report_almost_empty <= 1;
//            report_almost_empty <= bus_almost_empty;
          else
            report_almost_empty <= 1;
        end        
      end
    end
  end

  always @ ( posedge pci_clk ) 
  begin
    if (pci_reset)
    begin
      pci_active <= 0;
      pos_active_changed <= 0;
    end
    else
    begin
      if (pci_adc_en)
      begin
         if (pci_active != pci_adc_on)
         begin
           pci_active <= pci_adc_on;
           pos_active_changed <= 1;
         end
         else
           pos_active_changed <= 0;
      end
      else
      begin
        if (pci_active)
        begin
          pci_active <= 0;
          pos_active_changed <= 1;
        end
        else
          pos_active_changed <= 0;
      end
    end
  end

  always @ ( posedge pci_clk ) 
  begin
    if (pci_reset)
      pci_out_pos <= 0;
    else
    begin
      if (pci_abort)
      begin
        pci_out_pos <= pci_in_pos - 1;
      end
      else
      begin
        if (report_next_address)
          pci_out_pos <= pci_out_pos + 1;
      end
    end
  end

  always @ ( posedge pci_clk ) 
  begin
    if (pci_reset)
      pci_abort <= 0;
    else
    begin
      if (pci_abort)
        pci_abort <= 0;
      else
      begin
        if (pci_in_pos == 14'h000)
        begin
          if (pci_out_pos == 14'h3FFF)
            pci_abort <= 1;
          else
            pci_abort <= 0;
        end
        else
        begin
          if (pci_out_pos + 1 == pci_in_pos)
            pci_abort <= 1;
          else
            pci_abort <= 0;
        end
      end
    end
  end

  always @ ( posedge pci_clk ) 
  begin
    if (pci_reset)
    begin
      irq <= 0;
      delay_irq <= 0;
    end
    else
    begin
      if (req_irq)
        delay_irq <= req_irq;
      else
      begin
        case (delay_irq)
          0 : irq <= 0;
          1 : 
            begin
              irq <= 1;
              delay_irq <= 0;
            end
          default : 
            begin
              irq <= 0;
              delay_irq <= delay_irq - 1;
            end
        endcase
      end
    end
  end

  always @ ( posedge pci_clk ) 
  begin
    if (pci_reset)
    begin
      pci_wr_delay <= 0;
      pci_block_done <= 0;
    end
    else
    begin
      if (report_next_address)
      begin
        pci_block_done <= 0;
        if (pci_out_pos[3:0] == 4'b1111)
          pci_wr_delay <= 15;
        else
          pci_wr_delay <= 0;
      end
      else
      begin
        case (pci_wr_delay)
            0 : pci_block_done <= 0;

            1 : 
              begin
                pci_wr_delay <= 0;
                pci_block_done <= 1;
              end

            default : 
              begin
                pci_wr_delay <= pci_wr_delay - 1;
                pci_block_done <= 0;
              end
        endcase      
      end
    end
  end

  always @ ( posedge pci_clk ) 
  begin
    if (pci_reset)
    begin
      pos_issue <= 0;
      req_irq <= 0;
      pci_irq_delay <= 0;
    end
    else
    begin
      if (pci_pos_phys)
      begin
        if (pos_bar_changed | pos_active_changed)
        begin
          pos_adr[31:12] <= pci_pos_phys;
          pos_adr[11:0] <= 0;
          pos_data[31:2] <= 0;

          if (pci_active)
            pos_data[1:0] <= 2;
          else
          begin  
            if (pci_adc_on)
              pos_data[1:0] <= 1;
            else
              pos_data[1:0] <= 0;
          end  
          pos_issue <= 1;
          req_irq <= 4;

          if (pci_req_irq)
            pci_irq_delay <= pci_req_irq;

        end
        else
        begin
          if (pci_block_done)
          begin
            pos_adr[31:12] <= pci_pos_phys;
            pos_adr[11:0] <= 4;
            pos_data[31:21] <= 0;
            pos_data[20:11] <= pci_out_pos[13:4];
            pos_data[10:0] <= 0;
            pos_issue <= 1;

            case (pci_irq_delay)
              0 : 
                begin
                  if (pci_req_irq)
                    pci_irq_delay <= pci_req_irq;
  
                  req_irq <= 0;
                end
              1 : 
                begin
                  req_irq <= 12;
                  pci_irq_delay <= 0;
                end
              default:
                begin
                  req_irq <= 0;
                  pci_irq_delay <= pci_irq_delay - 1;
                end
            endcase
          end
          else
          begin
            pos_issue <= 0;
            if (pci_req_irq)
              pci_irq_delay <= pci_req_irq;
          end
        end
      end
    end
  end

  always @ ( posedge pci_clk ) 
  begin
    pci_ack_freeze <= fifo_empty;
  end

  always @ ( posedge pci_clk ) 
  begin
    if (pci_reset | fifo_empty)
      fifo_rd <= 0;
    else
    begin
      if (pci_req_freeze)
        fifo_rd <= 1;
      else
        fifo_rd <= 0;
    end
  end

  always @ ( posedge pci_clk ) 
  begin
    if (pci_reset | fifo_empty)
      fifo_count <= 0;
    else
    begin
      if (fifo_rd)
        fifo_count <= fifo_count + 1;
    end
  end

  always @ ( posedge pci_clk ) 
  begin
    if (pci_reset)
      time_counter <= 0;
    else
    begin
      if (pci_active)
        time_counter <= time_counter + 4;
      else
        time_counter <= 0;
    end
  end

  always @ ( posedge pci_clk ) 
  begin
     pci_adc_thres[10] <= 1;

    if (pci_chan5_size)
      pci_adc_thres[9:0] <= pci_chan5_size[12:3] + 36;
    else
      pci_adc_thres[9:0] <= 0;
  end

  always @ ( posedge pci_clk ) 
  begin
    if (pci_reset)
    begin
      pci_state <= ST_WAIT;
      bus_wr <= 0;
      pci_read_report <= 0;
      pci_adc_rd <= 0;
    end
    else
    begin
      case (pci_state)
        ST_WAIT:
          begin
            bus_wr <= 0;
            pci_adc_rd <= 0;
            pci_read_report <= 0;

            if (pci_report_done)
            begin
              if (pci_report)
                pci_state <= ST_IGNORE;
              else
              begin
                if (pci_adc_prog_empty)
                  pci_state <= ST_IDLE;
                else
                  pci_state <= ST_WAIT;
              end
            end
            else
              pci_state <= ST_IGNORE;
          end

        ST_IDLE:
          begin
            bus_wr <= 0;
            pci_read_report <= 0;

            if (pci_report)
            begin
              pci_adc_rd <= 0;

              if (bus_empty)
                pci_state <= ST_HEADER;
              else
                pci_state <= ST_IGNORE;
            end
            else
            begin
              pci_state <= ST_IDLE;

              if (pci_adc_prog_empty)
                pci_adc_rd <= 0;
              else
                pci_adc_rd <= 1;
            end
          end

        ST_HEADER:
          begin
            pci_read_report <= 1;
            pci_adc_rd <= 0;
            pci_state <= ST_CHAN;
            pci_raw_count <= 1;
            pci_chan_cached <= 0;

            bus_wr <= 1;
            bus_in[63:0] <= time_counter;
            bus_in[68:64] <= pci_report_count;
            bus_in[79:69] <= 0;
            bus_in[80] <= pci_use_A;
            bus_in[95:81] <= 0;            
            bus_in[111:96] <= pci_phase_avg;
            bus_in[112] = pci_phase_avg[15];
            bus_in[113] = pci_phase_avg[15];
            bus_in[114] = pci_phase_avg[15];
            bus_in[115] = pci_phase_avg[15];
            bus_in[116] = pci_phase_avg[15];
            bus_in[117] = pci_phase_avg[15];
            bus_in[118] = pci_phase_avg[15];
            bus_in[119] = pci_phase_avg[15];
            bus_in[120] = pci_phase_avg[15];
            bus_in[121] = pci_phase_avg[15];
            bus_in[122] = pci_phase_avg[15];
            bus_in[123] = pci_phase_avg[15];
            bus_in[124] = pci_phase_avg[15];
            bus_in[125] = pci_phase_avg[15];
            bus_in[126] = pci_phase_avg[15];
            bus_in[127] = pci_phase_avg[15];
          end

        ST_CHAN:
          begin
            pci_read_report <= 1;
            pci_adc_rd <= 0;

            if (pci_report_done)
              pci_state <= ST_PAD;
            else
              pci_state <= ST_CHAN;

            if (pci_chan_cached)
            begin
              pci_chan_cached <= 0;

              bus_wr <= 1;
              pci_raw_count <= pci_raw_count + 1;
              bus_in[63:0] <= pci_chan_cache;
              bus_in[67:64] <= pci_report_chan;
              bus_in[79:68] <= 0;
              bus_in[95:80] <= pci_report_amp;
              bus_in[111:96] <= pci_report_phase;
              bus_in[127:112] <= pci_report_phase_diff;
            end
            else
            begin
              pci_chan_cached <= 1;

              bus_wr <= 0;
              pci_chan_cache[3:0] <= pci_report_chan;
              pci_chan_cache[15:4] <= 0;
              pci_chan_cache[31:16] <= pci_report_amp;
              pci_chan_cache[47:32] <= pci_report_phase;
              pci_chan_cache[63:48] <= pci_report_phase_diff;
            end
          end

        ST_PAD:
          begin
            pci_read_report <= 0;
            pci_adc_rd <= 0;
            pci_raw_count <= pci_raw_count + 1;

            if (pci_raw_count == 16)
              pci_state <= ST_RAW;
            else
              pci_state <= ST_PAD;

            bus_wr <= 1;
        
            if (pci_chan_cached)
            begin
              pci_chan_cached <= 0;
              bus_in[63:0] <= pci_chan_cache;
              bus_in[127:64] <= 0;
            end
            else
              bus_in[127:0] <= 0;
          end

        ST_RAW:
          begin
            pci_read_report <= 0;

            if (pci_adc_prog_empty)
            begin
              bus_wr <= 0;
              pci_adc_rd <= 0;
              pci_state <= ST_RAW;
            end
            else
            begin
              if (pci_raw_count == 0)
              begin
                bus_wr <= 0;
                pci_adc_rd <= 0;
                pci_state <= ST_WAIT;
              end
              else
              begin
                pci_raw_count <= pci_raw_count + 1;

                bus_wr <= 1;
                pci_adc_rd <= 1;
                pci_state <= ST_RAW;

                bus_in[13:0] <= pci_adc_data[13:0];
                bus_in[14] <= pci_adc_data[13];
                bus_in[15] <= pci_adc_data[13];

                bus_in[29:16] <= pci_adc_data[27:14];
                bus_in[30] <= pci_adc_data[27];
                bus_in[31] <= pci_adc_data[27];

                bus_in[45:32] <= pci_adc_data[41:28];
                bus_in[46] <= pci_adc_data[41];
                bus_in[47] <= pci_adc_data[41];

                bus_in[61:48] <= pci_adc_data[55:42];
                bus_in[62] <= pci_adc_data[55];
                bus_in[63] <= pci_adc_data[55];

                bus_in[77:64] <= pci_adc_data[69:56];
                bus_in[78] <= pci_adc_data[69];
                bus_in[79] <= pci_adc_data[69];

                bus_in[93:80] <= pci_adc_data[83:70];
                bus_in[94] <= pci_adc_data[83];
                bus_in[95] <= pci_adc_data[83];

                bus_in[109:96] <= pci_adc_data[97:84];
                bus_in[110] <= pci_adc_data[97];
                bus_in[111] <= pci_adc_data[97];

                bus_in[125:112] <= pci_adc_data[111:98];
                bus_in[126] <= pci_adc_data[111];
                bus_in[127] <= pci_adc_data[111];
              end
            end
          end

        ST_IGNORE:
          begin
            bus_wr <= 0;
            pci_adc_rd <= 0;
            pci_read_report <= 1;

            if (pci_report_done)
              pci_state <= ST_WAIT;
            else
              pci_state <= ST_IGNORE;
          end
      endcase
    end
  end

  always @ ( posedge rx_clk ) 
  begin
    adc_started_1 <= up_adc_started;
    adc_started <= adc_started_1;
  end

  always @ ( posedge rx_clk ) 
  begin
    adc_probing_1 <= up_adc_probing;
    adc_probing <= adc_probing_1;
  end

  always @ ( posedge rx_clk ) 
  begin
    adc_running_1 <= up_adc_running;
    adc_running <= adc_running_1;
  end

  always @ ( posedge rx_clk ) 
  begin
    rx_pend_1 <= pci_pend;
    rx_pend_2 <= rx_pend_1;
  end

  always @ ( posedge rx_clk ) 
  begin
    rx_ack_freeze_1 <= pci_ack_freeze;
    rx_ack_freeze <= rx_ack_freeze_1;
  end

  always @ ( posedge rx_clk ) 
  begin
    if (rx_reset)
    begin
      rx_req <= 0;
      rx_pend <= 0;
    end
    else
    begin
      if (rx_conf)
        rx_req <= rx_req & (~rx_conf);
      else
      begin
        rx_pend <= rx_pend_2;
        rx_req <= rx_req | (rx_pend & (rx_pend ^ rx_pend_2));
      end
    end
  end

  always @ ( posedge rx_clk ) 
  begin
    rx_active_1 <= pci_active;
    rx_active_2 <= rx_active_1;
    rx_active <= rx_active_2;
  end

  always @ ( posedge rx_clk ) 
  begin
    if (rx_reset)
    begin
      rx_en <= 0;
      rx_wr <= 0;
      rx_init <= 0;
    end
    else
    begin
      if (rx_en)
      begin
        if (rx_adr[1:0] == 3)
        begin
          rx_en <= 0;
          rx_init <= 0;
        end
        rx_adr <= rx_adr + 1;
      end
      else
      begin
        casex (rx_req)
          11'b00000000000 : 
            begin
              rx_en <= 0;
              rx_init <= 0;
            end

          11'bxxxxxxxxxx1 :
            begin
              rx_en <= 1;
              rx_adr <= 6'h00;
              rx_init[0] <= 1;
            end

          11'bxxxxxxxxx10 :
            begin
              rx_en <= 1;
              rx_adr <= 6'h04;
              rx_init[1] <= 1;
            end

          11'bxxxxxxxx100 :
            begin
              rx_en <= 1;
              rx_adr <= 6'h08;
              rx_init[2] <= 1;
            end

          11'bxxxxxxx1000 :
            begin
              rx_en <= 1;
              rx_adr <= 6'h0C;
              rx_init[3] <= 1;
            end

          11'bxxxxxx10000 :
            begin
              rx_en <= 1;
              rx_adr <= 6'h10;
              rx_init[4] <= 1;
            end

          11'bxxxxx100000 :
            begin
              rx_en <= 1;
              rx_adr <= 6'h14;
              rx_init[5] <= 1;
            end

          11'bxxxx1000000 :
            begin
              rx_en <= 1;
              rx_adr <= 6'h18;
              rx_init[6] <= 1;
            end

          11'bxxx10000000 :
            begin
              rx_en <= 1;
              rx_adr <= 6'h1C;
              rx_init[7] <= 1;
            end

          11'bxx100000000 :
            begin
              rx_en <= 1;
              rx_adr <= 6'h20;
              rx_init[8] <= 1;
            end

          11'bx1000000000 :
            begin
              rx_en <= 1;
              rx_adr <= 6'h24;
              rx_init[9] <= 1;
            end

          11'b10000000000 :
            begin
              rx_en <= 1;
              rx_adr <= 6'h28;
              rx_init[10] <= 1;
            end

          endcase
        end
      end
    end
  end

  always @ ( posedge rx_clk ) 
  begin
    if (rx_reset)
      rx_conf[0] <= 0;
    else
    begin
      if (rx_init[0])
      begin
        case (rx_adr[1:0])
          1 : chan0_count <= rx_out[12:0];
          2 : chan0_incr <= rx_out[31:2];
          3 : rx_conf[0] <= 1;
        endcase
      end
      else
        rx_conf[0] <= 0;
    end
  end

  always @ ( posedge rx_clk ) 
  begin
    if (rx_reset)
      rx_conf[1] <= 0;
    else
    begin
      if (rx_init[1])
      begin
        case (rx_adr[1:0])
          1 : chan1_count <= rx_out[12:0];
          2 : chan1_incr <= rx_out[31:2];
          3 : rx_conf[1] <= 1;
        endcase
      end
      else
        rx_conf[1] <= 0;
    end
  end

  always @ ( posedge rx_clk ) 
  begin
    if (rx_reset)
      rx_conf[2] <= 0;
    else
    begin
      if (rx_init[2])
      begin
        case (rx_adr[1:0])
          1 : chan2_count <= rx_out[12:0];
          2 : chan2_incr <= rx_out[31:2];
          3 : rx_conf[2] <= 1;
        endcase
      end
      else
        rx_conf[2] <= 0;
    end
  end

  always @ ( posedge rx_clk ) 
  begin
    if (rx_reset)
      rx_conf[3] <= 0;
    else
    begin
      if (rx_init[3])
      begin
        case (rx_adr[1:0])
          1 : chan3_count <= rx_out[12:0];
          2 : chan3_incr <= rx_out[31:2];
          3 : rx_conf[3] <= 1;
        endcase
      end
      else
        rx_conf[3] <= 0;
    end
  end

  always @ ( posedge rx_clk ) 
  begin
    if (rx_reset)
      rx_conf[4] <= 0;
    else
    begin
      if (rx_init[4])
      begin
        case (rx_adr[1:0])
          1 : chan4_count <= rx_out[12:0];
          2 : chan4_incr <= rx_out[31:2];
          3 : rx_conf[4] <= 1;
        endcase
      end
      else
        rx_conf[4] <= 0;
    end
  end

  always @ ( posedge rx_clk ) 
  begin
    if (rx_reset)
      rx_conf[5] <= 0;
    else
    begin
      if (rx_init[5])
      begin
        case (rx_adr[1:0])
          1 : chan5_count <= rx_out[12:0];
          2 : chan5_incr <= rx_out[31:2];
          3 : rx_conf[5] <= 1;
        endcase
      end
      else
        rx_conf[5] <= 0;
    end
  end

  always @ ( posedge rx_clk ) 
  begin
    if (rx_reset)
      rx_conf[6] <= 0;
    else
    begin
      if (rx_init[6])
      begin
        case (rx_adr[1:0])
          1 : chan6_count <= rx_out[12:0];
          2 : chan6_incr <= rx_out[31:2];
          3 : rx_conf[6] <= 1;
        endcase
      end
      else
        rx_conf[6] <= 0;
    end
  end

  always @ ( posedge rx_clk ) 
  begin
    if (rx_reset)
      rx_conf[7] <= 0;
    else
    begin
      if (rx_init[7])
      begin
        case (rx_adr[1:0])
          1 : chan7_count <= rx_out[12:0];
          2 : chan7_incr <= rx_out[31:2];
          3 : rx_conf[7] <= 1;
        endcase
      end
      else
        rx_conf[7] <= 0;
    end
  end

  always @ ( posedge rx_clk ) 
  begin
    if (rx_reset)
      rx_conf[8] <= 0;
    else
    begin
      if (rx_init[8])
      begin
        case (rx_adr[1:0])
          1 : chan8_count <= rx_out[12:0];
          2 : chan8_incr <= rx_out[31:2];
          3 : rx_conf[8] <= 1;
        endcase
      end
      else
        rx_conf[8] <= 0;
    end
  end

  always @ ( posedge rx_clk ) 
  begin
    if (rx_reset)
      rx_conf[9] <= 0;
    else
    begin
      if (rx_init[9])
      begin
        case (rx_adr[1:0])
          1 : chan9_count <= rx_out[12:0];
          2 : chan9_incr <= rx_out[31:2];
          3 : rx_conf[9] <= 1;
        endcase
      end
      else
        rx_conf[9] <= 0;
    end
  end

  always @ ( posedge rx_clk ) 
  begin
    if (rx_reset)
      rx_conf[10] <= 0;
    else
    begin
      if (rx_init[10])
      begin
        case (rx_adr[1:0])
          1 : chan10_count <= rx_out[12:0];
          2 : chan10_incr <= rx_out[31:2];
          3 : rx_conf[10] <= 1;
        endcase
      end
      else
        rx_conf[10] <= 0;
    end
  end

  always @ ( posedge rx_clk ) 
  begin
    rx_pci_req_freeze <= rx_req_freeze;
  end

  always @ ( posedge rx_clk ) 
  begin
    if (rx_reset | rx_ack_freeze)
      rx_req_freeze <= 0;
    else
      if (pending == 11'b11111111111)
        rx_req_freeze <= 1;
  end

  always @ ( posedge rx_clk ) 
  begin
    if (rx_reset | rx_req_freeze)
    begin
      fifo_wr <= 0;
      ack <= 0;
      pending <= 0;
    end
    else
    begin
      casex (notify & ~ack)
        11'b00000000000 :
          begin
            fifo_wr <= 0;
            ack <= 0;
          end

        11'b1xxxxxxxxxx : 
          begin
            fifo_in[15:0] <= chan10_amp_A;
            fifo_in[31:16] <= chan10_amp_B;
            fifo_in[47:32] <= chan10_phase_A;
            fifo_in[63:48] <= chan10_phase_B;
            fifo_in[79:64] <= chan10_phase_diff;
            fifo_in[83:80] <= 4'hA;
            fifo_wr <= 1;
            pending[10] <= 1;
            ack <= 11'b10000000000;
          end

        11'b01xxxxxxxxx : 
          begin
            fifo_in[15:0] <= chan9_amp_A;
            fifo_in[31:16] <= chan9_amp_B;
            fifo_in[47:32] <= chan9_phase_A;
            fifo_in[63:48] <= chan9_phase_B;
            fifo_in[79:64] <= chan9_phase_diff;
            fifo_in[83:80] <= 4'h9;
            fifo_wr <= 1;
            pending[9] <= 1;
            ack <= 11'b01000000000;
          end

        11'b001xxxxxxxx : 
          begin
            fifo_in[15:0] <= chan8_amp_A;
            fifo_in[31:16] <= chan8_amp_B;
            fifo_in[47:32] <= chan8_phase_A;
            fifo_in[63:48] <= chan8_phase_B;
            fifo_in[79:64] <= chan8_phase_diff;
            fifo_in[83:80] <= 4'h8;
            fifo_wr <= 1;
            pending[8] <= 1;
            ack <= 11'b00100000000;
          end

        11'b0001xxxxxxx : 
          begin
            fifo_in[15:0] <= chan7_amp_A;
            fifo_in[31:16] <= chan7_amp_B;
            fifo_in[47:32] <= chan7_phase_A;
            fifo_in[63:48] <= chan7_phase_B;
            fifo_in[79:64] <= chan7_phase_diff;
            fifo_in[83:80] <= 4'h7;
            fifo_wr <= 1;
            pending[7] <= 1;
            ack <= 11'b00010000000;
          end

        11'b00001xxxxxx : 
          begin
            fifo_in[15:0] <= chan6_amp_A;
            fifo_in[31:16] <= chan6_amp_B;
            fifo_in[47:32] <= chan6_phase_A;
            fifo_in[63:48] <= chan6_phase_B;
            fifo_in[79:64] <= chan6_phase_diff;
            fifo_in[83:80] <= 4'h6;
            fifo_wr <= 1;
            pending[6] <= 1;
            ack <= 11'b00001000000;
          end

        11'b000001xxxxx : 
          begin
            fifo_in[15:0] <= chan5_amp_A;
            fifo_in[31:16] <= chan5_amp_B;
            fifo_in[47:32] <= chan5_phase_A;
            fifo_in[63:48] <= chan5_phase_B;
            fifo_in[79:64] <= chan5_phase_diff;
            fifo_in[83:80] <= 4'h5;
            fifo_wr <= 1;
            pending[5] <= 1;
            ack <= 11'b00000100000;
          end

        11'b0000001xxxx : 
          begin
            fifo_in[15:0] <= chan4_amp_A;
            fifo_in[31:16] <= chan4_amp_B;
            fifo_in[47:32] <= chan4_phase_A;
            fifo_in[63:48] <= chan4_phase_B;
            fifo_in[79:64] <= chan4_phase_diff;
            fifo_in[83:80] <= 4'h4;
            fifo_wr <= 1;
            pending[4] <= 1;
            ack <= 11'b00000010000;
          end

        11'b00000001xxx : 
          begin
            fifo_in[15:0] <= chan3_amp_A;
            fifo_in[31:16] <= chan3_amp_B;
            fifo_in[47:32] <= chan3_phase_A;
            fifo_in[63:48] <= chan3_phase_B;
            fifo_in[79:64] <= chan3_phase_diff;
            fifo_in[83:80] <= 4'h3;
            fifo_wr <= 1;
            pending[3] <= 1;
            ack <= 11'b00000001000;
          end

        11'b000000001xx : 
          begin
            fifo_in[15:0] <= chan2_amp_A;
            fifo_in[31:16] <= chan2_amp_B;
            fifo_in[47:32] <= chan2_phase_A;
            fifo_in[63:48] <= chan2_phase_B;
            fifo_in[79:64] <= chan2_phase_diff;
            fifo_in[83:80] <= 4'h2;
            fifo_wr <= 1;
            pending[2] <= 1;
            ack <= 11'b00000000100;
          end

        11'b0000000001x : 
          begin
            fifo_in[15:0] <= chan1_amp_A;
            fifo_in[31:16] <= chan1_amp_B;
            fifo_in[47:32] <= chan1_phase_A;
            fifo_in[63:48] <= chan1_phase_B;
            fifo_in[79:64] <= chan1_phase_diff;
            fifo_in[83:80] <= 4'h1;
            fifo_wr <= 1;
            pending[1] <= 1;
            ack <= 11'b00000000010;
          end

        11'b00000000001 : 
          begin
            fifo_in[15:0] <= chan0_amp_A;
            fifo_in[31:16] <= chan0_amp_B;
            fifo_in[47:32] <= chan0_phase_A;
            fifo_in[63:48] <= chan0_phase_B;
            fifo_in[79:64] <= chan0_phase_diff;
            fifo_in[83:80] <= 4'h0;
            fifo_wr <= 1;
            pending[0] <= 1;
            ack <= 11'b00000000001;
          end
      endcase
    end
  end

endgenerate

endmodule
