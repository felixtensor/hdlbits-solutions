// HDLBits: Exams/review2015_count1k  —  https://hdlbits.01xz.net/wiki/Exams/review2015_count1k
// Modulo-1000 counter used as the timer tick divider.

module top_module (
    input clk,
    input reset,
    output reg [9:0] q
);
    always @ (posedge clk) begin
        if (reset)
            q <= 10'h0;
        else
            q <= (q + 10'h1) % 1000;
    end
endmodule
