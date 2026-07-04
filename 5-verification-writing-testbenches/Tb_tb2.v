// HDLBits: Tb/tb2  —  https://hdlbits.01xz.net/wiki/Tb/tb2

module top_module();
	reg clk;
    reg in;
    reg [2:0] S;
    wire out;
    q7 q7_ins (clk, in, S, out);
    
    always #5 clk = ~clk;
    
    initial begin
    	clk <= 0;
        in <= 0;
        S <= 3'b010;
        #10 S <= 3'b110;
        #10 in <= 1; S <= 3'b010;
        #10 in <= 0; S <= 3'b111;
        #10 in <= 1; S <= 3'b000;
        #30 in <= 0;
    end
endmodule
