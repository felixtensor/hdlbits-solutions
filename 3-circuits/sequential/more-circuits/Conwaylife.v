// HDLBits: Conwaylife  —  https://hdlbits.01xz.net/wiki/Conwaylife
// Conway's Game of Life on a 16x16 toroidal grid (edges wrap around).
//
// Rules: each cell has 8 neighbors. At each clock tick:
//   - 0-1 neighbors → die (under-population)
//   - 2 neighbors   → stay unchanged (survival)
//   - 3 neighbors   → become or stay alive
//   - 4+ neighbors  → die (over-population)
//
// Data layout: 256-bit flat vector → 16x16 2D grid via reg [15:0] mix[15:0]
//               cell (i,j) = mix[i][j], serialized as data[16*i + j]

module top_module(
    input clk,
    input load,
    input [255:0] data,
    output reg [255:0] q
);
    reg [3:0] nb [255:0];       // nb[k] = live neighbor count for cell k (0-8)
    reg [15:0] mix [15:0];      // 16x16 grid state
    integer i, j;

    // Combinational: count live neighbors for every cell
    // Wrap-around: ((i-1)%16+16)%16 gives wraparound row index (handles negative mod)
    always @ (*) begin
        for (i = 0; i < 16; i=i+1) begin
            for (j = 0; j < 16; j=j+1) begin
                 nb[i*16+j] = mix[ ((i-1)%16+16)%16 ][ ((j+1)%16+16)%16 ]+   // top-right
                              mix[ ((i-1)%16+16)%16 ][ j ]+                     // top
                              mix[ ((i-1)%16+16)%16 ][ ((j-1)%16+16)%16 ]+     // top-left
                              mix[ i ][ ((j-1)%16+16)%16 ]+                     // left
                              mix[ ((i+1)%16+16)%16 ][ ((j-1)%16+16)%16 ]+     // bottom-left
                              mix[ ((i+1)%16+16)%16 ][ j ]+                     // bottom
                              mix[ ((i+1)%16+16)%16 ][ ((j+1)%16+16)%16 ]+     // bottom-right
                              mix[ i ][ ((j+1)%16+16)%16 ];                     // right
            end
        end
    end

    // Sequential: update grid state on each clock
    always @ (posedge clk) begin
        if (load) begin
            // Load initial configuration from data
            for (i = 0; i < 16; i=i+1) begin
                for (j = 0; j < 16; j=j+1) begin
                    mix[i][j] <= data[16*i + j];
                end
            end
        end
        else begin
            // Apply Game of Life rules
            for (i = 0; i < 16; i=i+1) begin
                for (j = 0; j < 16; j=j+1) begin
                    if (nb[i*16 + j] < 2)
                        mix[i][j] <= 1'b0;          // die: under-population
                    else if (nb[i*16 + j] == 4'd3)
                        mix[i][j] <= 1'b1;          // exactly 3 neighbors -> alive
                    else if (nb[i*16 + j] > 3)
                        mix[i][j] <= 1'b0;          // die: over-population
                    else
                        mix[i][j] <= mix[i][j];     // exactly 2 neighbors → stay unchanged
                end
            end
        end
    end

    // Combinational: flatten 16x16 grid back to 256-bit output
    always @ (*) begin
        for (i = 0; i < 16; i=i+1) begin
            for (j = 0; j < 16; j=j+1) begin
                q[16*i + j] = mix[i][j];
            end
        end
    end
endmodule
