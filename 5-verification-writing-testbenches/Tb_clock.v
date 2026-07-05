// HDLBits: Tb/clock  —  https://hdlbits.01xz.net/wiki/Tb/clock

module top_module ();
    reg clk;
     initial begin
        clk = 0;
        forever begin
        #5 clk = ~clk;
         end
    end
    dut dut_0 (clk);
endmodule
