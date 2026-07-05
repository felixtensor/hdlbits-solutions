// HDLBits: Exams/ece241_2014_q1c  —  https://hdlbits.01xz.net/wiki/Exams/ece241_2014_q1c
// 8-bit adder with overflow detection.
// Overflow in 2's complement addition occurs when two numbers with the same sign
// produce a result with the opposite sign:
//   positive + positive → negative  (overflow)  : a[7]=0, b[7]=0, s[7]=1
//   negative + negative → positive  (overflow)  : a[7]=1, b[7]=1, s[7]=0

module top_module (
    input [7:0] a,
    input [7:0] b,
    output [7:0] s,
    output overflow
);

    assign s = a + b;
    assign overflow = (a[7] && b[7] && ~s[7]) || (~a[7] && ~b[7] && s[7]);
    // assign s = ...
    // assign overflow = ...

endmodule
