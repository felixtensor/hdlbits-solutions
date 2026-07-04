// HDLBits: Module_cseladd  —  https://hdlbits.01xz.net/wiki/Module_cseladd

module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);	
    wire cout0;
    wire [15:0] cout1, cout2;
    add16 add0 (a[15:0], b[15:0], 1'b0, sum[15:0], cout0);
    add16 add1 (a[31:16], b[31:16], 1'b0, cout1[15:0]);
    add16 add2 (a[31:16], b[31:16], 1'b1, cout2[15:0]);
    
    always @ (*) begin
        case(cout0)
            1'b0 : sum[31:16] <= cout1[15:0];
            2'b1 : sum[31:16] <= cout2[15:0];
        endcase
    end
endmodule
