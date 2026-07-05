// HDLBits: Popcount3  —  https://hdlbits.01xz.net/wiki/Popcount3

module top_module(
    input [2:0] in,
    output reg [1:0] out
);
    always @ (*) begin
        out = 0;
        for (int i = 0; i < 3; i++) begin
            out = out + in[i];
        end
    end
endmodule
