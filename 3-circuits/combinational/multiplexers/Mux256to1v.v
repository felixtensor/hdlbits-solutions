// HDLBits: Mux256to1v  —  https://hdlbits.01xz.net/wiki/Mux256to1v
// 256-to-1 multiplexer, 4 bits wide per input.
// Each input is a 4-bit slice of the 1024-bit 'in' vector.
// sel selects which 4-bit slice to output: out = in[sel*4 +: 4]

module top_module(
    input [1023:0] in,
    input [7:0] sel,
    output [3:0] out );
    assign out = {in[sel * 4 + 3], in[sel * 4 + 2], in[sel * 4 + 1], in[sel * 4]};
endmodule
