// HDLBits: Tb/tff  —  https://hdlbits.01xz.net/wiki/Tb/tff

module top_module ();
	reg clk;
    reg reset;
    reg t;
    wire q;
    
    tff tff0 (.clk(clk),
              .reset(reset),
              .t(t),
              .q(q));
    initial begin
        clk = 0;
        reset = 1'b1;
        t = 1'b0;
        #10
        reset = 1'b0;
        t = 1'b1;
    end
    
    always #5 clk = ~clk;
endmodule
