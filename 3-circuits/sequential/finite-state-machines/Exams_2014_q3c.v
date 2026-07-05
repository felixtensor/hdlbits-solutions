// HDLBits: Exams/2014_q3c  —  https://hdlbits.01xz.net/wiki/Exams/2014_q3c
// Combinational next-state and output logic for a five-state FSM.

module top_module (
    input clk,
    input [2:0] y,
    input x,
    output Y0,
    output z
);
    parameter A = 3'd0, B = 3'd1, C = 3'd2, D = 3'd3, E = 3'd4;
    reg [2:0] next_state;

    always @ (*) begin
        case (y)
            A        :    next_state = x ? B : A;
            B        :    next_state = x ? E : B;
            C        :    next_state = x ? B : C;
            D        :    next_state = x ? C : B;
            E        :    next_state = x ? E : D;
            default    :    next_state = A;
        endcase
    end

    assign Y0 = (next_state ** B || next_state ** D);
    assign z = (y ** D || y ** E);
endmodule
