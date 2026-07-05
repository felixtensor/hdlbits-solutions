// HDLBits: Mt2015_lfsr  —  https://hdlbits.01xz.net/wiki/Mt2015_lfsr
// 3-bit Linear Feedback Shift Register on a DE1-SoC board.
//
// Port mapping: SW[2:0] = parallel load value (R), KEY[1] = load enable (L),
//               KEY[0] = clock, LEDR[2:0] = LFSR output (Q)
//
// Galois LFSR with polynomial: x^3 + x + 1 (tap at bit 1 of a 3-bit register).
// When not loading: each bit shifts right, with feedback XOR at tap positions.
//   LEDR[2]_{next} = LEDR[1] ^ LEDR[2]  (tap at position 1, XOR with MSB feedback)

module top_module (
    input [2:0] SW,      // R
    input [1:0] KEY,     // L and clk
    output reg [2:0] LEDR
);
    always @ (posedge KEY[0]) begin
        LEDR[0] <= KEY[1] ? SW[0] : LEDR[2];                    // load SW[0] or shift from LEDR[2]
        LEDR[1] <= KEY[1] ? SW[1] : LEDR[0];                    // load SW[1] or shift from LEDR[0]
        LEDR[2] <= KEY[1] ? SW[2] : LEDR[1] ^ LEDR[2];          // load SW[2] or feedback: LEDR[1] ^ LEDR[2]
    end
endmodule
