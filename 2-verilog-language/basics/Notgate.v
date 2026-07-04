// HDLBits: Notgate  —  https://hdlbits.01xz.net/wiki/Notgate
// We need to pay attention to similarity and differences between bitwise-NOT (~) and logical-NOT (!) operators, when working with a one-bit here, it doesn't matter which we choose.
// we can view it as a NOT gate

module top_module( input in, output out );
    assign out = ~in;
endmodule
