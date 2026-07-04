// HDLBits: Kmap1  —  https://hdlbits.01xz.net/wiki/Kmap1

module top_module(
    input a,
    input b,
    input c,
    output out  ); 
    assign out = (b | c) || a & ~b;
endmodule
