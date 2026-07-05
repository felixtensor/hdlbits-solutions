// HDLBits: Exams/review2015_fsmshift  —  https://hdlbits.01xz.net/wiki/Exams/review2015_fsmshift
// Four-cycle shift-enable generator. shift_ena stays high through B0-B2 and
// deasserts once the FSM reaches B3.

module top_module (
    input clk,
    input reset,      // Synchronous reset
    output reg shift_ena
);
    parameter IDLE = 3'd0, B0 = 3'd1, B1 = 3'd2, B2 = 3'd3, B3 = 3'd4;
    reg [2:0] state, next_state;

    always @ (posedge clk) begin
        if (reset)
            state <= IDLE;
        else
            state <= next_state;
    end

    always @ (*) begin
        case (state)
            IDLE    :    next_state = B0;
            B0        :    next_state = B1;
            B1        :    next_state = B2;
            B2        :    next_state = B3;
            B3        :    next_state = B3;
            default    :    next_state = B3;
        endcase
    end

    always @ (*) begin
        if (state == B3)
            shift_ena = 1'b0;
        else
            shift_ena = 1'b1;
    end
endmodule
