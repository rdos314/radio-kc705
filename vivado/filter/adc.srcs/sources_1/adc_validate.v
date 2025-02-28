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

  enum {IDLE, PHASE, P_INIT_DIV, P_DIV, P_MIN_MAX, READ} state;

  reg [19:0]              sum_amp_A;
  reg [19:0]              sum_amp_B;

  reg [36:0]              sum_amp_phase_A;
  reg [36:0]              sum_amp_phase_B;

  reg                     has_hist;
  reg                     hist_sign;

  reg                     au_run;
  reg                     au_use;
  reg  [4:0]              au_chan;
  reg  [15:0]             au_amp_A;
  reg  [15:0]             au_amp_B;
  reg  [15:0]             au_phase_A;
  reg  [15:0]             au_phase_B;
  reg  [15:0]             au_phase_diff;
  
  reg                     af_run;
  reg                     af_use;
  reg  [4:0]              af_chan;
  reg  [15:0]             af_amp_A;
  reg  [15:0]             af_amp_B;
  reg  [15:0]             af_phase_A;
  reg  [15:0]             af_phase_B;
  reg  [16:0]             af_phase_diff;

  wire [85:0]             af_data;

  assign af_data[15:0] =   af_amp_A;
  assign af_data[31:16] =  af_amp_B;
  assign af_data[47:32] =  af_phase_A;
  assign af_data[63:48] =  af_phase_B;
  assign af_data[80:64] =  af_phase_diff;
  assign af_data[85:81] =  af_chan;

  reg                     a_run_1;
  reg                     a_run_2;
  reg                     a_run_3;
  reg                     am_run;

  wire [19:0]             ext_amp_A;
  wire [19:0]             ext_amp_B;

  assign ext_amp_A[15:0] =  af_amp_A;
  assign ext_amp_A[19:16] =  0;
  assign ext_amp_B[15:0] =  af_amp_B;
  assign ext_amp_B[19:16] =  0;
  
  wire [32:0]             amp_phase_A;
  wire [32:0]             amp_phase_B;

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

  reg                     p_data_rd;
  wire                    p_empty;
  wire [149:0]            p_out_data;

  wire [4:0]              pf_chan;
  wire [15:0]             pf_amp_A;
  wire [15:0]             pf_amp_B;
  wire [15:0]             pf_phase_A;
  wire [15:0]             pf_phase_B;
  wire [16:0]             pf_phase_diff;

  assign pf_amp_A = p_out_data[15:0];
  assign pf_amp_B = p_out_data[31:16];
  assign pf_phase_A = p_out_data[47:32];
  assign pf_phase_B = p_out_data[63:48];
  assign pf_phase_diff = p_out_data[80:64];
  assign pf_chan = p_out_data[85:81];

  reg                     use_A;
  reg                     p_sign;
  reg  [4:0]              p_div_count;
  reg  [37:0]             p_div_b;
  reg  [74:0]             p_div;
  wire [36:0]             p_div_quo;
  wire [37:0]             p_div_acc;

  assign p_div_acc = p_div[74:37];
  assign p_div_quo = p_div[36:0];

  reg  [16:0]             phase_min;
  reg  [16:0]             phase_max;


validate_fifo p_fifo_inst (
  .clk(clk),              // input wire clk
  .din(af_data),          // input wire [87 : 0] din
  .wr_en(af_use),          // input wire wr_en
  .rd_en(p_data_rd),      // input wire rd_en
  .dout(p_out_data),      // output wire [87 : 0] dout
  .full(),                // output wire full
  .empty(p_empty)         // output wire empty
);

mult_16_17 amp_phase_A_inst (
  .CLK(clk),            // input wire CLK
  .A(af_amp_A),            // input wire [15 : 0] A
  .B(af_phase_diff),       // input wire [16 : 0] B
  .P(amp_phase_A)       // output wire [32 : 0] P
);

mult_16_17 amp_phase_B_inst (
  .CLK(clk),            // input wire CLK
  .A(af_amp_B),            // input wire [15 : 0] A
  .B(af_phase_diff),       // input wire [16 : 0] B
  .P(amp_phase_B)       // output wire [32 : 0] P
);

