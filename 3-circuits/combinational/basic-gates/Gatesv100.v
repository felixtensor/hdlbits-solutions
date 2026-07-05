// HDLBits: Gatesv100  —  https://hdlbits.01xz.net/wiki/Gatesv100
// Bitwise operations between each bit and its neighbor on 100-bit vectors.
//
// out_both[i] = in[i] & in[i+1]       → both neighboring bits are 1
// out_any[i]  = in[i] | in[i-1]       → at least one of the two neighboring bits is 1
// out_different[i] = in[i] ^ in[i+1]  → neighbor bits differ (shifts and wraps around)

module top_module(
    input [99:0] in,
    output [98:0] out_both,
    output [99:1] out_any,
    output [99:0] out_different );

    assign out_both = in[98:0] & in[99:1];                     // each bit AND its left neighbor
    assign out_any = in[99:1] | in[98:0];                      // each bit OR its right neighbor
    assign out_different = in ^ {in[0], in[99:1]};             // XOR with right-shifted self (wrap-around)

endmodule
