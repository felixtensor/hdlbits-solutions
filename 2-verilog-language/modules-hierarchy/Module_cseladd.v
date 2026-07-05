// HDLBits: Module_cseladd  —  https://hdlbits.01xz.net/wiki/Module_cseladd
// 32-bit Carry-Select Adder: computes both possible results for the upper 16 bits
// in parallel, then selects the correct one based on the lower-half carry-out.
//
// Structure:
//   add0: lower 16 bits (a[15:0] + b[15:0]), produces sum[15:0] and carry-out cout0
//   add1: upper 16 bits assuming carry-in = 0
//   add2: upper 16 bits assuming carry-in = 1
//   Mux: select add1 or add2 result based on actual cout0
//
// Tradeoff: uses ~50% more hardware than ripple-carry, but reduces worst-case
// delay by computing both carry scenarios concurrently.

module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
    wire cout0;
    wire [15:0] sum0, sum1;
    add16 add0 (.a(a[15:0]), .b(b[15:0]), .cin(1'b0), .sum(sum[15:0]), .cout(cout0));
    add16 add1 (.a(a[31:16]), .b(b[31:16]), .cin(1'b0), .sum(sum0), .cout());
    add16 add2 (.a(a[31:16]), .b(b[31:16]), .cin(1'b1), .sum(sum1), .cout());

    assign sum[31:16] = cout0 ? sum1 : sum0;
endmodule
