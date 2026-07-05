// HDLBits: Shift4  —  https://hdlbits.01xz.net/wiki/Shift4

module top_module(
    input clk,
    input areset,  // async active-high reset to zero
    input load,
    input ena,
    input [3:0] data,
    output reg [3:0] q
);
    always @ (posedge clk or posedge areset) begin
        if (areset)
            q <= 4'b0;
        else begin
            if (load || load && ena)
                q <= data;
            else if (ena)
                q <= q >> 1;
        end
    end
endmodule
