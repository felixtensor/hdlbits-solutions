// HDLBits: Conwaylife  —  https://hdlbits.01xz.net/wiki/Conwaylife
// Conway's Game of Life on a 16x16 toroidal grid (edges wrap around).
//
// Rules: each cell has 8 neighbors. At each clock tick:
//   - 0-1 neighbors → die (under-population)
//   - 2 neighbors   → stay unchanged (survival)
//   - 3 neighbors   → become or stay alive
//   - 4+ neighbors  → die (over-population)
//
// Data layout: 256-bit flat vector -> 16x16 grid.
//               cell (i,j) is serialized as data[16*i + j].

module top_module(
    input clk,
    input load,
    input [255:0] data,
    output reg [255:0] q
);
    reg [255:0] next_q;
    reg [3:0] neighbors;        // live neighbor count for one cell (0-8)
    integer i, j;
    integer up, down, left, right;

    always @ (*) begin
        next_q = q;
        for (i = 0; i < 16; i=i+1) begin
            for (j = 0; j < 16; j=j+1) begin
                up = (i == 0) ? 15 : i - 1;
                down = (i == 15) ? 0 : i + 1;
                left = (j == 0) ? 15 : j - 1;
                right = (j == 15) ? 0 : j + 1;
                neighbors = q[16*up + left] +
                            q[16*up + j] +
                            q[16*up + right] +
                            q[16*i + left] +
                            q[16*i + right] +
                            q[16*down + left] +
                            q[16*down + j] +
                            q[16*down + right];
                case (neighbors)
                    4'd2: next_q[16*i + j] = q[16*i + j];
                    4'd3: next_q[16*i + j] = 1'b1;
                    default: next_q[16*i + j] = 1'b0;
                endcase
            end
        end
    end

    always @ (posedge clk) begin
        if (load)
            q <= data;
        else
            q <= next_q;
    end
endmodule
