// HDLBits: Wire_decl  —  https://hdlbits.01xz.net/wiki/Wire_decl

`default_nettype none
module top_module(
    input a,
    input b,
    input c,
    input d,
    output out,
    output out_n
);
    wire firwire;
    wire secwire;
    assign firwire = a & b;
    assign secwire = c & d;
    assign out = firwire | secwire;
    assign out_n = ~out;
endmodule
