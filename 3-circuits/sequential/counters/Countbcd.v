// HDLBits: Countbcd  —  https://hdlbits.01xz.net/wiki/Countbcd
// Four-digit BCD counter. Each digit is enabled when all lower digits are 9,
// creating a cascaded decimal count from 0000 to 9999.

module top_module (
    input clk,
    input reset,   // Synchronous active-high reset
    output [3:1] ena,
    output [15:0] q
);
    assign ena = {q[11:8] == 4'd9 && q[7:4] == 4'd9 && q[3:0] == 4'd9, q[7:4] == 4'd9 && q[3:0] == 4'd9, q[3:0] == 4'd9};
    count_bcd cbcd0 (clk, reset, 1'b1, q[3:0]);
    count_bcd cbcd1 (clk, reset, ena[1], q[7:4]);
    count_bcd cbcd2 (clk, reset, ena[2], q[11:8]);
    count_bcd cbcd3 (clk, reset, ena[3], q[15:12]);
endmodule

module count_bcd (
    input clk,
    input reset,
    input ena,
    output reg [3:0] q
);
    always @ (posedge clk) begin
        if (reset)
            q <= 4'b0;
        else if (ena) begin
            if (q == 4'd9)
                q <= 4'd0;
            else
                q <= q + 4'd1;
        end
    end
endmodule
