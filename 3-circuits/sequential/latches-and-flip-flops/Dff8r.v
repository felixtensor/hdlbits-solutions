// HDLBits: Dff8r  —  https://hdlbits.01xz.net/wiki/Dff8r

module top_module (
    input clk,
    input reset,            // Synchronous reset
    input [7:0] d,
    output reg [7:0] q
);
    always @ (posedge clk) begin
        if(reset)
            q <= 0;
        else
            q <= d;
    end
endmodule
