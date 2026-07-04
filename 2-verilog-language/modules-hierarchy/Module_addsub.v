// HDLBits: Module_addsub  —  https://hdlbits.01xz.net/wiki/Module_addsub

module top_module(
    input [31:0] a,
    input [31:0] b,
    input sub,
    output [31:0] sum
);
    wire cout;
    wire [31:0] aout;
    assign aout = b ^ {32{sub}};
    add16 add0 (a[15:0], aout[15:0], sub, sum[15:0], cout);
    add16 add1 (a[31:16], aout[31:16], cout, sum[31:16]);
endmodule
