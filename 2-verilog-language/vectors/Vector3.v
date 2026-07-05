// HDLBits: Vector3  —  https://hdlbits.01xz.net/wiki/Vector3
// Pack selected input slices into four 8-bit output vectors.

module top_module (
    input [4:0] a, b, c, d, e, f,
    output [7:0] w, x, y, z
);
    assign {w, x, y, z} = {a[4:0],b[4:2],b[1:0],c[4:0],d[4],d[3:0],e[4:1],e[0],f[4:0],2'b11};

endmodule
