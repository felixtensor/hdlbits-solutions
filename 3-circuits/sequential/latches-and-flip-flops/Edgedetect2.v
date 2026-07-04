// HDLBits: Edgedetect2  —  https://hdlbits.01xz.net/wiki/Edgedetect2

module top_module (
    input clk,
    input [7:0] in,
    output [7:0] anyedge
);
    reg [7:0] inverse;
    always @ (posedge clk) begin
            inverse <= in;
            anyedge <= in ^ inverse;
    end
endmodule
