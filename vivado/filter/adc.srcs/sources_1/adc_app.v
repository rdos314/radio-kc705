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
  
  input wire              filt_next_address,
  output wire  [47:0]     filt_address,
  input wire              filt_rd,
  output wire  [127:0]    filt_data,
  output reg              filt_almost_empty,
  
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

// rx domain

  reg  [63:0]             time_counter;
  reg  [63:0]             curr_counter;
 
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
  reg  [10:0]             time_req;
  reg                     freeze;
  wire [10:0]             underrun;
  wire [10:0]             overrun;

  reg  [10:0]             read;
  reg  [10:0]             read_mask;
  wire  [95:0]            chan_data;
  reg  [63:0]             q_data;
  reg                     chan_read;
  reg  [3:0]              curr_chan;
  reg  [4:0]              chan_size;

  reg  [8:0]              poll_pos;
  reg  [8:0]              data_pos;

  reg                     proc_data;  
  reg                     read_raw;
  reg                     proc_raw;
  reg                     has_data;

  reg [127:0]             fifo_in;
  reg                     fifo_wr;
  wire                    fifo_full;
  wire                    fifo_almost_empty;

  wire [3:0]              curr_size;
  reg  [7:0]              remain_size;

  assign curr_size = notify[0] + notify[1] + notify[2] + notify[3] + notify[4] + notify[5] + notify[6] + notify[7] + notify[8] + notify[9] + notify[10];


// channel 0

  reg  [12:0]             chan0_count;
  reg  [29:0]             chan0_incr;

  reg  [4:0]              chan0_size;
  reg  [15:0]             chan0_time;
  wire [95:0]             chan0_data;

  reg  [4:0]              chan0_curr_size;
  reg  [15:0]             chan0_curr_time;

  wire [15:0]             chan0_base;

  assign chan0_base[15:10] = 6'b111111;
  assign chan0_base[9:0] = ~chan0_count[12:3];
  

// channel 1

  reg  [12:0]             chan1_count;
  reg  [29:0]             chan1_incr;

  reg  [4:0]              chan1_size;
  reg  [15:0]             chan1_time;
  wire [95:0]             chan1_data;

  reg  [4:0]              chan1_curr_size;
  reg  [15:0]             chan1_curr_time;

  wire [15:0]             chan1_base;

  assign chan1_base[15:10] = 6'b111111;
  assign chan1_base[9:0] = ~chan1_count[12:3];

// channel 2

  reg  [12:0]             chan2_count;
  reg  [29:0]             chan2_incr;

  reg  [4:0]              chan2_size;
  reg  [15:0]             chan2_time;
  wire [95:0]             chan2_data;

  reg  [4:0]              chan2_curr_size;
  reg  [15:0]             chan2_curr_time;

  wire [15:0]             chan2_base;

  assign chan2_base[15:10] = 6'b111111;
  assign chan2_base[9:0] = ~chan2_count[12:3];

// channel 3

  reg  [12:0]             chan3_count;
  reg  [29:0]             chan3_incr;

  reg  [4:0]              chan3_size;
  reg  [15:0]             chan3_time;
  wire [95:0]             chan3_data;

  reg  [4:0]              chan3_curr_size;
  reg  [15:0]             chan3_curr_time;

  wire [15:0]             chan3_base;

  assign chan3_base[15:10] = 6'b111111;
  assign chan3_base[9:0] = ~chan3_count[12:3];

// channel 4

  reg  [12:0]             chan4_count;
  reg  [29:0]             chan4_incr;

  reg  [4:0]              chan4_size;
  reg  [15:0]             chan4_time;
  wire [95:0]             chan4_data;

  reg  [4:0]              chan4_curr_size;
  reg  [15:0]             chan4_curr_time;

  wire [15:0]             chan4_base;

  assign chan4_base[15:10] = 6'b111111;
  assign chan4_base[9:0] = ~chan4_count[12:3];

