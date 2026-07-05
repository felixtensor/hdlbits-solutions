// HDLBits: Edgecapture  —  https://hdlbits.01xz.net/wiki/Edgecapture
// Edge capture register: detects 1→0 falling edges on each bit of 'in' and
// keeps the detected bit high until reset.
//
// Edge detection: ~in & in_reg  →  captures the moment a bit goes from 1 to 0
// Sticky behavior: | out  →  once a bit is set, it stays set (OR with previous out)
// Reset clears all captured bits to 0.

module top_module (
    input clk,
    input reset,
    input [31:0] in,
    output reg [31:0] out
);
    reg [31:0] in_reg;
    always @ (posedge clk) begin
        in_reg <= in;                          // delay in by one cycle for edge detection
        if (reset)
            out <= 32'b0;                      // clear all captured edges
        else
            out = ~in & in_reg | out;          // detect falling edge | keep previous captures
    end
endmodule
