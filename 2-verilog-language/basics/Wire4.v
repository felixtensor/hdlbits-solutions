// HDLBits: Wire4  —  https://hdlbits.01xz.net/wiki/Wire4
// Note the linkage of variables: a -> w b -> x b -> y c -> z, When you have multiple assign statements, the order in which they appear in the code does not matter.
// Connect the corresponding outputs to the input signals as in the previous question, the concatenation operator { signal1, signal2, signal3, ...} would be useful here.

module top_module( 
    input a,b,c,
    output w,x,y,z );
    assign {w,x,y,z} = {a,b,b,c}; //concatenation operator using example
endmodule
