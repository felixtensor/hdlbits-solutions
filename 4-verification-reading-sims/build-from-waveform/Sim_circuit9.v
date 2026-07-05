// HDLBits: Sim/circuit9  —  https://hdlbits.01xz.net/wiki/Sim/circuit9

module top_module (
    input clk,
    input a,
    output reg [3:0] q
);
    always @ (posedge clk) begin
        if (a)
            q <= 4'h4;
        else
            q <= (q + 4'h1) % 4'h7;
    end
endmodule
