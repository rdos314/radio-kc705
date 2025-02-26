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

  reg  [2:0]              state;
  
  wire [32:0]             amp_phase_A;
  wire [32:0]             amp_phase_B;

  reg [19:0]              p_sum_amp_A;
  reg [19:0]              p_sum_amp_B;

  wire [19:0]             ext_amp_A;
  wire [19:0]             ext_amp_B;

  assign ext_amp_A[15:0] =  amp_A;
  assign ext_amp_A[19:16] =  0;
  assign ext_amp_B[15:0] =  amp_B;
  assign ext_amp_B[19:16] =  0;

  reg [36:0]              p_sum_amp_phase_A;
  reg [36:0]              p_sum_amp_phase_B;

  wire [36:0]             ext_amp_phase_A;
  wire [36:0]             ext_amp_phase_B;

  assign ext_amp_phase_A[32:0] =  amp_phase_A;
  assign ext_amp_phase_A[33] =  amp_phase_A[32];
  assign ext_amp_phase_A[34] =  amp_phase_A[32];
  assign ext_amp_phase_A[35] =  amp_phase_A[32];
  assign ext_amp_phase_A[36] =  amp_phase_A[32];

  assign ext_amp_phase_B[32:0] =  amp_phase_B;
  assign ext_amp_phase_B[33] =  amp_phase_B[32];
  assign ext_amp_phase_B[34] =  amp_phase_B[32];
  assign ext_amp_phase_B[35] =  amp_phase_B[32];
  assign ext_amp_phase_B[36] =  amp_phase_B[32];

  reg                     has_hist;
  reg                     hist_sign;
  reg                     s_run;
  reg                     s_use;
  reg  [4:0]              s_chan;
  reg  [15:0]             s_amp_A;
  reg  [15:0]             s_amp_B;
  reg  [15:0]             s_phase_A;
  reg  [15:0]             s_phase_B;
  reg  [16:0]             s_phase_diff;

  wire [87:0]             s_data;

  assign s_data[15:0] =   s_amp_A;
  assign s_data[31:16] =  s_amp_B;
  assign s_data[47:32] =  s_phase_A;
  assign s_data[63:48] =  s_phase_B;
  assign s_data[80:64] =  s_phase_diff;
  assign s_data[85:81] =  s_chan;
  assign s_data[86] =     s_run;
  assign s_data[87] =     s_use;

  reg  [87:0]             p_data_1;
  reg  [87:0]             p_data_2;
  reg  [87:0]             p_data_3;
  reg  [87:0]             p_data;

  wire                    p_run;
  wire                    p_use;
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
  assign p_use = p_data[87];

  wire [85:0]             p_in_data;

  assign p_in_data[85:0] = p_data;

  reg                     p_data_rd;
  reg                     p_data_wr;
  wire                    p_empty;
  wire [149:0]            p_out_data;

  wire [4:0]              pf_chan;
  wire [15:0]             pf_amp_A;
  wire [15:0]             pf_amp_B;
  wire [15:0]             pf_phase_A;
  wire [15:0]             pf_phase_B;
  wire [16:0]             pf_phase_diff;
  wire [31:0]             pf_amp_phase_A;
  wire [31:0]             pf_amp_phase_B;

  assign pf_amp_A = p_out_data[15:0];
  assign pf_amp_B = p_out_data[31:16];
  assign pf_phase_A = p_out_data[47:32];
  assign pf_phase_B = p_out_data[63:48];
  assign pf_phase_diff = p_out_data[80:64];
  assign pf_chan = p_out_data[85:81];
  assign pf_amp_phase_A = p_out_data[117:86];
  assign pf_amp_phase_B = p_out_data[149:118];

validate_fifo p_fifo_inst (
  .clk(clk),              // input wire clk
  .din(p_in_data),           // input wire [87 : 0] din
  .wr_en(p_data_wr),      // input wire wr_en
  .rd_en(p_data_rd),      // input wire rd_en
  .dout(p_out_data),          // output wire [87 : 0] dout
  .full(),                // output wire full
  .empty(p_empty)             // output wire empty
);

