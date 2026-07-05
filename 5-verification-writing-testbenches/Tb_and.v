// HDLBits: Tb/and  —  https://hdlbits.01xz.net/wiki/Tb/and

module top_module();
    reg a, b;
    wire out;
    andgate andgate_0 ({a, b}, out);
    initial begin
            a = 0;    b = 0;
        #10 a = 0;    b = 1;
        #10 a = 1;    b = 0;
        #10 a = 1;    b = 1;
    end
endmodule
