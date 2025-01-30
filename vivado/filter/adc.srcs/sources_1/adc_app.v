////////////////////////////////////////////////////////////////////////////////
// RDOS operating system
// Copyright (C) 1988-2020, Leif Ekblad
//
// This program is free software; you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Fouconfig_channelndation; either version 2 of the License, or
// (at your option) any later version. The only exception to this rule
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
  
  input wire              filt_next_address,
  output wire  [47:0]     filt_address,
  input wire              filt_rd,
  output wire  [127:0]    filt_data,
  output wire             filt_almost_empty,
  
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
  
  reg  [26:0]             pci_phys_adr;
  reg  [13:0]             pci_out_pos;
  reg  [13:0]             pci_in_pos;

  reg  [19:0]             pci_pos_phys;

  reg  [31:0]             bar_rp;
  reg                     bar_reply;

  assign filt_address[47:21] = pci_phys_adr;
  assign filt_address[20:7] = pci_out_pos;
  assign filt_address[6:0] = 0;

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

  reg  [3:0]              pos_req_issue;
  reg  [3:0]              pos_delay_issue;

// rx domain

  reg  [63:0]             time_counter;
 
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

  wire [10:0]             notify;
  reg                     freeze;
  wire [10:0]             completed;
  reg  [10:0]             avg;

  reg  [10:0]             read;
  reg  [95:0]             chan_data;
  reg  [63:0]             q_data;
  reg                     chan_read;
  reg  [3:0]              curr_chan;
  reg  [4:0]              chan_size;

  reg  [8:0]              poll_pos;
  reg                     read_out;
  reg                     data_done;
  reg  [8:0]              data_pos;

  reg [127:0]             fifo_in;
  reg                     fifo_wr;
  wire                    fifo_full;

  wire [3:0]              curr_size;
  reg  [7:0]              remain_size;

  assign curr_size = notify[0] + notify[1] + notify[2] + notify[3] + notify[4] + notify[5] + notify[6] + notify[7] + notify[8] + notify[9] + notify[10];


// channel 0

  reg  [13:0]             chan0_count;
  reg  [29:0]             chan0_incr;

  wire [16:0]             chan0_amp;
  reg  [4:0]              chan0_size;
  wire [15:0]             chan0_level;
  wire [95:0]             chan0_data;

  reg  [4:0]              chan0_curr_size;
  reg  [16:0]             chan0_curr_amp;

// channel 1

  reg  [13:0]             chan1_count;
  reg  [29:0]             chan1_incr;

  wire [16:0]             chan1_amp;
  reg  [4:0]              chan1_size;
  wire [15:0]             chan1_level;
  wire [95:0]             chan1_data;

  reg  [4:0]              chan1_curr_size;
  reg  [16:0]             chan1_curr_amp;

// channel 2

  reg  [13:0]             chan2_count;
  reg  [29:0]             chan2_incr;

  wire [16:0]             chan2_amp;
  reg  [4:0]              chan2_size;
  wire [15:0]             chan2_level;
  wire [95:0]             chan2_data;

  reg  [4:0]              chan2_curr_size;
  reg  [16:0]             chan2_curr_amp;

// channel 3

  reg  [13:0]             chan3_count;
  reg  [29:0]             chan3_incr;

  wire [16:0]             chan3_amp;
  reg  [4:0]              chan3_size;
  wire [15:0]             chan3_level;
  wire [95:0]             chan3_data;

  reg  [4:0]              chan3_curr_size;
  reg  [16:0]             chan3_curr_amp;

// channel 4

  reg  [13:0]             chan4_count;
  reg  [29:0]             chan4_incr;

  wire [16:0]             chan4_amp;
  reg  [4:0]              chan4_size;
  wire [15:0]             chan4_level;
  wire [95:0]             chan4_data;

  reg  [4:0]              chan4_curr_size;
  reg  [16:0]             chan4_curr_amp;

