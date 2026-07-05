// HDLBits: Exams/review2015_shiftcount  —  https://hdlbits.01xz.net/wiki/Exams/review2015_shiftcount

module top_module (
    input clk,
    input shift_ena,
    input count_ena,
    input data,
    output reg [3:0] q
);
    always @ (posedge clk) begin
        if (shift_ena == 1)
            q <= {q[2:0], data};
        else if (count_ena == 1)
            q <= q - 4'b1;
        else
            q <= q;
    end
endmodule
