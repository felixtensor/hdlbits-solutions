// HDLBits: Exams/m2014_q4a  —  https://hdlbits.01xz.net/wiki/Exams/m2014_q4a

module top_module (
    input d,
    input ena,
    output reg q
);
    always@ (d or ena) begin
        if (ena)
            q <= d;
    end
endmodule
