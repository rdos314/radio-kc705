////////////////////////////////////////////////////////////////////////////////
// RDOS operating system
// Copyright (C) 1988-2020, Leif Ekblad
//
// This program is free software; you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Foundation; either version 2 of the License, or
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
// ana_avg.v
// Average level calculator 
//
////////////////////////////////////////////////////////////////////////////////

module ana_avg (
  input wire              clk,
  input wire              reset,

  input wire [16:0]       amp,
  input wire              add,
  input wire              clear,
  output reg [15:0]       avg_amp,
  output reg              completed
);

  reg                     calc_level;
  reg [4:0]               size;
  reg [20:0]              level_sum;
  reg [15:0]              level_mask;
  reg [20:0]              level_divend;
  reg [20:0]              level_curr;

generate
begin : ana_avg

  always @ ( posedge clk ) 
  begin
    if (reset)
    begin
      size <= 0;
      level_sum <= 0;
    end
    else
    begin
      if (add)
      begin
        if (clear)
        begin
          size <= 1;
          level_sum <= amp;
        end
        else
        begin
          size <= size + 1;
          level_sum <= level_sum + amp;
        end
      end
      else
      begin
        if (clear)
         begin
          size <= 0;
          level_sum <= 0;
        end
      end
    end
  end

  always @ ( posedge clk ) 
  begin
    if (reset | clear)
    begin
      if (clear)
      begin
        level_mask[15] <= 1;
        level_mask[14:0] <= 0;
        level_divend <= level_sum;

        level_curr[20:15] <= size;
        level_curr[14:0] <= 0;

        calc_level <= 1;
      end
      else
        calc_level <= 0;

      avg_amp  <= 0;
      completed <= 0;
    end
    else
    begin
      if (calc_level)
      begin
        if (level_mask)
        begin
          if (level_divend >= level_curr)
          begin
            level_divend <= level_divend - level_curr;
            avg_amp <= avg_amp | level_mask;
          end

          level_curr <= level_curr >> 1;
          level_mask <= level_mask >> 1;
        end
        else
        begin
          completed <= 1;
          calc_level <= 0;
        end
      end
    end
  end
  
  
end
endgenerate

endmodule
