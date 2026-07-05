// HDLBits: Count_clock  —  https://hdlbits.01xz.net/wiki/Count_clock
// 12-hour digital clock with BCD-formatted hh:mm:ss and AM/PM indicator.
//
// Cascaded counter chain: seconds → minutes → hours
// Each stage is enabled when all previous stages reach their terminal count.
// BCD format: nn[7:4] = tens digit, nn[3:0] = ones digit.

module top_module(
    input clk,
    input reset,
    input ena,
    output pm,
    output [7:0] hh,
    output [7:0] mm,
    output [7:0] ss
);
    count60 seconds (clk, reset, ena, ss);
    count60 minutes (clk, reset, ena && (ss == 8'h59), mm);        // enable minutes when seconds == 59
    count12 hours (clk, reset, ena && (ss == 8'h59) && (mm == 8'h59), pm, hh);  // enable hours when sec==59 and min==59
endmodule

// BCD counter: 0 → 59 (8'h00 → 8'h59), then wraps to 0
module count60(
    input clk,
    input reset,
    input ena,
    output reg [7:0] nn
);
    always @ (posedge clk) begin
        if (reset)
            nn <= 0;
        else if (ena)
            if (nn == 8'h59)              // terminal count: 59 → 0
                nn <= 8'd0;
        else if (nn[3:0] == 4'd9) begin   // ones digit at 9 → roll to 0, increment tens
            nn[7:4] <= nn[7:4] + 4'd1;
            nn[3:0] <= 4'd0;
        end
        else
            nn <= nn + 8'd1;
    end
endmodule

// BCD hours counter: 12 → 1 → ... → 11 → 12 (with AM/PM toggle at 11→12 boundary)
module count12 (
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] nn
);
    always @ (posedge clk) begin
        if (reset) begin
            nn <= 8'h12;                   // reset to 12:00 AM
            pm <= 1'd0;
        end
        else if (ena)
            if (nn == 8'h11) begin         // 11 → 12 transition: toggle AM/PM
                nn <= 8'h12;
                pm <= ~pm;
            end
            else if (nn == 8'h12)          // 12 → 1 (first hour after noon/midnight)
                nn <= 8'h1;
            else if (nn[3:0] == 4'd9) begin // ones digit at 9 → roll tens
                nn[7:4] <= nn[7:4] + 4'd1;
                nn[3:0] <= 4'd0;
            end
            else
                nn <= nn + 8'd1;
    end
endmodule