ila_2 ila_2_inst (
  .clk(clk),                // input wire clk
  .probe0(run),             // input wire [0:0]
  .probe1(amp_A),           // input wire [15:0]
  .probe2(amp_B),           // input wire [15:0]
  .probe3(phase_A),         // input wire [15:0]
  .probe4(phase_B),         // input wire [15:0]
  .probe5(phase_diff),      // input wire [15:0]
  .probe6(chan),            // input wire [4:0]
  .probe7(au_run),           // input wire [0:0]
  .probe8(au_use),           // input wire [0:0]
  .probe9(af_run),           // input wire [0:0]
  .probe10(af_use),           // input wire [0:0]
  .probe11(ext_amp_A),         // input wire [19:0]
  .probe12(ext_amp_B),         // input wire [19:0]
  .probe13(af_phase_A),       // input wire [15:0]
  .probe14(af_phase_B),       // input wire [15:0]
  .probe15(af_phase_diff),    // input wire [16:0]
  .probe16(af_chan),          // input wire [4:0]
  .probe17(ext_amp_phase_A),    // input wire [36:0]
  .probe18(ext_amp_phase_B),     // input wire [36:0]
  .probe19(sum_amp_A),       // input wire [19:0]
  .probe20(sum_amp_B),      // input wire [19:0]
  .probe21(sum_amp_phase_A),       // input wire [36:0]
  .probe22(sum_amp_phase_B),      // input wire [36:0]
  .probe23(has_hist),      // input wire [0:0]
  .probe24(hist_sign),      // input wire [0:0]
  .probe25(p_empty),        // input wire [0:0]
  .probe26(state),          // input wire [2:0]
  .probe27(pf_amp_A),         // input wire [15:0]
  .probe28(pf_amp_B),         // input wire [15:0]
  .probe29(pf_phase_A),       // input wire [15:0]
  .probe30(pf_phase_B),       // input wire [15:0]
  .probe31(pf_phase_diff),    // input wire [16:0]
  .probe32(pf_chan)          // input wire [4:0]
 );

