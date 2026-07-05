// HDLBits: Bugs_addsubz  —  https://hdlbits.01xz.net/wiki/Bugs_addsubz
// 8-bit adder/subtractor with zero detection.
// do_sub=0 → out = a + b;  do_sub=1 → out = a - b.
// The zero flag is set whenever the computed result is zero.

// synthesis verilog_input_version verilog_2001
module top_module (
    input do_sub,
    input [7:0] a,
    input [7:0] b,
    output reg [7:0] out,
    output reg result_is_zero
);//

    always @(*) begin
        if (do_sub)
            out = a - b;
        else
            out = a + b;
        if (out == 8'b0)                 // zero result detected
            result_is_zero = 1;
        else
            result_is_zero = 0;
    end

endmodule
