// HDLBits: Exams/m2014_q4d  —  https://hdlbits.01xz.net/wiki/Exams/m2014_q4d
// Toggle flip-flop with XOR feedback.
// On each clock, out toggles if in=1, holds if in=0.
// out(t+1) = out(t) ^ in(t)  →  in acts as a toggle enable.

module top_module (
    input clk,
    input in,
    output reg out
);
    always @ (posedge clk) begin
        out <= out ^ in;    // XOR: out flips when in=1, stays when in=0
    end
endmodule
