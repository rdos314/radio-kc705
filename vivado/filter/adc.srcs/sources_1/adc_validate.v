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

  wire [31:0]             amp_ind_A;
  wire [31:0]             amp_ind_B;
  wire [31:0]             amp_phase_A;
  wire [31:0]             amp_phase_B;

mult_16_16 amp_ind_A (
  .CLK(clk),             // input wire CLK
  .A(amp_A),             // input wire [15 : 0] A
  .B(chan),              // input wire [15 : 0] B
  .P(amp_ind_A)          // output wire [31 : 0] P
);

mult_16_16 amp_ind_B (
  .CLK(clk),             // input wire CLK
  .A(amp_B),             // input wire [15 : 0] A
  .B(chan),              // input wire [15 : 0] B
  .P(amp_ind_B)          // output wire [31 : 0] P
);

mult_16_16 amp_phase_A (
  .CLK(clk),            // input wire CLK
  .A(amp_A),            // input wire [15 : 0] A
  .B(phase_diff),       // input wire [15 : 0] B
  .P(amp_phase_A)       // output wire [31 : 0] P
);

mult_16_16 amp_phase_B (
  .CLK(clk),            // input wire CLK
  .A(amp_B),            // input wire [15 : 0] A
  .B(phase_diff),       // input wire [15 : 0] B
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
  .probe10(amp_ind_A),       // input wire [31:0]
  .probe11(amp_ind_B),       // input wire [31:0]
  .probe12(amp_phase_A),     // input wire [31:0]
  .probe13(amp_phase_B)     // input wire [31:0]
 );

generate
begin : adc_validate

end

endgenerate

endmodule
