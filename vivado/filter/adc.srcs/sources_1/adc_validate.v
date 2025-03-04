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
// This program is distributed in the hope that it will be useful,a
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
  input wire [3:0]        chan,

  output reg              report,
  output reg [4:0]        count,
  output reg              use_A,
  output reg [15:0]       phase_avg,

  input wire              read_report,
  output wire             report_done,

  output wire [3:0]       report_chan,
  output wire [15:0]      report_amp,
  output wire [15:0]      report_phase,
  output wire [15:0]      report_phase_diff

);

  localparam ST_IDLE = 0;
  localparam ST_PHASE = 1;
  localparam ST_P_INIT_DIV = 2;
  localparam ST_P_DIV = 3;
  localparam ST_P_AVG = 4;
  localparam ST_F_INIT = 5;
  localparam ST_F_PROC = 6;
  localparam ST_REPORT = 7;

  reg [2:0]               state;

  reg [19:0]              sum_amp_A;
  reg [19:0]              sum_amp_B;

  reg [36:0]              sum_amp_phase_A;
  reg [36:0]              sum_amp_phase_B;

  reg                     has_hist;
  reg                     hist_sign;

  reg                     au_run;
  reg                     au_use;
  reg  [3:0]              au_chan;
  reg  [15:0]             au_amp_A;
  reg  [15:0]             au_amp_B;
  reg  [15:0]             au_phase_A;
  reg  [15:0]             au_phase_B;
  reg  [15:0]             au_phase_diff;
  
  reg                     af_run;
  reg                     af_use;
  reg  [3:0]              af_chan;
  reg  [15:0]             af_amp_A;
  reg  [15:0]             af_amp_B;
  reg  [15:0]             af_phase_A;
  reg  [15:0]             af_phase_B;
  reg  [16:0]             af_phase_diff;

  wire [84:0]             af_data;

  assign af_data[15:0] =   af_amp_A;
  assign af_data[31:16] =  af_amp_B;
  assign af_data[47:32] =  af_phase_A;
  assign af_data[63:48] =  af_phase_B;
  assign af_data[80:64] =  af_phase_diff;
  assign af_data[84:81] =  af_chan;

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
  wire [84:0]             p_out_data;

  wire [3:0]              pf_chan;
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
  assign pf_chan = p_out_data[84:81];

  reg                     p_sign;
  reg  [4:0]              p_div_count;
  reg  [19:0]             p_div_b;
  reg  [41:0]             p_div;
  wire [20:0]             p_div_bx;
  wire [20:0]             p_div_acc;
  wire [15:0]             p_div_quot;

  assign p_div_bx[19:0] = p_div_b;
  assign p_div_bx[20] = 0;
  assign p_div_acc = p_div[41:21];
  assign p_div_quot = p_div[16:0];

  reg                     fu_run;
  reg  [3:0]              fu_chan;
  reg  [15:0]             fu_amp;
  reg  [15:0]             fu_phase;
  reg  [15:0]             fu_phase_diff;
  reg  [15:0]             fu_diff_1;
  reg  [15:0]             fu_diff_2;

  reg                     fc_run;
  reg                     fc_use;
  reg  [3:0]              fc_count;
  reg  [3:0]              fc_chan;
  reg  [15:0]             fc_amp;
  reg  [15:0]             fc_phase;
  reg  [15:0]             fc_phase_diff;

  wire [51:0]             fc_data;

  assign fc_data[15:0] =   fc_amp;
  assign fc_data[31:16] =  fc_phase;
  assign fc_data[47:32] =  fc_phase_diff;
  assign fc_data[51:48] =  fc_chan;
  
  wire [4:0]              ext_chan;
  
  assign ext_chan[3:0] = fc_chan;
  assign ext_chan[4] = 0;

  wire [51:0]             f_out_data;

  assign report_amp = f_out_data[15:0];
  assign report_phase = f_out_data[31:16];
  assign report_phase_diff = f_out_data[47:32];
  assign report_chan = f_out_data[51:48];

  wire                   f_data_rd;
  reg                    reject_rd;

  assign f_data_rd = read_report | reject_rd;
  
validate_fifo p_fifo_inst (
  .rst(reset),            // input wire rst
  .clk(clk),              // input wire clk
  .din(af_data),          // input wire [84 : 0] din
  .wr_en(af_use),          // input wire wr_en
  .rd_en(p_data_rd),      // input wire rd_en
  .dout(p_out_data),      // output wire [84 : 0] dout
  .full(),                // output wire full
  .empty(p_empty)         // output wire empty
);