// channel 5

  reg  [13:0]             chan5_count;
  reg  [29:0]             chan5_incr;

  wire [16:0]             chan5_amp;
  reg  [4:0]              chan5_size;
  wire [15:0]             chan5_level;
  wire [95:0]             chan5_data;

  reg  [4:0]              chan5_curr_size;
  reg  [16:0]             chan5_curr_amp;

// channel 6

  reg  [13:0]             chan6_count;
  reg  [29:0]             chan6_incr;

  wire [16:0]             chan6_amp;
  reg  [4:0]              chan6_size;
  wire [15:0]             chan6_level;
  wire [95:0]             chan6_data;

  reg  [4:0]              chan6_curr_size;
  reg  [16:0]             chan6_curr_amp;

// channel 7

  reg  [13:0]             chan7_count;
  reg  [29:0]             chan7_incr;

  wire [16:0]             chan7_amp;
  reg [4:0]               chan7_size;
  wire [15:0]             chan7_level;
  wire [95:0]             chan7_data;

  reg  [4:0]              chan7_curr_size;
  reg  [16:0]             chan7_curr_amp;

// channel 8

  reg  [13:0]             chan8_count;
  reg  [29:0]             chan8_incr;

  wire [16:0]             chan8_amp;
  reg  [4:0]              chan8_size;
  wire [15:0]             chan8_level;
  wire [95:0]             chan8_data;

  reg  [4:0]              chan8_curr_size;
  reg  [16:0]             chan8_curr_amp;

// channel 9

  reg  [13:0]             chan9_count;
  reg  [29:0]             chan9_incr;

  wire [16:0]             chan9_amp;
  reg  [4:0]              chan9_size;
  wire [15:0]             chan9_level;
  wire [95:0]             chan9_data;

  reg  [4:0]              chan9_curr_size;
  reg  [16:0]             chan9_curr_amp;

// channel 10

  reg  [13:0]             chan10_count;
  reg  [29:0]             chan10_incr;

  wire [16:0]             chan10_amp;
  reg  [4:0]              chan10_size;
  wire [15:0]             chan10_level;
  wire [95:0]             chan10_data;

  reg  [4:0]              chan10_curr_size;
  reg  [16:0]             chan10_curr_amp;


// clock domain crossings


 (* ASYNC_REG="TRUE" *)  reg                  adc_started_1;
 (* ASYNC_REG="TRUE" *)  reg                  adc_probing_1;
 (* ASYNC_REG="TRUE" *)  reg                  adc_running_1;

 (* ASYNC_REG="TRUE" *)  reg                  up_adc_en_1;
 (* ASYNC_REG="TRUE" *)  reg                  pci_adc_en_1;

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

fifo_pci fifo_inst (
  .rst(pci_reset),          // input wire rst
  .wr_clk(rx_clk),          // input wire wr_clk
  .rd_clk(pci_clk),         // input wire rd_clk
  .din(fifo_in),            // input wire [127 : 0] din
  .wr_en(fifo_wr),          // input wire wr_en
  .rd_en(filt_rd),          // input wire rd_en
  .dout(filt_data),         // output wire [127 : 0] dout
  .full(fifo_full),         // output wire full
  .empty(),                 // output wire empty
  .prog_empty(filt_almost_empty) // output wire empty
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
    
    .report(notify[0]),
    .amp(chan0_amp),

    .read(read[0]),
    .data(chan0_data)
);

ana_avg avg_0 (
    .clk (rx_clk),
    .reset (rx_reset),

    .amp(chan0_curr_amp),
    .add(avg[0]),
    .clear(freeze),
    .avg_amp(chan0_level),
    .completed(completed[0])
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

    .report(notify[1]),
    .amp(chan1_amp),

    .read(read[1]),
    .data(chan1_data)
);

