// HDLBits: Exams/2014_q4a  —  https://hdlbits.01xz.net/wiki/Exams/2014_q4a

module top_module (
    input clk,
    input w, R, E, L,
    output reg Q
);
    wire [1:0] temp;
    assign temp[0] = E ? w : Q;
    assign temp[1] = L ? R : temp[0];
    always @ (posedge clk) begin
        Q <= temp[1];
    end
endmodule
