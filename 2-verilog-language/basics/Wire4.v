// HDLBits: Wire4  —  https://hdlbits.01xz.net/wiki/Wire4
// Connect outputs in order: w=a, x=b, y=b, z=c.

module top_module(
    input a,b,c,
    output w,x,y,z
);
    assign {w,x,y,z} = {a,b,b,c}; // Concatenation keeps the mapping compact.
endmodule
