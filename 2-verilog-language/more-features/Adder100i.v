// HDLBits: Adder100i  —  https://hdlbits.01xz.net/wiki/Adder100i

module top_module( 
    input [99:0] a, b,
    input cin,
    output [99:0] cout,
    output [99:0] sum );
    
    assign {cout[0], sum[0]} = a[0] + b[0] + cin;
    genvar i;
    generate
        for (i = 1; i < 100 ; i++) begin : top_module
            fadder100 fadder0 (.A(a[i]), .B(b[i]), .fcin(cout[i - 1]), .Cout(cout[i]),
                               .Sum(sum[i]));
        end
    endgenerate

endmodule

module fadder100 (input A, B,
                  input fcin,
                  output Cout, Sum);
    assign {Cout, Sum} = A + B + fcin;
endmodule