// channel 5

  reg  [12:0]             chan5_count;
  reg  [29:0]             chan5_incr;

  reg  [4:0]              chan5_size;
  reg  [15:0]             chan5_time;
  wire [95:0]             chan5_data;

  reg  [4:0]              chan5_curr_size;
  reg  [15:0]             chan5_curr_time;

  wire [15:0]             chan5_base;

  assign chan5_base[15:10] = 6'b111111;
  assign chan5_base[9:0] = ~chan5_count[12:3];

// channel 6

  reg  [12:0]             chan6_count;
  reg  [29:0]             chan6_incr;

  reg  [4:0]              chan6_size;
  reg  [15:0]             chan6_time;
  wire [95:0]             chan6_data;

  reg  [4:0]              chan6_curr_size;
  reg  [15:0]             chan6_curr_time;

  wire [15:0]             chan6_base;

  assign chan6_base[15:10] = 6'b111111;
  assign chan6_base[9:0] = ~chan6_count[12:3];

// channel 7

  reg  [12:0]             chan7_count;
  reg  [29:0]             chan7_incr;

  reg [4:0]               chan7_size;
  reg  [15:0]             chan7_time;
  wire [95:0]             chan7_data;

  reg  [4:0]              chan7_curr_size;
  reg  [15:0]             chan7_curr_time;

  wire [15:0]             chan7_base;

  assign chan7_base[15:10] = 6'b111111;
  assign chan7_base[9:0] = ~chan7_count[12:3];

// channel 8

  reg  [12:0]             chan8_count;
  reg  [29:0]             chan8_incr;

  reg  [4:0]              chan8_size;
  reg  [15:0]             chan8_time;
  wire [95:0]             chan8_data;

  reg  [4:0]              chan8_curr_size;
  reg  [15:0]             chan8_curr_time;

  wire [15:0]             chan8_base;

  assign chan8_base[15:10] = 6'b111111;
  assign chan8_base[9:0] = ~chan8_count[12:3];

// channel 9

  reg  [12:0]             chan9_count;
  reg  [29:0]             chan9_incr;

  reg  [4:0]              chan9_size;
  reg  [15:0]             chan9_time;
  wire [95:0]             chan9_data;

  reg  [4:0]              chan9_curr_size;
  reg  [15:0]             chan9_curr_time;

  wire [15:0]             chan9_base;

  assign chan9_base[15:10] = 6'b111111;
  assign chan9_base[9:0] = ~chan9_count[12:3];

// channel 10

  reg  [12:0]             chan10_count;
  reg  [29:0]             chan10_incr;

  reg  [4:0]              chan10_size;
  reg  [15:0]             chan10_time;
  wire [95:0]             chan10_data;

  reg  [4:0]              chan10_curr_size;
  reg  [15:0]             chan10_curr_time;

  wire [15:0]             chan10_base;

  assign chan10_base[15:10] = 6'b111111;
  assign chan10_base[9:0] = ~chan10_count[12:3];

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



  function [95:0] get_chan_data;
    input [3:0] chan;

    begin
      case (chan)
        0 : get_chan_data = chan0_data;
        1 : get_chan_data = chan1_data;
        2 : get_chan_data = chan2_data;
        3 : get_chan_data = chan3_data;
        4 : get_chan_data = chan4_data;
        5 : get_chan_data = chan5_data;
        6 : get_chan_data = chan6_data;
        7 : get_chan_data = chan7_data;
        8 : get_chan_data = chan8_data;
        9 : get_chan_data = chan9_data;
        10 : get_chan_data = chan10_data;
        default : get_chan_data = 0;
      endcase
    end
  endfunction

  assign chan_data = get_chan_data(curr_chan);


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
  .prog_empty(fifo_almost_empty) // output wire empty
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

    .underrun(underrun[0]),
    .overrun(overrun[0]),
    
    .report(notify[0]),

    .read(read[0]),
    .data(chan0_data)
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

    .underrun(underrun[1]),
    .overrun(overrun[1]),

    .report(notify[1]),

    .read(read[1]),
    .data(chan1_data)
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

    .underrun(underrun[2]),
    .overrun(overrun[2]),
    
    .report(notify[2]),

    .read(read[2]),
    .data(chan2_data)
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

    .underrun(underrun[3]),
    .overrun(overrun[3]),
            
    .report(notify[3]),

    .read(read[3]),
    .data(chan3_data)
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

    .underrun(underrun[4]),
    .overrun(overrun[4]),
        
    .report(notify[4]),

    .read(read[4]),
    .data(chan4_data)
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

    .underrun(underrun[5]),
    .overrun(overrun[5]),
                
    .report(notify[5]),

    .read(read[5]),
    .data(chan5_data)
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

    .underrun(underrun[6]),
    .overrun(overrun[6]),
                    
    .report(notify[6]),

    .read(read[6]),
    .data(chan6_data)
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

    .underrun(underrun[7]),
    .overrun(overrun[7]),
                    
    .report(notify[7]),

    .read(read[7]),
    .data(chan7_data)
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

    .underrun(underrun[8]),
    .overrun(overrun[8]),
                            
    .report(notify[8]),

    .read(read[8]),
    .data(chan8_data)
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

    .underrun(underrun[9]),
    .overrun(overrun[9]),
                                    
    .report(notify[9]),

    .read(read[9]),
    .data(chan9_data)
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

    .underrun(underrun[10]),
    .overrun(overrun[10]),
                                            
    .report(notify[10]),

    .read(read[10]),
    .data(chan10_data)
);

