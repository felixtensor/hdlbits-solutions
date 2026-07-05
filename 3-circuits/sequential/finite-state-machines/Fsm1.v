// HDLBits: Fsm1  —  https://hdlbits.01xz.net/wiki/Fsm1
// Two-state FSM with asynchronous reset to B. The output is high in state B.

module top_module(
    input clk,
    input areset,    // Asynchronous reset to state B
    input in,
    output out
);
    parameter A=0, B=1;
    reg state, next_state;

    always @(*) begin
        case (state)
            A: next_state = in ? A : B;
            B: next_state = in ? B : A;
        endcase
    end

    always @(posedge clk, posedge areset) begin
        // State flip-flops with asynchronous reset
        if (areset)
            state <= B;
        else
            state <= next_state;
    end

    // Output logic
    assign out = (state == B);

endmodule
