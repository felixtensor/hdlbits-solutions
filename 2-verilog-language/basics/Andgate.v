// HDLBits: Andgate  —  https://hdlbits.01xz.net/wiki/Andgate
// Analogy to the previous question, we can get the solution easily.

module top_module( 
    input a, 
    input b, 
    output out );
	assign out = a & b;
endmodule
