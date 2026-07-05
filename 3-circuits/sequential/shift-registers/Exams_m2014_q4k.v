// HDLBits: Exams/m2014_q4k  —  https://hdlbits.01xz.net/wiki/Exams/m2014_q4k
// Four-stage shift register built from a reusable D flip-flop module.

module top_module (
    input clk,
    input resetn,   // synchronous reset
    input in,
    output out
);
    wire [3:0] q_tmp;
    dffu dff0 (clk, resetn, in, q_tmp[0]);
    dffu dff1 (clk, resetn, q_tmp[0], q_tmp[1]);
    dffu dff2 (clk, resetn, q_tmp[1], q_tmp[2]);
    dffu dff3 (clk, resetn, q_tmp[2], q_tmp[3]);
    assign out = q_tmp[3];
endmodule

module dffu (
    input clk,
    input reset,
    input d_in,
    output reg q_out
);
    always @ (posedge clk) begin
        if (!reset)
            q_out <= 0;
        else
            q_out <= d_in;
    end
endmodule
