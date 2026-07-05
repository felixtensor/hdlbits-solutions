// HDLBits: Bcdadd100  —  https://hdlbits.01xz.net/wiki/Bcdadd100
// 100-digit (400-bit) BCD adder using generate-for to instantiate 99 bcd_fadd modules.
// The first digit (LSB) is instantiated explicitly to connect cin.
// generate-for loops over the remaining 99 digits, chaining carry-out to carry-in.

module top_module(
    input [399:0] a, b,
    input cin,
    output cout,
    output [399:0] sum );

    wire [399:0] out;    // carry chain uses out[0], out[4], ..., out[396]

    // LSB digit (a[3:0] + b[3:0]) with external cin
    bcd_fadd bcdd (.a(a[3:0]), .b(b[3:0]), .cin(cin), .cout(out[0]), .sum(sum[3:0]));
    assign cout = out[396];     // final carry-out from digit 99 (MSB)

    generate
        genvar i;
        for (i = 4; i < 400; i+=4) begin : bcdadd99       // remaining 99 digits (i=4,8,...,396)
            bcd_fadd bcdd (a[(i + 3):(i)], b[(i + 3):(i)], out[i - 4], out[i], sum[(i+3):(i)]);
        end
    endgenerate
endmodule
