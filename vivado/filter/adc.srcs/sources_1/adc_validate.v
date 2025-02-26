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
// adc_validate.v
// ADC validate
//
////////////////////////////////////////////////////////////////////////////////

module adc_validate (
  input wire              reset,
  input wire              clk,

  input wire [15:0]       amp_limit,
  input wire [15:0]       phase_limit,
  input wire [4:0]        min_channels,

  input wire              run,
  input wire [15:0]       amp_A,
  input wire [15:0]       amp_B,
  input wire [15:0]       phase_A,
  input wire [15:0]       phase_B,
  input wire [15:0]       phase_diff,
  input wire [4:0]        chan
);

  wire [20:0]             amp_ind_A;
  wire [20:0]             amp_ind_B;
  wire [31:0]             amp_phase_A;
  wire [31:0]             amp_phase_B;

  reg [19:0]              sum_amp_A;
  reg [19:0]              sum_amp_B;

  reg                     has_hist;
  reg                     hist_sign;
  reg                     s_run;
  reg  [4:0]              s_chan;
  reg  [15:0]             s_amp_A;
  reg  [15:0]             s_amp_B;
  reg  [15:0]             s_phase_A;
  reg  [15:0]             s_phase_B;
  reg  [16:0]             s_phase_diff;

  wire [86:0]             s_data;

  assign s_data[15:0] =   s_amp_A;
  assign s_data[31:16] =  s_amp_B;
  assign s_data[47:32] =  s_phase_A;
  assign s_data[63:48] =  s_phase_B;
  assign s_data[80:64] =  s_phase_diff;
  assign s_data[85:81] =  s_chan;
  assign s_data[86] =     s_run;

  reg  [86:0]             p_data_1;
  reg  [86:0]             p_data_2;
  reg  [86:0]             p_data_3;
  reg  [86:0]             p_data;

  wire                    p_run;
  wire [4:0]              p_chan;
  wire [15:0]             p_amp_A;
  wire [15:0]             p_amp_B;
  wire [15:0]             p_phase_A;
  wire [15:0]             p_phase_B;
  wire [16:0]             p_phase_diff;

  assign p_amp_A = p_data[15:0];
  assign p_amp_B = p_data[31:16];
  assign p_phase_A = p_data[47:32];
  assign p_phase_B = p_data[63:48];
  assign p_phase_diff = p_data[80:64];
  assign p_chan = p_data[85:81];
  assign p_run = p_data[86];

mult_16_5 amp_ind_A (
  .CLK(clk),             // input wire CLK
  .A(s_amp_A),             // input wire [15 : 0] A
  .B(s_chan),              // input wire [4 : 0] B
  .P(amp_ind_A)          // output wire [20 : 0] P
);

mult_16_5 amp_ind_B (
  .CLK(clk),             // input wire CLK
  .A(s_amp_B),             // input wire [15 : 0] A
  .B(s_chan),              // input wire [4 : 0] B
  .P(amp_ind_B)          // output wire [20 : 0] P
);

mult_16_17 amp_phase_A (
  .CLK(clk),            // input wire CLK
  .A(s_amp_A),            // input wire [15 : 0] A
  .B(s_phase_diff),       // input wire [16 : 0] B
  .P(amp_phase_A)       // output wire [31 : 0] P
);

mult_16_17 amp_phase_B (
  .CLK(clk),            // input wire CLK
  .A(s_amp_B),            // input wire [15 : 0] A
  .B(s_phase_diff),       // input wire [16 : 0] B
  .P(amp_phase_B)       // output wire [31 : 0] P
);

ila_2 ila_2_inst (
  .clk(clk),                // input wire clk
  .probe0(amp_limit),       // input wire [15:0]
  .probe1(phase_limit),     // input wire [15:0]
  .probe2(min_channels),    // input wire [4:0]
  .probe3(run),             // input wire [0:0]
  .probe4(amp_A),           // input wire [15:0]
  .probe5(amp_B),           // input wire [15:0]
  .probe6(phase_A),         // input wire [15:0]
  .probe7(phase_B),         // input wire [15:0]
  .probe8(phase_diff),      // input wire [15:0]
  .probe9(chan),            // input wire [3:0]
  .probe10(p_run),           // input wire [0:0]
  .probe11(p_amp_A),         // input wire [15:0]
  .probe12(p_amp_B),         // input wire [15:0]
  .probe13(p_phase_A),       // input wire [15:0]
  .probe14(p_phase_B),       // input wire [15:0]
  .probe15(p_phase_diff),    // input wire [15:0]
  .probe16(p_chan),          // input wire [3:0]
  .probe17(sum_amp_A)       // input wire [19:0]
  .probe18(sum_amp_B),      // input wire [19:0]
  .probe19(amp_ind_A),      // input wire [31:0]
  .probe20(amp_ind_B),      // input wire [31:0]
  .probe21(amp_phase_A),    // input wire [31:0]
  .probe22(amp_phase_B)     // input wire [31:0]
  .probe23(chan_hist)       // input wire [2:0]
 );

generate
begin : adc_validate

  always @ ( posedge clk ) 
  begin
    if (reset)
      has_hist <= 0;
    else
    begin
      if (run)
      begin
        s_phase_diff[15:0] <= phase_diff[15:0];

        case (phase_diff[15:14])
          2'b00: s_phase_diff[16] <= 0;

          2'b11: s_phase_diff[16] <= 1;

          2'b01: 
            begin
              if (has_hist)
                s_phase_diff[16] <= hist_sign;
              else
              begin
                has_hist <= 1;
                hist_sign <= 0;
                s_phase_diff[16] <= 0;
              end         
            end

          2'b10: 
            begin
              if (has_hist)
                s_phase_diff[16] <= hist_sign;
              else
              begin
                has_hist <= 1;
                hist_sign <= 1;
                s_phase_diff[16] <= 1;
              end         
            end
        endcase
      end
      else
        has_hist <= 0;
    end
  end

  always @ ( posedge clk ) 
  begin
    s_run <= run;
    s_chan <= chan;
    s_amp_A <= amp_A;
    s_amp_B <= amp_B;
    s_phase_A <= phase_A;
    s_phase_B <= phase_B;    
  end

  always @ ( posedge clk ) 
  begin
    p_data_1 <= s_data;
    p_data_2 <= p_data_1;
    p_data_3 <= p_data_2;
    p_data <= p_data_3;
  end

  always @ ( posedge clk ) 
  begin
    if (run)
    begin
      sum_amp_A <= sum_amp_A + amp_A;
      sum_amp_B <= sum_amp_B + amp_B;
    end
    else
    begin
      sum_amp_A <= 0;
      sum_amp_B <= 0;
    end
  end

end

endgenerate

endmodule
