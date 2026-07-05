// HDLBits: Rule110  —  https://hdlbits.01xz.net/wiki/Rule110
// 1D cellular automaton — Rule 110 (Turing-complete elementary CA).
//
// Each cell updates based on its own value and its two neighbors:
//   pattern 111 110 101 100 011 010 001 000
//   next    0   1   1   0   1   1   1   0  → binary 01101110 = Rule 110
//
// Boundary conditions: outside-neighbor bits are 0, so q[0] holds and
// q[511] simplifies to a function of q[511] and q[510].
// Shift-and-update: all cells update simultaneously each clock cycle.

module top_module(
    input clk,
    input load,
    input [511:0] data,
    output reg [511:0] q
);
    always @ (posedge clk) begin
        if (load)
            q <= data;
        else begin
            q[0] <= q[0];                                        // left boundary: holds value
            q[511] <= (q[511] ^ q[510]) || q[510];               // right boundary with outside neighbor 0
            for (int i = 1; i < 511; i=i+1)
                q[i] <= q[i] & (~q[i-1]) | (~q[i+1]) & q[i-1] | (~q[i]) & q[i-1]; // Rule 110: F = b ^ c + ~a & c
        end
    end
endmodule
