// HDLBits: Exams/2014_q4b  —  https://hdlbits.01xz.net/wiki/Exams/2014_q4b
// Four chained MUXDFF stages. KEY[1] selects load input R, KEY[2] enables
// shifting through w, and KEY[0] clocks the chain.

module top_module (
    input [3:0] SW,
    input [3:0] KEY,
    output [3:0] LEDR
);
    MUXDFF muxdff3 (KEY[0], KEY[3], SW[3], KEY[1], KEY[2], LEDR[3]);
    MUXDFF muxdff2 (KEY[0], LEDR[3], SW[2], KEY[1], KEY[2], LEDR[2]);
    MUXDFF muxdff1 (KEY[0], LEDR[2], SW[1], KEY[1], KEY[2], LEDR[1]);
    MUXDFF muxdff0 (KEY[0], LEDR[1], SW[0], KEY[1], KEY[2], LEDR[0]);
endmodule

module MUXDFF (
    input clk,
    input w,
    input R,
    input E,
    input L,
    output reg Q
);
    wire tmp;
    assign tmp = L ? R : (E ? w : Q);
    always @ (posedge clk) begin
        Q <= tmp;
    end
endmodule
