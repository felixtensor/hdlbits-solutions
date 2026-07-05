// HDLBits: Exams/2013_q2afsm  —  https://hdlbits.01xz.net/wiki/Exams/2013_q2afsm
// Fixed-priority arbiter FSM. Request 1 has highest priority, then 2, then 3;
// each grant is held until its matching request deasserts.

module top_module (
    input clk,
    input resetn,    // active-low synchronous reset
    input [3:1] r,   // request
    output reg [3:1] g   // grant
);
    localparam A = 2'b00, B = 2'b01, C = 2'b10, D = 2'b11;
    reg [1:0] state, next_state;

    always @ (*) begin
        case (state)
            A        :    next_state = r[1] ? B : (r[2] ? C : (r[3] ? D : A));
            B        :    next_state = r[1] ? B : A;
            C        :    next_state = r[2] ? C : A;
            D        :    next_state = r[3] ? D : A;
            default    :    next_state = A;
        endcase
    end

    always @ (posedge clk) begin
        if (~resetn)
            state <= A;
        else
            state <= next_state;
    end

    always @ (*) begin
        if (state == B)
            g[1] = 1;
        else if (state == C)
            g[2] = 1;
        else if (state == D)
            g[3] = 1;
        else
            g = 0;
    end

endmodule