freq_fifo f_fifo_inst (
  .rst(reset),            // input wire rst
  .clk(clk),              // input wire clk
  .din(fc_data),          // input wire [51 : 0] din
  .wr_en(fc_use),          // input wire wr_en
  .rd_en(f_data_rd),      // input wire rd_en
  .dout(f_out_data),      // output wire [51 : 0] dout
  .full(),                // output wire full
  .empty(report_done)         // output wire empty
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

/*
ila_2 ila_2_inst (
  .clk(clk),                // input wire clk
  .probe0(run),             // input wire [0:0]
  .probe1(state),          // input wire [2:0]
  .probe2(af_use),           // input wire [0:0]
  .probe3(p_data_rd),           // input wire [0:0]
  .probe4(pf_chan),           // input wire [3:0]
  .probe5(pf_amp_A),         // input wire [15:0]
  .probe6(pf_amp_B),         // input wire [15:0]
  .probe7(pf_phase_A),         // input wire [15:0]
  .probe8(pf_phase_B),         // input wire [15:0]
  .probe9(pf_phase_diff),         // input wire [15:0]
  .probe10(use_A),          // input wire [0:0]
  .probe11(phase_avg),       // input wire [15:0]
  .probe12(a_use),           // input wire [0:0]
  .probe13(p_empty),           // input wire [0:0]
  .probe14(fu_run),           // input wire [0:0]
  .probe15(fu_chan),          // input wire [3:0]
  .probe16(fu_amp),         // input wire [15:0]
  .probe17(fu_phase),       // input wire [15:0]
  .probe18(fu_phase_diff),    // input wire [15:0]
  .probe19(fu_diff_1),      // input wire [15:0]
  .probe20(fu_diff_2),      // input wire [15:0]
  .probe21(fc_run),           // input wire [0:0]
  .probe22(fc_use),           // input wire [0:0]
  .probe23(fc_chan),          // input wire [3:0]
  .probe24(fc_amp),         // input wire [15:0]
  .probe25(fc_phase),       // input wire [15:0]
  .probe26(fc_phase_diff),    // input wire [15:0]
  .probe27(report),           // input wire [0:0]
  .probe28(count),           // input wire [4:0]
  .probe29(read_report),     // input wire [0:0]
  .probe30(report_done),     // input wire [0:0]
  .probe31(report_chan),     // input wire [3:0]
  .probe32(report_amp),     // input wire [15:0]
  .probe33(report_phase),     // input wire [15:0]
  .probe34(report_phase_diff)    // input wire [15:0]
 );

*/

generate
begin : adc_validate

  always @ ( posedge clk ) 
  begin
    if (reset)
    begin
      state <= ST_IDLE;
      report <= 0;
      p_data_rd <= 0;
    end
    else
    begin
      case (state)
        ST_IDLE:
          begin
            report <= 0;
            p_data_rd <= 0;
            if (run)
              state <= ST_PHASE;
            else
              state <= ST_IDLE;
          end
          
        ST_PHASE:
          begin
            if (au_run | am_run)
              state <= ST_PHASE;
            else
            begin
              if (p_empty)
                state <= ST_IDLE;
              else
                state <= ST_P_INIT_DIV;
            end
          end

        ST_P_INIT_DIV: state <= ST_P_DIV;

        ST_P_DIV:
          begin
            if (p_div_count)
              state <= ST_P_DIV;
            else
              state <= ST_P_AVG;
          end          

        ST_P_AVG: state <= ST_F_INIT;
        
        ST_F_INIT:
          begin
            state <= ST_F_PROC;
            if (p_empty)
              p_data_rd <= 0;
            else
              p_data_rd <= 1;
          end

        ST_F_PROC:
          begin
            if (p_empty)
            begin
              p_data_rd <= 0;
              if (fu_run | fc_run)
                state <= ST_F_PROC;
              else
              begin
                if (fc_count)
                begin
                  state <= ST_REPORT;
                  if (count)
                    report <= 1;
                end
                else
                  state <= ST_IDLE;
              end
            end
            else
            begin
              state <= ST_F_PROC;
              p_data_rd <= 1;
            end
          end
                    
        ST_REPORT:
          begin
            report <= 0;
            if (report_done)
              state <= ST_IDLE;
            else
              state <= ST_REPORT;
          end
   
        default: state <= ST_IDLE;
      endcase
    end
  end

  always @ ( posedge clk ) 
  begin
    au_run <= run;
    au_chan <= chan;
    
    if (run)
    begin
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
    af_chan <= au_chan;

    if (run & au_run)
    begin
      af_run <= 1;
      af_use <= au_use;   

      if (au_use)
      begin
        af_amp_A <= au_amp_A;
        af_amp_B <= au_amp_B;
        af_phase_A <= au_phase_A;
        af_phase_B <= au_phase_B;    
      end
      else
      begin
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
    case (state)
      ST_IDLE:
        begin
          sum_amp_A <= 0;
          sum_amp_B <= 0;
          sum_amp_phase_A <= 0;
          sum_amp_phase_B <= 0;
        end
        
      ST_PHASE:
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
      ST_P_INIT_DIV:
        begin
          p_div_count <= 17;
          p_div[4:0] <= 0;
          p_div[41] <= 0;

          if (sum_amp_A >= sum_amp_B)
          begin
            use_A <= 1;
            p_div_b <= sum_amp_A;

            p_sign <= sum_amp_phase_A[36];
            if (sum_amp_phase_A[36])
              p_div[40:5] <= -sum_amp_phase_A[35:0];
            else
              p_div[40:5] <= sum_amp_phase_A[35:0];
          end
          else
          begin
            use_A <= 0;
            p_div_b <= sum_amp_B;

            p_sign <= sum_amp_phase_B[36];
            if (sum_amp_phase_B[36])
              p_div[40:5] <= -sum_amp_phase_B[35:0];
            else
              p_div[40:5] <= sum_amp_phase_B[35:0];
          end
        end

      ST_P_DIV:
        begin
          p_div_count <= p_div_count - 1;
          p_div[22:1] <= p_div[21:0];

          if (p_div[41:22] >= p_div_bx)
          begin
            p_div[41:23] <= p_div[40:22] - p_div_b;
            p_div[0] <= 1;
          end
          else
          begin
            p_div[41:23] <= p_div[40:22];
            p_div[0] <= 0;
          end
        end

      ST_P_AVG: 
        begin
          if (p_sign)
            phase_avg <= -p_div_quot;
          else
            phase_avg <= p_div_quot;
        end

      default: p_div_count <= 0;
    endcase
  end

  always @ ( posedge clk ) 
  begin
    if (state == ST_F_PROC)
    begin
      if (p_empty)
        fu_run <= 0;
      else
      begin
        fu_run <= 1;
        fu_chan <= pf_chan;
        fu_phase_diff <= pf_phase_diff;
        fu_diff_1 <= pf_phase_diff - phase_avg;
        fu_diff_2 <= phase_avg - pf_phase_diff;
 
        if (use_A) 
        begin
          fu_amp <= pf_amp_A;
          fu_phase <= pf_phase_A;
        end
        else
        begin
          fu_amp <= pf_amp_B;
          fu_phase <= pf_phase_B;
        end        
      end
    end
    else
      fu_run <= 0;
  end

  always @ ( posedge clk ) 
  begin
    if (fu_run)
    begin
      fc_run <= 1;
      
      if (fu_diff_1[15])
      begin
        if (fu_diff_2 <= phase_limit)
        begin
          fc_use <= 1;
          fc_count <= fc_count + 1;
          fc_chan <= fu_chan;
          fc_amp <= fu_amp;
          fc_phase <= fu_phase;
          fc_phase_diff <= fu_phase_diff;
        end
        else
        begin
          fc_use <= 0;
          fc_chan <= 0;
          fc_amp <= 0;
          fc_phase <= 0;
          fc_phase_diff <= 0;
        end
      end
      else
      begin
        if (fu_diff_1 <= phase_limit)
        begin
          fc_use <= 1;
          fc_count <= fc_count + 1;
          fc_chan <= fu_chan;
          fc_amp <= fu_amp;
          fc_phase <= fu_phase;
          fc_phase_diff <= fu_phase_diff;
        end
        else
        begin
          fc_use <= 0;
          fc_chan <= 0;
          fc_amp <= 0;
          fc_phase <= 0;
          fc_phase_diff <= 0;
        end
      end
    end
    else
    begin
      if (state == ST_IDLE)
        fc_count <= 0;

      fc_run <= 0;
      fc_use <= 0;
      fc_chan <= 0;
      fc_amp <= 0;
      fc_phase <= 0;
      fc_phase_diff <= 0;
    end      
  end

  always @ ( posedge clk ) 
  begin
    case (state)
      ST_IDLE: 
        begin
          count <= 0;
          reject_rd <= 0;
        end

      ST_F_PROC:
        begin
          if (fu_run)
            count <= 0;
          else
          begin
            if (fc_count >= min_channels)
              count <= fc_count;
            else
              count <= 0;
          end
        end

      ST_REPORT:
        begin
          if (count)
            reject_rd <= 0;
          else
          begin
            if (report_done)
              reject_rd <= 0;
            else
              reject_rd <= 1;
          end
        end
    endcase
  end

end

endgenerate

endmodule