mult_16_17 amp_phase_A_inst (
  .CLK(clk),            // input wire CLK
  .A(s_amp_A),            // input wire [15 : 0] A
  .B(s_phase_diff),       // input wire [16 : 0] B
  .P(amp_phase_A)       // output wire [32 : 0] P
);

mult_16_17 amp_phase_B_inst (
  .CLK(clk),            // input wire CLK
  .A(s_amp_B),            // input wire [15 : 0] A
  .B(s_phase_diff),       // input wire [16 : 0] B
  .P(amp_phase_B)       // output wire [32 : 0] P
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
  .probe9(chan),            // input wire [4:0]
  .probe10(p_run),           // input wire [0:0]
  .probe11(p_use),           // input wire [0:0]
  .probe12(p_amp_A),         // input wire [15:0]
  .probe13(p_amp_B),         // input wire [15:0]
  .probe14(p_phase_A),       // input wire [15:0]
  .probe15(p_phase_B),       // input wire [15:0]
  .probe16(p_phase_diff),    // input wire [16:0]
  .probe17(p_chan),          // input wire [4:0]
  .probe18(amp_phase_A),    // input wire [31:0]
  .probe19(amp_phase_B),     // input wire [31:0]
  .probe20(sum_amp_A),       // input wire [19:0]
  .probe21(sum_amp_B),      // input wire [19:0]
  .probe22(has_hist),      // input wire [0:0]
  .probe23(hist_sign),      // input wire [0:0]
  .probe24(p_data_rd),      // input wire [0:0]
  .probe25(p_data_wr),      // input wire [0:0]
  .probe26(p_empty),        // input wire [0:0]
  .probe27(state),          // input wire [2:0]
  .probe28(pf_amp_A),         // input wire [15:0]
  .probe29(pf_amp_B),         // input wire [15:0]
  .probe30(pf_phase_A),       // input wire [15:0]
  .probe31(pf_phase_B),       // input wire [15:0]
  .probe32(pf_phase_diff),    // input wire [16:0]
  .probe33(pf_chan),          // input wire [4:0]
  .probe34(pf_amp_phase_A),    // input wire [31:0]
  .probe35(pf_amp_phase_B)     // input wire [31:0]
 );

generate
begin : adc_validate

  always @ ( posedge clk ) 
  begin
    if (reset)
      state <= 0;
    else
    begin
      case (state)
        0:
          begin
            if (run)
              state <= 1;
            else
              state <= 0;
          end
          
        1:
          begin
            if (s_run | p_run)
              state <= 1;
            else
            begin
              if (p_empty)
                state <= 0;
              else
                state <= 2;
            end
          end
          
        2:
          begin
            if (p_empty)
              state <= 0;
            else
              state <= 2;
          end         
        
        default: state <= 0;
      endcase
    end
  end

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
   
    if (amp_A >= amp_limit)
      s_use <= 1;
    else
    begin
      if (amp_B >= amp_limit)
        s_use <= 1;
      else
        s_use <= 0;
    end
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
    case (state)
      0:
        begin
          p_sum_amp_A <= 0;
          p_sum_amp_B <= 0;
          p_sum_amp_phase_A <= 0;
          p_sum_amp_phase_B <= 0;
          p_data_wr <= 0;
        end
        
      1:
        begin
          if (p_use)
          begin
            p_sum_amp_A <= p_sum_amp_A + ext_amp_A;
            p_sum_amp_B <= p_sum_amp_B + ext_amp_B;
            p_sum_amp_phase_A <= p_sum_amp_phase_A + ext_amp_phase_A;
            p_sum_amp_phase_B <= p_sum_amp_phase_B + ext_amp_phase_B;
            p_data_wr <= 1;
          end
          else
            p_data_wr <= 0;
        end

      default:
        begin
          p_data_wr <= 0;
        end
    endcase
  end

  always @ ( posedge clk ) 
  begin
    if (state == 2)
      p_data_rd <= 1;
    else
      p_data_rd <= 0;
  end

end

endgenerate

endmodule