ana_avg avg_1 (
    .clk (rx_clk),
    .reset (rx_reset),

    .amp(chan1_curr_amp),
    .add(avg[1]),
    .clear(freeze),
    .avg_amp(chan1_level),
    .completed(completed[1])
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
    
    .report(notify[2]),
    .amp(chan2_amp),

    .read(read[2]),
    .data(chan2_data)
);

ana_avg avg_2 (
    .clk (rx_clk),
    .reset (rx_reset),

    .amp(chan2_curr_amp),
    .add(avg[2]),
    .clear(freeze),
    .avg_amp(chan2_level),
    .completed(completed[2])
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
            
    .report(notify[3]),
    .amp(chan3_amp),

    .read(read[3]),
    .data(chan3_data)
);

ana_avg avg_3 (
    .clk (rx_clk),
    .reset (rx_reset),

    .amp(chan3_curr_amp),
    .add(avg[3]),
    .clear(freeze),
    .avg_amp(chan3_level),
    .completed(completed[3])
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
        
    .report(notify[4]),
    .amp(chan4_amp),

    .read(read[4]),
    .data(chan4_data)
);

ana_avg avg_4 (
    .clk (rx_clk),
    .reset (rx_reset),

    .amp(chan4_curr_amp),
    .add(avg[4]),
    .clear(freeze),
    .avg_amp(chan4_level),
    .completed(completed[4])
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
                
    .report(notify[5]),
    .amp(chan5_amp),

    .read(read[5]),
    .data(chan5_data)
);

ana_avg avg_5 (
    .clk (rx_clk),
    .reset (rx_reset),

    .amp(chan5_curr_amp),
    .add(avg[5]),
    .clear(freeze),
    .avg_amp(chan5_level),
    .completed(completed[5])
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
                    
    .report(notify[6]),
    .amp(chan6_amp),

    .read(read[6]),
    .data(chan6_data)
);

ana_avg avg_6 (
    .clk (rx_clk),
    .reset (rx_reset),

    .amp(chan6_curr_amp),
    .add(avg[6]),
    .clear(freeze),
    .avg_amp(chan6_level),
    .completed(completed[6])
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
                    
    .report(notify[7]),
    .amp(chan7_amp),

    .read(read[7]),
    .data(chan7_data)
);

ana_avg avg_7 (
    .clk (rx_clk),
    .reset (rx_reset),

    .amp(chan7_curr_amp),
    .add(avg[7]),
    .clear(freeze),
    .avg_amp(chan7_level),
    .completed(completed[7])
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
                            
    .report(notify[8]),
    .amp(chan8_amp),

    .read(read[8]),
    .data(chan8_data)
);

ana_avg avg_8 (
    .clk (rx_clk),
    .reset (rx_reset),

    .amp(chan8_curr_amp),
    .add(avg[8]),
    .clear(freeze),
    .avg_amp(chan8_level),
    .completed(completed[8])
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
                                    
    .report(notify[9]),
    .amp(chan9_amp),

    .read(read[9]),
    .data(chan9_data)
);

ana_avg avg_9 (
    .clk (rx_clk),
    .reset (rx_reset),

    .amp(chan9_curr_amp),
    .add(avg[9]),
    .clear(freeze),
    .avg_amp(chan9_level),
    .completed(completed[9])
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
                                            
    .report(notify[10]),
    .amp(chan10_amp),

    .read(read[10]),
    .data(chan10_data)
);

ana_avg avg_10 (
    .clk (rx_clk),
    .reset (rx_reset),

    .amp(chan10_curr_amp),
    .add(avg[10]),
    .clear(freeze),
    .avg_amp(chan10_level),
    .completed(completed[10])
);

