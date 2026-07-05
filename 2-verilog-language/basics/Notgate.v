// HDLBits: Notgate  —  https://hdlbits.01xz.net/wiki/Notgate
// Single-bit inverter using bitwise NOT.

module top_module( input in, output out );
    assign out = ~in;
endmodule
