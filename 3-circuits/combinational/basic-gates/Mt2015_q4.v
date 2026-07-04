// HDLBits: Mt2015_q4  —  https://hdlbits.01xz.net/wiki/Mt2015_q4

module top_module (input x, input y, output z);
    wire [3:0] z_out;
    wire [1:0] temp;
    A mod_a0 (x, y, z_out[0]);
    A mod_a1 (x, y, z_out[2]);
    B mod_b0 (x, y, z_out[1]);
    B mod_b1 (x, y, z_out[3]);
    assign temp[0] = z_out[0] | z_out[1];
    assign temp[1] = z_out[2] & z_out[3];
    assign z = temp[0] ^ temp[1];
endmodule

module A (input a_x, input a_y, output a_z);
    assign a_z = (a_x ^ a_y) & a_x;
endmodule

module B (input b_x, input b_y, output b_z);
    assign b_z = ~(b_x ^ b_y);
endmodule