/*
ila_2 ila_2_inst (
  .clk(pci_clk),                 // input wire clk
  .probe0(pci_ana_req),          // input wire [0:0]
  .probe1(pci_ana_chan),         // input wire [3:0]
  .probe2(pci_pend),             // input wire [15:0]
  .probe3(pci_count),            // input wire [1:0]
  .probe4(pci_init),             // input wire [15:0]
  .probe5(chan0_phys),           // input wire [47:0]
  .probe6(chan0_adr),            // input wire [47:0]
  .probe7(chan0_ack_pos),        // input wire [20:0]
  .probe8(chan1_phys),           // input wire [47:0]
  .probe9(chan1_adr),            // input wire [47:0]
  .probe10(chan1_ack_pos),       // input wire [20:0]
  .probe11(pci_req),             // input wire [15:0]
  .probe12(pci_clear),           // input wire [15:0]
  .probe13(pci_adc_en),          // input wire [15:0]
  .probe14(pci_on),              // input wire [15:0]
  .probe15(pci_stop),            // input wire [15:0]
  .probe16(pci_active),          // input wire [15:0]
  .probe17(pci_adc_on),          // input wire [0:0]
  .probe18(report),              // input wire [0:0]
  .probe19(adr),                 // input wire [47:0]
  .probe20(d_0),                 // input wire [127:0]
  .probe21(d_1),                 // input wire [127:0]
  .probe22(d_2),                 // input wire [127:0]
  .probe23(d_3)                  // input wire [127:0]
 );
 */


/*
ila_2 ila_2_inst (
  .clk(rx_clk),                  // input wire clk
  .probe0(rx_req),               // input wire [15:0]
  .probe1(rx_init),              // input wire [15:0]
  .probe2(rx_conf),              // input wire [15:0]
  .probe3(rx_pend),              // input wire [15:0]
  .probe4(rx_active_2),          // input wire [15:0]
  .probe5(rx_active_3),          // input wire [15:0]
  .probe6(rx_stop),              // input wire [15:0]
  .probe7(rx_en),                // input wire [0:0]
  .probe8(rx_adr),               // input wire [7:0]
  .probe9(rx_out),               // input wire [31:0]
  .probe10(chan0_incr),          // input wire [29:0]
  .probe11(chan0_count),         // input wire [13:0]
  .probe12(chan1_incr),          // input wire [29:0]
  .probe13(chan1_count),         // input wire [13:0]
  .probe14(adc_sync_ok),         // input wire [0:0]
  .probe15(adc_sync_fail)        // input wire [0:0]
);
*/

