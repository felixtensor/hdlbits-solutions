// HDLBits: Kmap2  —  https://hdlbits.01xz.net/wiki/Kmap2

module top_module(
    input a,
    input b,
    input c,
    input d,
    output out
);
    assign out = a & c & d || ~a & b & c || ~ a & ~d || ~ b & ~ c;
endmodule
