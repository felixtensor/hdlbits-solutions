// HDLBits: Rotate100  —  https://hdlbits.01xz.net/wiki/Rotate100
// 100-bit left/right rotator (barrel shifter with wrap-around).
// ena = 01 → rotate right (LSB wraps to MSB): q <= {q[0], q[99:1]}
// ena = 10 → rotate left  (MSB wraps to LSB): q <= {q[98:0], q[99]}
// ena = 00 or 11 → hold. ^ena detects that exactly one enable bit is set.

module top_module(
    input clk,
    input load,
    input [1:0] ena,
    input [99:0] data,
    output reg [99:0] q
);
    always @ (posedge clk) begin
        if (load)
            q <= data;
        else if (^ena) begin            // XOR reduction: true when ena has odd parity (01 or 10)
            case (ena)
                2'b01   : q <= {q[0], q[99:1]};     // right rotate: LSB → MSB position
                2'b10   : q <= {q[98:0], q[99]};    // left rotate:  MSB → LSB position
            endcase
        end
    end
endmodule
