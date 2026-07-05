// HDLBits: Vectorr  —  https://hdlbits.01xz.net/wiki/Vectorr
// Bit-reversal: reverse the bit order of an 8-bit vector.
// LSB becomes MSB, MSB becomes LSB.

module top_module(
    input [7:0] in,
    output [7:0] out
);
    assign out[7:0] = {in[0],in[1],in[2],in[3],in[4],in[5],in[6],in[7]};
endmodule
