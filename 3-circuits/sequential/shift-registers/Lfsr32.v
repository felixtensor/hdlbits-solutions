// HDLBits: Lfsr32  —  https://hdlbits.01xz.net/wiki/Lfsr32
// 32-bit Galois Linear Feedback Shift Register (LFSR).
//
// Feedback polynomial: x^32 + x^22 + x^2 + x + 1 (tap positions 32, 22, 2, 1).
// In a Galois LFSR, the output bit (q[0]) is XORed into the shift path at each tap position.
//
// Shift direction: q[0] is the feedback source, new bit enters at q[31].
// Each clock: q <= {feedback, shifted_bits}, where feedback = 0 ^ q[0] = q[0].

module top_module(
    input clk,
    input reset,    // Active-high synchronous reset to 32'h1
    output reg [31:0] q
);
    always @ (posedge clk) begin
        if (reset)
            q <= 32'h1;
        else
            // Bitwise shift with feedback XOR at tap positions (22, 2, 1)
            q <= {1'b0 ^ q[0],             // q[31] = q[0] (next MSB = feedback)
                  q[31:23],                 // q[30:22] shifted from above
                  q[22] ^ q[0],             // q[21] = q[22] ^ q[0] (tap at position 22)
                  q[21:3],                  // q[20:2] shifted
                  q[2] ^ q[0],              // q[1] = q[2] ^ q[0] (tap at position 2)
                  q[1] ^ q[0]};             // q[0] = q[1] ^ q[0] (tap at position 1)
    end
endmodule
