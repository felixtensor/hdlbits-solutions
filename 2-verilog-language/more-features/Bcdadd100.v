// HDLBits: Bcdadd100  —  https://hdlbits.01xz.net/wiki/Bcdadd100

module top_module( 
    input [399:0] a, b,
    input cin,
    output cout,
    output [399:0] sum );
	
    wire [399:0] out;
    
    bcd_fadd bcdd (.a(a[3:0]), .b(b[3:0]), .cin(cin), .cout(out[0]), .sum(sum[3:0]));
    assign cout = out[396];
    
    generate
        genvar i;
        for (i = 4; i < 400; i+=4) begin : bcdadd99
            bcd_fadd bcdd (a[(i + 3):(i)], b[(i + 3):(i)], out[i - 4], out[i], sum[(i+3):(i)]);
        end
    endgenerate
endmodule
