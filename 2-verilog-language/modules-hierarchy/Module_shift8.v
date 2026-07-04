// HDLBits: Module_shift8  —  https://hdlbits.01xz.net/wiki/Module_shift8

module top_module ( 
    input clk, 
    input [7:0] d, 
    input [1:0] sel, 
    output [7:0] q 
);
    wire [7:0] a, b, c;
    my_dff8 dff0 (.d(d), .clk(clk), .q(a));
    my_dff8 dff1 (.d(a), .clk(clk), .q(b));
    my_dff8 dff2 (.d(b), .clk(clk), .q(c));
    
    always @(*) begin
        case (sel)
            2'b00 : q <= d;
            2'b01 : q <= a;
            2'b10 : q <= b;
            2'b11 : q <= c;
        endcase
    end
endmodule
