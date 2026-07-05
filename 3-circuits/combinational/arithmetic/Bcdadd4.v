// HDLBits: Bcdadd4  —  https://hdlbits.01xz.net/wiki/Bcdadd4
// 4-digit (16-bit) BCD ripple-carry adder.
// Each bcd_fadd adds one BCD digit (4 bits) and produces a carry-out.
// The carry-out of stage N becomes the carry-in of stage N+1.
// temp[3] is the final carry-out for the entire 16-bit addition.

module top_module (
    input [15:0] a, b,
    input cin,
    output cout,
    output [15:0] sum );

    wire [3:0] temp;                                              // carry chain between digits
    bcd_fadd bcdd0 (a[3:0], b[3:0], cin, temp[0], sum[3:0]);     // ones digit
    bcd_fadd bcdd1 (a[7:4], b[7:4], temp[0], temp[1], sum[7:4]); // tens digit
    bcd_fadd bcdd2 (a[11:8], b[11:8], temp[1], temp[2], sum[11:8]);    // hundreds
    bcd_fadd bcdd3 (a[15:12], b[15:12], temp[2], temp[3], sum[15:12]); // thousands
    assign cout = temp[3];                                        // overflow beyond 4 digits
endmodule
