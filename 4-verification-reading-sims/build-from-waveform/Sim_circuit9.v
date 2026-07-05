// HDLBits: Sim/circuit9  —  https://hdlbits.01xz.net/wiki/Sim/circuit9

module top_module (
    input clk,
    input a,
    output reg [2:0] q
);
    always @ (posedge clk) begin
        if (a)
            q <= 3'h4;
        else
            q <= (q + 3'h1) % 3'h7;
    end
endmodule
