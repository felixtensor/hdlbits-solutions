// HDLBits: Vector5  —  https://hdlbits.01xz.net/wiki/Vector5
// Build the pairwise XNOR matrix between {a,b,c,d,e} and each replicated bit.

module top_module (
    input a, b, c, d, e,
    output [24:0] out
);
    assign out = ~{{5{a}}, {5{b}}, {5{c}}, {5{d}}, {5{e}}} ^ {5{a, b, c, d, e}};
endmodule
