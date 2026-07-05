// HDLBits: Edgedetect2  —  https://hdlbits.01xz.net/wiki/Edgedetect2
// Edge detector: detects both rising and falling edges on each bit of 'in'.
// XOR of current input with previous cycle's input:
//   in XOR in_prev → 1 when the bit changed (either 0→1 or 1→0)

module top_module (
    input clk,
    input [7:0] in,
    output reg [7:0] anyedge
);
    reg [7:0] inverse;                              // delay in by 1 cycle (in_prev)
    always @ (posedge clk) begin
            inverse <= in;                          // store current value for next cycle
            anyedge <= in ^ inverse;                // edge = change detected (XOR with previous)
    end
endmodule
