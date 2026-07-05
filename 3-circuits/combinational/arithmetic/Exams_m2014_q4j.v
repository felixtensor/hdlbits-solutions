// HDLBits: Exams/m2014_q4j  —  https://hdlbits.01xz.net/wiki/Exams/m2014_q4j
// 4-bit ripple-carry adder built from four 1-bit full adders.
// Each fadd stage passes its carry-out to the next stage's carry-in.
// The final carry-out (cout[3]) becomes sum[4] (the MSB of the 5-bit result).

module top_module (
    input [3:0] x,
    input [3:0] y,
    output [4:0] sum
);
    wire [3:0] cout;
    fadd fadd0 (x[0], y[0], 1'b0, cout[0], sum[0]);  // LSB: carry-in = 0
    fadd fadd1 (x[1], y[1], cout[0], cout[1], sum[1]);
    fadd fadd2 (x[2], y[2], cout[1], cout[2], sum[2]);
    fadd fadd3 (x[3], y[3], cout[2], cout[3], sum[3]); // MSB
    assign sum[4] = cout[3];                            // final carry-out = sum MSB
endmodule

// 1-bit full adder
// cout = majority(a, b, cin), sum = parity(a, b, cin)
module fadd(
    input a, b, cin,
    output cout, sum
);
    assign cout = a & b + (a & cin) ^ (b & cin);  // carry: ab + ac + bc (xor avoids double-count)
    assign sum = a ^ b ^ cin;                      // sum: odd parity of a, b, cin
endmodule