/*
ila_3 ila_3_inst (
  .clk(up_clk),                  // input wire clk
  .probe0(up_req_state),         // input wire [1:0]
  .probe1(up_curr_state),        // input wire [2:0]
  .probe2(up_progr),             // input wire [7:0]
  .probe3(up_curr_progr),        // input wire [7:0]
  .probe4(up_bar_progr_cnt),     // input wire [3:0]
  .probe5(up_bar_progr),         // input wire [0:0]
  .probe6(up_req_start),         // input wire [0:0]
  .probe7(up_req_stop),          // input wire [0:0]
  .probe8(up_pend_start),        // input wire [0:0]
  .probe9(up_adc_started),       // input wire [0:0]
  .probe10(up_adc_probing),      // input wire [0:0]
  .probe11(up_adc_running),      // input wire [0:0]
  .probe12(up_adc_en),           // input wire [0:0]
  .probe13(up_progr_state),      // input wire [0:0]
  .probe14(up_adc_sync_ok),      // input wire [0:0]
  .probe15(up_adc_sync_fail),    // input wire [0:0]
  .probe16(up_on_1),             // input wire [0:0]
  .probe17(up_on_2),             // input wire [0:0]
  .probe18(up_on_3),             // input wire [0:0]
  .probe19(spi_read),            // input wire [0:0]
  .probe20(spi_write),           // input wire [0:0]
  .probe21(spi_adr),             // input wire [11:0]
  .probe22(spi_in_data),         // input wire [7:0]
  .probe23(spi_out_data),        // input wire [7:0]
  .probe24(spi_running),         // input wire [0:0]
  .probe25(spi_done),            // input wire [0:0]
  .probe26(up_spi_test_done),    // input wire [0:0]
  .probe27(up_pll_rst_cnt),      // input wire [3:0]
  .probe28(adc_pll_locked),      // input wire [3:0]
  .probe29(up_adc_rst_cnt),      // input wire [3:0]
  .probe30(up_adc_user_ready_cnt), // input wire [6:0]
  .probe31(qpll_rst),            // input wire [0:0]
  .probe32(up_rstn),             // input wire [0:0]
  .probe33(adc_rst),             // input wire [0:0]
  .probe34(adc_user_ready),      // input wire [0:0]
  .probe35(adc_rst_done)         // input wire [3:0]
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
    end
    else
    begin
      if (bar1_wr)
      begin
        bar_reply <= 0;

        if (bar1_wr_address[7:6] == 0)
        begin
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
            case (bar1_rd_address[5:2])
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
              case (bar1_rd_address[5:2])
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
    if (pci_reset)
      pci_adc_on <= 0;
    else
    begin
      if (pci_adc_start)
        pci_adc_on <= 1;
      else
      begin
        if (pci_adc_stop | pci_abort)
          pci_adc_on <= 0;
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
    begin
      pci_out_pos <= 0;
      pci_abort <= 0;
    end
    else
    begin
      if (filt_next_address)
      begin
        if (pci_out_pos + 1 == pci_in_pos)
          pci_abort <= 1;
        else
        begin
          pci_out_pos <= pci_out_pos + 1;
          pci_abort <= 0;
        end
      end
      else
        pci_abort <= 0;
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
      pos_issue <= 0;
      pos_delay_issue <= 0;
    end
    else
    begin
      if (pos_req_issue)
        pos_delay_issue <= pos_req_issue;
      else
      begin
        case (pos_delay_issue)
          0 : pos_issue <= 0;
          1 : 
            begin
              pos_issue <= 1;
              pos_delay_issue <= 0;
            end
          default : 
            begin
              pos_issue <= 0;
              pos_delay_issue <= pos_delay_issue - 1;
            end
        endcase
      end
    end
  end

  always @ ( posedge pci_clk ) 
  begin
    if (pci_reset)
    begin
      pos_req_issue <= 0;
      pci_irq_delay <= 0;
      req_irq <= 0;
    end
    else
    begin
      if (pci_pos_phys)
      begin
        if (filt_next_address)
        begin
          if (pci_out_pos[2:0] == 0)
          begin
            case (pci_irq_delay)
              0 : 
                begin
                  if (pci_req_irq)
                    pci_irq_delay <= pci_req_irq;

                  req_irq <= 0;

                  if (pci_out_pos[6:3] == 0)
                  begin
                    pos_adr[31:12] <= pci_pos_phys;
                    pos_adr[11:0] <= 4;
                    pos_data[31:21] <= 0;
                    pos_data[20:7] <= pci_out_pos;
                    pos_data[6:0] <= 0;
                    pos_req_issue <= 9;
                  end
                  else
                    pos_req_issue <= 0;
                end
              1 : 
                begin
                  req_irq <= 12;
                  pci_irq_delay <= 0;

                  pos_adr[31:12] <= pci_pos_phys;
                  pos_adr[11:0] <= 4;
                  pos_data[31:21] <= 0;
                  pos_data[20:7] <= pci_out_pos;
                  pos_data[6:0] <= 0;
                  pos_req_issue <= 9;
               end
             default:
                begin
                  pos_req_issue <= 0;
                  req_irq <= 0;
                  pci_irq_delay <= pci_irq_delay - 1;
                end
            endcase
          end
          else
          begin
            if (pci_req_irq)
              pci_irq_delay <= pci_req_irq;
  
            pos_req_issue <= 0;
            req_irq <= 0;
          end
        end
        else
        begin
          if (pci_req_irq)
            pci_irq_delay <= pci_req_irq;

          if (pos_bar_changed | pos_active_changed)
          begin
            pos_adr[31:12] <= pci_pos_phys;
            pos_adr[11:0] <= 0;
            pos_data[31:2] <= 0;
  
            if (pci_adc_start)
               pos_data[1:0] <= 1;
            else
            begin
              if (pci_adc_stop)
                pos_data[1:0] <= 3;
              else
              begin
                if (pci_active)
                  pos_data[1:0] <= 2;
                else
                  pos_data[1:0] <= 0;
              end
            end  

            pos_req_issue <= 2;
            req_irq <= 4;
          end
          else
          begin
            pos_req_issue <= 0;
            req_irq <= 0;
          end
        end
      end
      else
      begin
        pos_req_issue <= 0;
        req_irq <= 0;
      end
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
      time_counter <= 0;
    else
    begin
      if (rx_active)
        time_counter <= time_counter + 1;
      else
        time_counter <= 0;
    end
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
          1 : chan0_count <= rx_out[15:0];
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
          1 : chan1_count <= rx_out[15:0];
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
          1 : chan2_count <= rx_out[15:0];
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
          1 : chan3_count <= rx_out[15:0];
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
          1 : chan4_count <= rx_out[15:0];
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
          1 : chan5_count <= rx_out[15:0];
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
          1 : chan6_count <= rx_out[15:0];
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
          1 : chan7_count <= rx_out[15:0];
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
          1 : chan8_count <= rx_out[15:0];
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
          1 : chan9_count <= rx_out[15:0];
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
          1 : chan10_count <= rx_out[15:0];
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
    if (rx_reset)
    begin
      avg <= 0;
    end
    else
    begin
      if (rx_active)
      begin
        chan0_curr_amp <= chan0_amp;
        chan1_curr_amp <= chan1_amp;
        chan2_curr_amp <= chan2_amp;
        chan3_curr_amp <= chan3_amp;
        chan4_curr_amp <= chan4_amp;
        chan5_curr_amp <= chan5_amp;
        chan6_curr_amp <= chan6_amp;
        chan7_curr_amp <= chan7_amp;
        chan8_curr_amp <= chan8_amp;
        chan9_curr_amp <= chan9_amp;
        chan10_curr_amp <= chan10_amp;

        avg <= notify;
      end
      else
        avg <= 0;
    end
  end

  always @ ( posedge rx_clk ) 
  begin
    if (rx_reset)
    begin
      remain_size = 162;
      freeze <= 0;
    end
    else
    begin
      if (rx_active)
      begin
        if (remain_size < curr_size)
        begin
          chan0_curr_size <= notify[0];
          chan1_curr_size <= notify[1];
          chan2_curr_size <= notify[2];
          chan3_curr_size <= notify[3];
          chan4_curr_size <= notify[4];
          chan5_curr_size <= notify[5];
          chan6_curr_size <= notify[6];
          chan7_curr_size <= notify[7];
          chan8_curr_size <= notify[8];
          chan9_curr_size <= notify[9];
          chan10_curr_size <= notify[10];

          chan0_size <= chan0_curr_size;
          chan1_size <= chan1_curr_size;
          chan2_size <= chan2_curr_size;
          chan3_size <= chan3_curr_size;
          chan4_size <= chan4_curr_size;
          chan5_size <= chan5_curr_size;
          chan6_size <= chan6_curr_size;
          chan7_size <= chan7_curr_size;
          chan8_size <= chan8_curr_size;
          chan9_size <= chan9_curr_size;
          chan10_size <= chan10_curr_size;

          remain_size <= 162 - curr_size;          
          freeze <= 1;
        end
        else
        begin
          chan0_curr_size <= chan0_curr_size + notify[0];
          chan1_curr_size <= chan1_curr_size + notify[1];
          chan2_curr_size <= chan2_curr_size + notify[2];
          chan3_curr_size <= chan3_curr_size + notify[3];
          chan4_curr_size <= chan4_curr_size + notify[4];
          chan5_curr_size <= chan5_curr_size + notify[5];
          chan6_curr_size <= chan6_curr_size + notify[6];
          chan7_curr_size <= chan7_curr_size + notify[7];
          chan8_curr_size <= chan8_curr_size + notify[8];
          chan9_curr_size <= chan9_curr_size + notify[9];
          chan10_curr_size <= chan10_curr_size + notify[10];

          remain_size <= remain_size - curr_size;          
          freeze <= 0;
        end
      end
      else
      begin
        remain_size = 162;
        freeze <= 0;
      end
    end
  end

  always @ ( posedge rx_clk ) 
  begin
    if (freeze | rx_reset)
    begin
      data_done <= 0;
      data_pos <= 0;
      read <= 0;
      curr_chan <= 0;
      chan_size <= 0;
      fifo_wr <= 0;

      if (freeze)
        read_out <= 1;
      else
        read_out <= 0;
    end
    else
    begin
      if (read_out)
      begin
        case (data_pos[8:2])
          0 :
            begin
              fifo_in[63:0] <= time_counter;
              fifo_in[68:64] <= chan0_size;
              fifo_in[79:69] <= 0;
              fifo_in[84:80] <= chan1_size;
              fifo_in[95:85] <= 0;
              fifo_in[100:96] <= chan2_size;
              fifo_in[111:101] <= 0;
              fifo_in[116:112] <= chan3_size;
              fifo_in[127:117] <= 0;
              data_pos <= 4;
              fifo_wr <= 1;
              read <= 0;
            end

          1 :
            begin
              if (completed[0])
              begin
                fifo_in[4:0] <= chan4_size;
                fifo_in[15:5] <= 0;
                fifo_in[20:16] <= chan5_size;
                fifo_in[31:21] <= 0;
                fifo_in[36:32] <= chan6_size;
                fifo_in[47:37] <= 0;
                fifo_in[52:48] <= chan7_size;
                fifo_in[63:53] <= 0;
                fifo_in[68:64] <= chan8_size;
                fifo_in[79:69] <= 0;
                fifo_in[84:80] <= chan9_size;
                fifo_in[95:85] <= 0;
                fifo_in[100:96] <= chan10_size;
                fifo_in[111:101] <= 0;
                fifo_in[127:112] <= chan0_level;
                data_pos <= 8;
                fifo_wr <= 1;
              end
              else
                fifo_wr <= 0;
            end

          2 :
            begin
              if (completed[8:1] == 8'b11111111)
              begin
                fifo_in[15:0] <= chan1_level;
                fifo_in[31:16] <= chan2_level;
                fifo_in[47:32] <= chan3_level;
                fifo_in[63:48] <= chan4_level;
                fifo_in[79:64] <= chan5_level;
                fifo_in[95:80] <= chan6_level;
                fifo_in[111:96] <= chan7_level;
                fifo_in[127:112] <= chan8_level;
                data_pos <= 12;
                fifo_wr <= 1;
              end
              else
                fifo_wr <= 0;
            end

          3 :
            begin
              if (completed[10:9] == 2'b11)
              begin
                fifo_in[15:0] <= chan9_level;
                fifo_in[31:16] <= chan10_level;
                fifo_in[127:32] <= 0;
                data_pos <= 16;
                fifo_wr <= 1;
              end
              else
                fifo_wr <= 0;
            end

          4 :
            begin
              fifo_in[127:0] <= 0;
              data_pos <= 20;
              fifo_wr <= 1;
            end

          5 :
            begin
              fifo_in[127:0] <= 0;
              data_pos <= 24;
              fifo_wr <= 1;
              chan_size <= chan0_size;
              chan_data <= chan0_data;
            end
          
          default:
            begin
              if (data_done)
              begin
                read <= 0;
                fifo_wr <= 1;

                if (data_pos[8:2] == 7'b1111111)
                  read_out <= 0;

                case (data_pos[1:0])
                  0: 
                    begin
                      fifo_in <= 0;
                      data_pos <= data_pos + 4;
                    end
                  1:
                    begin
                      fifo_in[31:0] <= q_data[31:0];
                      fifo_in[127:32] <= 0;
                      data_pos <= data_pos + 3;
                    end
                  2:
                    begin
                      fifo_in[63:0] <= q_data[63:0];
                      fifo_in[127:64] <= 0;
                      data_pos <= data_pos + 2;
                    end
                  3:
                    begin
                      fifo_in[127:96] <= 0;
                      data_pos <= data_pos + 1;
                    end
                endcase
              end
              else
              begin
                if (chan_size)
                begin
                  read <= 1 << curr_chan;

                  if (chan_size >= 3)
                  begin
                    data_pos <= data_pos + 3;
                    chan_size <= chan_size - 3;

                    case (curr_chan)
                      0 : chan_data <= chan0_data;
                      1 : chan_data <= chan1_data;
                      2 : chan_data <= chan2_data;
                      3 : chan_data <= chan3_data;
                      4 : chan_data <= chan4_data;
                      5 : chan_data <= chan5_data;
                      6 : chan_data <= chan6_data;
                      7 : chan_data <= chan7_data;
                      8 : chan_data <= chan8_data;
                      9 : chan_data <= chan9_data;
                      10 : chan_data <= chan10_data;
                    endcase
                  end
                  else
                  begin
                    data_pos <= data_pos + chan_size;
                    chan_size <= 0;
                  end
                end
                else
                begin
                  read <= 0;

                  curr_chan <= curr_chan + 1;
                  case (curr_chan)
                    0 : 
                      begin
                        chan_size <= chan1_size;
                        chan_data <= chan1_data;
                      end
                    1 : 
                      begin
                        chan_size <= chan2_size;
                        chan_data <= chan2_data;
                      end
                    2 : 
                      begin
                        chan_size <= chan3_size;
                        chan_data <= chan3_data;
                      end
                    3 : 
                      begin
                        chan_size <= chan4_size;
                        chan_data <= chan4_data;
                      end
                    4 : 
                      begin
                        chan_size <= chan5_size;
                        chan_data <= chan5_data;
                      end
                    5 : 
                      begin
                        chan_size <= chan6_size;
                        chan_data <= chan6_data;
                      end
                    6 : 
                      begin
                        chan_size <= chan7_size;
                        chan_data <= chan7_data;
                      end
                    7 : 
                      begin
                        chan_size <= chan8_size;
                        chan_data <= chan8_data;
                      end
                    8 : 
                      begin
                        chan_size <= chan9_size;
                        chan_data <= chan9_data;
                      end
                    9 : 
                      begin
                        chan_size <= chan10_size;
                        chan_data <= chan10_data;
                      end
                    default: 
                      begin
                        data_done <= 1;
                      end
                  endcase
                end
                
                case (data_pos[1:0])
                  0: 
                    begin
                      fifo_in[95:0] <= chan_data;
                      fifo_wr <= 0;
                    end
                  1:
                    begin
                      fifo_in[31:0] <= q_data[31:0];
                      fifo_in[127:32] <= chan_data;
                      if (chan_size >= 3)
                        fifo_wr <= 1;
                      else
                        fifo_wr <= 0;
                    end
                  2:
                    begin
                      fifo_in[63:0] <= q_data[63:0];
                      fifo_in[127:64] <= chan_data[63:0];
                      q_data[31:0] <= chan_data[95:64];
                      if (chan_size >= 2)
                        fifo_wr <= 1;
                      else
                        fifo_wr <= 0;
                    end
                  3:
                    begin
                      fifo_in[127:96] <= chan_data[31:0];
                      q_data[63:0] <= chan_data[95:32];
                      if (chan_size >= 1)
                        fifo_wr <= 1;
                      else
                        fifo_wr <= 0;
                    end
                endcase
              end
            end
        endcase
      end
      else
        fifo_wr <= 0;
    end
  end

endgenerate

endmodule