generate
begin : adc_validate

  always @ ( posedge clk ) 
  begin
    if (reset)
      state <= IDLE;
    else
    begin
      case (state)
        IDLE:
          begin
            if (run)
              state <= PHASE;
            else
              state <= IDLE;
          end
          
        PHASE:
          begin
            if (au_run | am_run)
              state <= PHASE;
            else
            begin
              if (p_empty)
                state <= IDLE;
              else
                state <= P_INIT_DIV;
            end
          end

        P_INIT_DIV:
          begin
            state <= P_DIV;
          end

        P_DIV:
          begin
            if (p_div_count)
              state <= P_DIV;
            else
              state <= P_MIN_MAX;
          end          

        P_MIN_MAX:
          begin
            state <= READ;
          end

        READ:
          begin
            if (p_empty)
              state <= IDLE;
            else
              state <= READ;
          end              
   
        default: state <= 0;
      endcase
    end
  end

  always @ ( posedge clk ) 
  begin
    au_run <= run;
    
    if (run)
    begin
      au_chan <= chan;
      au_amp_A <= amp_A;
      au_amp_B <= amp_B;
      au_phase_A <= phase_A;
      au_phase_B <= phase_B;    
      au_phase_diff <= phase_diff;
       
      if (amp_A >= amp_limit)
        au_use <= 1;
      else
      begin
        if (amp_B >= amp_limit)
          au_use <= 1;
        else
          au_use <= 0;
      end
    end
    else
    begin
      au_chan <= 0;
      au_amp_A <= 0;
      au_amp_B <= 0;
      au_phase_A <= 0;
      au_phase_B <= 0;    
      au_phase_diff <= 0;
      au_use <= 0;
    end   
  end

  always @ ( posedge clk ) 
  begin
    if (run & au_run)
    begin
      af_run <= 1;
      af_use <= au_use;   

      if (au_use)
      begin
        af_chan <= au_chan;
        af_amp_A <= au_amp_A;
        af_amp_B <= au_amp_B;
        af_phase_A <= au_phase_A;
        af_phase_B <= au_phase_B;    
      end
      else
      begin
        af_chan <= 0;
        af_amp_A <= 0;
        af_amp_B <= 0;
        af_phase_A <= 0;
        af_phase_B <= 0;    
      end  
    end
    else
    begin
      af_run <= 0;
      af_use <= 0;
      af_chan <= 0;
      af_amp_A <= 0;
      af_amp_B <= 0;
      af_phase_A <= 0;
      af_phase_B <= 0;    
    end
  end

  always @ ( posedge clk ) 
  begin
    if (reset)
      has_hist <= 0;
    else
    begin
      if (au_run & au_use)
      begin
        af_phase_diff[15:0] <= au_phase_diff[15:0];

        case (au_phase_diff[15:14])
          2'b00: af_phase_diff[16] <= 0;

          2'b11: af_phase_diff[16] <= 1;

          2'b01: 
            begin
              if (has_hist)
                af_phase_diff[16] <= hist_sign;
              else
              begin
                has_hist <= 1;
                hist_sign <= 0;
                af_phase_diff[16] <= 0;
              end         
            end

          2'b10: 
            begin
              if (has_hist)
                af_phase_diff[16] <= hist_sign;
              else
              begin
                has_hist <= 1;
                hist_sign <= 1;
                af_phase_diff[16] <= 1;
              end         
            end
        endcase
      end
      else
      begin
        if (!au_run)
          has_hist <= 0; 
        af_phase_diff <= 0;
      end
    end
  end

  always @ ( posedge clk ) 
  begin
    a_run_1 <= af_run;
    a_run_2 <= a_run_1;
    a_run_3 <= a_run_2;
    am_run <= a_run_3;
  end

  always @ ( posedge clk ) 
  begin
    case (IDLE)
      0:
        begin
          sum_amp_A <= 0;
          sum_amp_B <= 0;
          sum_amp_phase_A <= 0;
          sum_amp_phase_B <= 0;
        end
        
      PHASE:
        begin
          sum_amp_A <= sum_amp_A + ext_amp_A;
          sum_amp_B <= sum_amp_B + ext_amp_B;
          sum_amp_phase_A <= sum_amp_phase_A + ext_amp_phase_A;
          sum_amp_phase_B <= sum_amp_phase_B + ext_amp_phase_B;
        end

    endcase
  end

  always @ ( posedge clk ) 
  begin
    case (state)
      P_INIT_DIV:
        begin
          p_div_count <= 20;
          p_div_b[37] <= 0;
          p_div_b[16:0] <= 0;

          p_div[74:39] <= 0;
          p_div[1:0] <= 0;

          if (sum_amp_A >= sum_amp_B)
          begin
            use_A <= 1;
            p_div_b[36:17] <= sum_amp_A;

            if (sum_amp_phase_A[36])
            begin
              p_sign <= 1;
              p_div[38:2] <= -sum_amp_phase_A;
            end
            else
            begin
              p_sign <= 0;
              p_div[38:2] <= sum_amp_phase_A;
            end       
          end
          else
          begin
            use_A <= 0;
            p_div_b[36:17] <= sum_amp_B;

            if (sum_amp_phase_B[36])
            begin
              p_sign <= 1;
              p_div[38:2] <= -sum_amp_phase_B;
            end
            else
            begin
              p_sign <= 0;
              p_div[38:2] <= sum_amp_phase_B;
            end       
          end
        end

      P_DIV:
        begin
          p_div_count <= p_div_count - 1;

          if (p_div_acc >= p_div_b)
          begin
            p_div[74:38] <= p_div[73:37] - p_div_b[36:0];
            p_div[37:1] <= p_div[36:0];
            p_div[0] <= 1;
          end
          else
          begin
            p_div[74:1] <= p_div[73:0];
            p_div[0] <= 0;
          end
        end

      P_MIN_MAX:
        begin
          if (p_sign)
          begin
            phase_min <= -{1'b0, phase_limit} - p_div[16:0];
            phase_max <= {1'b0, phase_limit} - p_div[16:0];
          end
          else
          begin
            phase_min <= -{1'b0, phase_limit} + p_div[16:0];
            phase_max <= {1'b0, phase_limit} + p_div[16:0];
          end
        end

      default:
        begin
          p_div_count <= 0;
        end
    endcase
  end

  always @ ( posedge clk ) 
  begin
    if (state == READ)
      p_data_rd <= 1;
    else
      p_data_rd <= 0;
  end

end

endgenerate

endmodule
