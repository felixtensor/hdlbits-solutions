// HDLBits: 7458  —  https://hdlbits.01xz.net/wiki/7458
// Implement a 7458 chip: two AND-OR cascades sharing inputs.
// Top:    p1y = (p1a & p1b & p1c) | (p1d & p1e & p1f)   — two 3-input ANDs into an OR
// Bottom: p2y = (p2a & p2b) | (p2c & p2d)                — two 2-input ANDs into an OR

module top_module (
    input p1a, p1b, p1c, p1d, p1e, p1f,
    output p1y,
    input p2a, p2b, p2c, p2d,
    output p2y
);
    wire w1;
    wire w2;
    wire w3;
    wire w4;
    assign w1 = p1a & p1b & p1c;     // top first AND gate
    assign w2 = p1d & p1e & p1f;     // top second AND gate
    assign p1y = w1 | w2;            // top OR gate
    assign w3 = p2a & p2b;           // bottom first AND gate
    assign w4 = p2c & p2d;           // bottom second AND gate
    assign p2y = w3 | w4;            // bottom OR gate
endmodule