/*
ila_0 ila_0_inst (
  .clk(pci_clk),                 // input wire clk
  .probe0(pci_adc_start),          // input wire [0:0]
  .probe1(pci_adc_stop),         // input wire [0:0]
  .probe2(pci_adc_on),             // input wire [0:0]
  .probe3(pci_abort),            // input wire [0:0]
  .probe4(pci_adc_en),             // input wire [0:0]
  .probe5(pci_out_pos),           // input wire [13:0]
  .probe6(pci_in_pos),           // input wire [13:0]
  .probe7(pci_active),           // input wire [0:0]
  .probe8(pci_wr_delay),           // input wire [3:0]
  .probe9(pci_block_done),           // input wire [0:0]
  .probe10(pos_issue),             // input wire [0:0]
  .probe11(pos_adr),             // input wire [31:0]
  .probe12(pos_data)             // input wire [31:0]
 );
 */
 
 /*

ila_1 ila_1_inst (
  .clk(rx_clk),                 // input wire clk
  .probe0(rx_active),          // input wire [0:0]
  .probe1(remain_size),             // input wire [7:0]
  .probe2(notify),            // input wire [10:0]
  .probe3(freeze),             // input wire [0:0]
  .probe4(completed),           // input wire [10:0]
  .probe5(avg),            // input wire [10:0]
  .probe6(data_pos),            // input wire [8:0]
  .probe7(curr_chan),            // input wire [3:0]
  .probe8(chan_size),            // input wire [4:0]
  .probe9(underrun),            // input wire [0:0]
  .probe10(overrun),            // input wire [0:0]
  .probe11(wait_avg),             // input wire [0:0]
  .probe12(proc_data),             // input wire [0:0]
  .probe13(read_raw),             // input wire [0:0]
  .probe14(proc_raw),             // input wire [0:0]
  .probe15(has_data),             // input wire [0:0]
  .probe16(fifo_wr),             // input wire [0:0]
  .probe17(read),             // input wire [10:0]
  .probe18(read_mask)             // input wire [10:0]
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
    if (pci_reset)
    begin
      pci_adc_on <= 0;
      filt_almost_empty <= 1;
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
          filt_almost_empty <= 1;
        end
        else
        begin
          if (pci_active)
            filt_almost_empty <= fifo_almost_empty;
          else
            filt_almost_empty <= 1;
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
        if (filt_next_address)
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
      if (filt_next_address)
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
    if (rx_reset)
    begin
      remain_size <= 162;
      freeze <= 0;
      time_req <= 11'b11111111111;
    end
    else
    begin
      if (rx_active)
      begin
        if (remain_size < curr_size)
        begin
          time_req <= ~notify;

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

          chan0_curr_time <= chan0_base;
          chan1_curr_time <= chan1_base;
          chan2_curr_time <= chan2_base;
          chan3_curr_time <= chan3_base;
          chan4_curr_time <= chan4_base;
          chan5_curr_time <= chan5_base;
          chan6_curr_time <= chan6_base;
          chan7_curr_time <= chan7_base;
          chan8_curr_time <= chan8_base;
          chan9_curr_time <= chan9_base;
          chan10_curr_time <= chan10_base;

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

          chan0_time <= chan0_curr_time;
          chan1_time <= chan1_curr_time;
          chan2_time <= chan2_curr_time;
          chan3_time <= chan3_curr_time;
          chan4_time <= chan4_curr_time;
          chan5_time <= chan5_curr_time;
          chan6_time <= chan6_curr_time;
          chan7_time <= chan7_curr_time;
          chan8_time <= chan8_curr_time;
          chan9_time <= chan9_curr_time;
          chan10_time <= chan10_curr_time;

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

          if (time_req[0])
          begin
            chan0_curr_time <= chan0_curr_time + 1;
            if (notify[0])
              time_req[0] <= 0;
          end

          if (time_req[1])
          begin
            chan1_curr_time <= chan1_curr_time + 1;
            if (notify[1])
              time_req[1] <= 0;
          end

          if (time_req[2])
          begin
            chan2_curr_time <= chan2_curr_time + 1;
            if (notify[2])
              time_req[2] <= 0;
          end

          if (time_req[3])
          begin
            chan3_curr_time <= chan3_curr_time + 1;
            if (notify[3])
              time_req[3] <= 0;
          end

          if (time_req[4])
          begin
            chan4_curr_time <= chan4_curr_time + 1;
            if (notify[4])
              time_req[4] <= 0;
          end

          if (time_req[5])
          begin
            chan5_curr_time <= chan5_curr_time + 1;
            if (notify[5])
              time_req[5] <= 0;
          end

          if (time_req[6])
          begin
            chan6_curr_time <= chan6_curr_time + 1;
            if (notify[6])
              time_req[6] <= 0;
          end

          if (time_req[7])
          begin
            chan7_curr_time <= chan7_curr_time + 1;
            if (notify[7])
              time_req[7] <= 0;
          end

          if (time_req[8])
          begin
            chan8_curr_time <= chan8_curr_time + 1;
            if (notify[8])
              time_req[8] <= 0;
          end

          if (time_req[9])
          begin
            chan9_curr_time <= chan9_curr_time + 1;
            if (notify[9])
              time_req[9] <= 0;
          end

          if (time_req[10])
          begin
            chan10_curr_time <= chan10_curr_time + 1;
            if (notify[10])
              time_req[10] <= 0;
          end

          remain_size <= remain_size - curr_size;          
          freeze <= 0;
        end
      end
      else
      begin
        remain_size <= 162;
        freeze <= 0;
        time_req <= 11'b11111111111;

        chan0_curr_time <= chan0_base;
        chan1_curr_time <= chan1_base;
        chan2_curr_time <= chan2_base;
        chan3_curr_time <= chan3_base;
        chan4_curr_time <= chan4_base;
        chan5_curr_time <= chan5_base;
        chan6_curr_time <= chan6_base;
        chan7_curr_time <= chan7_base;
        chan8_curr_time <= chan8_base;
        chan9_curr_time <= chan9_base;
        chan10_curr_time <= chan10_base;

        chan0_curr_size <= 0;
        chan1_curr_size <= 0;
        chan2_curr_size <= 0;
        chan3_curr_size <= 0;
        chan4_curr_size <= 0;
        chan5_curr_size <= 0;
        chan6_curr_size <= 0;
        chan7_curr_size <= 0;
        chan8_curr_size <= 0;
        chan9_curr_size <= 0;
        chan10_curr_size <= 0;
      end
    end
  end

  always @ ( posedge rx_clk ) 
  begin
    if (read_raw)
    begin      
      case (chan_size)
        0:
          begin
            has_data <= 1;
            read <= read_mask;

            if (proc_raw)
            begin
              curr_chan <= curr_chan + 1;
              case (curr_chan)
                0 : chan_size <= chan1_size;
                1 : chan_size <= chan2_size;
                2 : chan_size <= chan3_size;
                3 : chan_size <= chan4_size;
                4 : chan_size <= chan5_size;
                5 : chan_size <= chan6_size;
                6 : chan_size <= chan7_size;
                7 : chan_size <= chan8_size;
                8 : chan_size <= chan9_size;
                9 : chan_size <= chan10_size;
                default: chan_size <= 0;
              endcase
            end
            else
            begin
              curr_chan <= 0;
              chan_size <= chan0_size;
            end
          end

        1:
          begin
            has_data <= 0;
            read <= 0;
            read_mask <= read_mask << 1;
            chan_size <= 0;
          end

        default:
          begin
            has_data <= 1;
            read <= read_mask;
            chan_size <= chan_size - 1;
          end
      endcase
    end
    else
    begin
      has_data <= 0;
      curr_chan <= 0;
      chan_size <= 0;
      read <= 0;
      read_mask <= 1;
    end
  end
   
  always @ ( posedge rx_clk ) 
  begin
    if (freeze | rx_reset)
    begin
      data_pos <= 0;
      fifo_wr <= 0;
      read_raw <= 0;
      proc_raw <= 0;
      curr_counter <= time_counter;

      if (freeze)
        proc_data <= 1;
      else
        proc_data <= 0;

    end
    else
    begin
      if (proc_raw)
      begin
        if (has_data)
        begin
          data_pos <= data_pos + 3;
                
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
                fifo_wr <= 1;
              end
            2:
              begin
                fifo_in[63:0] <= q_data[63:0];
                fifo_in[127:64] <= chan_data[63:0];
                q_data[31:0] <= chan_data[95:64];
                fifo_wr <= 1;
              end
            3:
              begin
                fifo_in[127:96] <= chan_data[31:0];
                q_data[63:0] <= chan_data[95:32];
                fifo_wr <= 1;
              end
          endcase
        end
        else
        begin
          fifo_wr <= 0;
          if (curr_chan == 10)
          begin
            read_raw <= 0;
            proc_raw <= 0;
          end
        end
      end
      else
      begin
        if (proc_data)
        begin
          fifo_wr <= 1;

          case (data_pos[8:2])
            0 :
              begin
                fifo_in[63:0] <= curr_counter;
                fifo_in[68:64] <= chan0_size;
                fifo_in[79:69] <= 0;
                fifo_in[84:80] <= chan1_size;
                fifo_in[95:85] <= 0;
                fifo_in[100:96] <= chan2_size;
                fifo_in[111:101] <= 0;
                fifo_in[116:112] <= chan3_size;
                fifo_in[127:117] <= 0;
                data_pos <= data_pos + 4;
              end

            1 :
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
                fifo_in[127:112] <= chan0_time;
                data_pos <= data_pos + 4;
              end

            2 :
              begin
                fifo_in[15:0] <= chan1_time;
                fifo_in[31:16] <= chan2_time;
                fifo_in[47:32] <= chan3_time;
                fifo_in[63:48] <= chan4_time;
                fifo_in[79:64] <= chan5_time;
                fifo_in[95:80] <= chan6_time;
                fifo_in[111:96] <= chan7_time;
                fifo_in[127:112] <= chan8_time;
                data_pos <= data_pos + 4;
              end

            3 :
              begin
                fifo_in[15:0] <= chan9_time;
                fifo_in[31:16] <= chan10_time;
                fifo_in[127:32] <= 0;
                data_pos <= data_pos + 4;
              end

            4 :
              begin
                fifo_in[127:0] <= 0;
                data_pos <= data_pos + 4;
                read_raw <= 1;
              end

            5 :
              begin
                fifo_in[127:0] <= 0;
                data_pos <= data_pos + 4;
                proc_raw <= 1;
              end
          
            default:
              begin
                if (data_pos[8:2] == 7'b1111111)
                  proc_data <= 0;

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
          endcase
        end
        else
          fifo_wr <= 0;
      end
    end
  end

endgenerate

endmodule
