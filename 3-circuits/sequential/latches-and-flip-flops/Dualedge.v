// HDLBits: Dualedge  —  https://hdlbits.01xz.net/wiki/Dualedge

module top_module (
    input clk,
    input d,
    output q
);
	reg q_0;
    reg q_1;
    always @ (posedge clk) begin
    	q_0 = d ^ q_1;
    end
    always @ (negedge clk) begin
        q_1 = d ^ q_0;
    end
    assign q = q_0 ^ q_1;
endmodule
