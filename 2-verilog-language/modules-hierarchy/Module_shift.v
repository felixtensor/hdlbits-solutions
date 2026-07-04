// HDLBits: Module_shift  —  https://hdlbits.01xz.net/wiki/Module_shift

module top_module ( input clk, input d, output q );
    wire [1:0] q_net;
    my_dff dff0 (.d(d), .clk(clk), .q(q_net[0]));
    my_dff dff1 (.d(q_net[0]), .clk(clk), .q(q_net[1]));
    my_dff dff2 (.d(q_net[1]), .clk(clk), .q(q));
endmodule
