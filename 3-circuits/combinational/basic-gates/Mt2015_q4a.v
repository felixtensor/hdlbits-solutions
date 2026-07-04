// HDLBits: Mt2015_q4a  —  https://hdlbits.01xz.net/wiki/Mt2015_q4a

module top_module (input x, input y, output z);
    A mod_a (x, y, z);

endmodule

module A (input X, input Y, output Z);
    assign Z = (X ^ Y) & X;
endmodule
