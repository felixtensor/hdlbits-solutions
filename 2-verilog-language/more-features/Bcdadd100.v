// HDLBits: Bcdadd100  —  https://hdlbits.01xz.net/wiki/Bcdadd100
// 100-digit (400-bit) BCD adder.

module top_module(
    input [399:0] a, b,
    input cin,
    output reg cout,
    output reg [399:0] sum
);
    reg [100:0] carry;
    reg [4:0] digit_sum;
    integer i;

    always @ (*) begin
        carry[0] = cin;
        for (i = 0; i < 100; i=i+1) begin
            digit_sum = a[i*4 +: 4] + b[i*4 +: 4] + carry[i];
            if (digit_sum > 5'd9) begin
                digit_sum = digit_sum + 5'd6;
                sum[i*4 +: 4] = digit_sum[3:0];
                carry[i+1] = 1'b1;
            end
            else begin
                sum[i*4 +: 4] = digit_sum[3:0];
                carry[i+1] = 1'b0;
            end
        end
        cout = carry[100];
    end
endmodule
