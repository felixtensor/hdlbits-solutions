// HDLBits: Edgedetect  —  https://hdlbits.01xz.net/wiki/Edgedetect

module top_module (
    input clk,
    input [7:0] in,
    output reg [7:0] pedge
);
    reg [7:0] inverse;
    always @ (posedge clk) begin
        inverse <= in;
        pedge <= in & ~inverse;
    end
endmodule
