// HDLBits: Always_casez  —  https://hdlbits.01xz.net/wiki/Always_casez
// Priority encoder: find the position of the least-significant '1' bit.
// Uses casez, where 'z' bits in the case item are treated as "don't care" during matching.
// The first matching pattern gives priority to lower bit positions (LSB first).

// synthesis verilog_input_version verilog_2001
module top_module (
    input [7:0] in,
    output reg [2:0] pos  );

    always @(*) begin
        casez (in)
            8'bzzzzzzz1 : pos = 3'h0;   // bit 0 is 1 (highest priority, LSB first)
            8'bzzzzzz10 : pos = 3'h1;   // bit 1 is 1
            8'bzzzzz100 : pos = 3'h2;   // bit 2 is 1
            8'bzzzz1000 : pos = 3'h3;   // bit 3 is 1
            8'bzzz10000 : pos = 3'h4;   // bit 4 is 1
            8'bzz100000 : pos = 3'h5;   // bit 5 is 1
            8'bz1000000 : pos = 3'h6;   // bit 6 is 1
            8'b10000000 : pos = 3'h7;   // bit 7 is 1 (lowest priority)
            default : pos = 3'h0;        // no bits set → default 0
        endcase
    end
endmodule
