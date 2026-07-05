// HDLBits: Module_fadd  —  https://hdlbits.01xz.net/wiki/Module_fadd

module top_module (
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
    wire cout;
    add16 add_0 (.a(a[31:16]), .b(b[31:16]), .cin(cout), .cout(), .sum(sum[31:16]));
    add16 add_1 (.a(a[15:0]), .b(b[15:0]), .cin(1'b0), .cout(cout), .sum(sum[15:0]));
endmodule

module add1 ( input a, input b, input cin,   output sum, output cout );
    assign sum = a ^ b ^ cin;
    assign cout = a&b | a&cin | b&cin;
// Full adder module here
endmodule
