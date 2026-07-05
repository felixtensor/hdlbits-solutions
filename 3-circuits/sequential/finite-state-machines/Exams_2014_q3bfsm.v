// HDLBits: Exams/2014_q3bfsm  —  https://hdlbits.01xz.net/wiki/Exams/2014_q3bfsm
// Five-state FSM implementation. Output z is asserted in states D and E.

module top_module (
    input clk,
    input reset,   // Synchronous reset
    input x,
    output reg z
);
    parameter A = 3'b000, B = 3'b001, C = 3'b010, D = 3'b011, E = 3'b100;
    reg [2:0] state, next_state;

    always @ (*) begin
        case (state)
            A        :    next_state <= x ? B : A;
            B        :    next_state <= x ? E : B;
            C        :    next_state <= x ? B : C;
            D        :    next_state <= x ? C : B;
            E        :    next_state <= x ? E : D;
            default    :    next_state <= A;
        endcase
    end

    always @ (posedge clk) begin
        if (reset)
            state <= A;
        else
            state <= next_state;
    end

    always @ (*) begin
        if (state == E || state == D)
            z = 1'b1;
        else
            z = 1'b0;
    end
endmodule
