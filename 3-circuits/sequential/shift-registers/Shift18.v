// HDLBits: Shift18  —  https://hdlbits.01xz.net/wiki/Shift18
// 64-bit shifter with load, logical left shifts, and arithmetic right shifts.
// amount selects shift by 1 or 8 positions.

module top_module(
    input clk,
    input load,
    input ena,
    input [1:0] amount,
    input [63:0] data,
    output reg [63:0] q
);
    always @ (posedge clk) begin
        if (load)
            q <= data;
        else if (ena) begin
            case (amount)
                2'b00    : q <= {q[62:0], 1'b0};
                2'b01    : q <= {q[55:0], 8'b0};
                2'b10    : begin
                            if (q[63] != 0)
                                q <= {1'b1, q[63:1]};
                            else
                                q <= {1'b0, q[63:1]};
                          end
                2'b11    :  begin
                            if (q[63] != 0)
                                q <= {8'hff, q[63:8]};
                            else
                                q <= {8'h00, q[63:8]};
                          end
            endcase
           end
        else q <= q;
    end
endmodule
