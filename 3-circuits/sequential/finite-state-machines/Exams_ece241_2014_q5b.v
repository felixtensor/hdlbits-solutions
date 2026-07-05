// HDLBits: Exams/ece241_2014_q5b  —  https://hdlbits.01xz.net/wiki/Exams/ece241_2014_q5b
// Two-state FSM with asynchronous reset. Before the first x=1, z follows x;
// after that transition, z follows ~x.

module top_module (
    input clk,
    input areset,
    input x,
    output z
);
    localparam A = 1'b0, B = 1'b1;
    reg state, next_state;

    always @ (*) begin
        case (state)
            A        :    next_state = x ? B : A;
            B        :    next_state = B;
            default :     next_state = A;
        endcase
    end

    always @ (posedge clk or posedge areset) begin
        if (areset)
            state <= A;
        else
            state <= next_state;
    end

    assign z = (state ** A) ? x : ~x;
endmodule
