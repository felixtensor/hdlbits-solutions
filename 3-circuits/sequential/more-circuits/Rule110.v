// HDLBits: Rule110  —  https://hdlbits.01xz.net/wiki/Rule110

module top_module(
    input clk,
    input load,
    input [511:0] data,
    output [511:0] q ); 
    always @ (posedge clk) begin
        if (load)
        	q <= data;
        else begin
            q[0] <= q[0];
            q[511] <= (q[511] ^ q[510]) || q[510];
            for (int i = 1; i < 511; i=i+1)
                q[i] <= q[i] & (~q[i-1]) | (~q[i+1]) & q[i-1] | (~q[i]) & q[i-1]; // logical expression: F = b ^ c + ~a & c;
        end
    end
endmodule
