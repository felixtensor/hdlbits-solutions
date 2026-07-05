// HDLBits: Exams/review2015_fsmseq  —  https://hdlbits.01xz.net/wiki/Exams/review2015_fsmseq
// Sequence detector for the "1101" prefix that starts the timer shift phase.
// start_shifting is registered from next_state so it asserts on the transition.

module top_module (
    input clk,
    input reset,      // Synchronous reset
    input data,
    output reg start_shifting
);
    parameter IDLE = 3'b111, S1 = 3'b000, S11 = 3'b001, S110 = 3'b010, S1101 = 3'b011;
    reg [2:0] state, next_state;

    always @ (*) begin
        case (state)
            IDLE    :    next_state = data ? S1 : IDLE;
            S1        :    next_state = data ? S11 : IDLE;
            S11        :    next_state = data ? S11 : S110;
            S110    :    next_state = data ? S1101 : IDLE;
            S1101    :    next_state = S1101;
            default    :    next_state = IDLE;
        endcase
    end

    always @ (posedge clk) begin
        if (reset)
            state <= IDLE;
        else
            state <= next_state;
    end

    always @ (posedge clk) begin
        if (reset)
            start_shifting <= 1'b0;
        else if (next_state == S1101)    // Use next_state so the pulse starts immediately.
            start_shifting <= 1'b1;
    end
endmodule
