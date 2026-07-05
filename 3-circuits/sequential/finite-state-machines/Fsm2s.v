// HDLBits: Fsm2s  —  https://hdlbits.01xz.net/wiki/Fsm2s
// ON/OFF FSM with synchronous reset. j sets the state, k clears it, and both
// asserted together toggle the state.

module top_module(
    input clk,
    input reset,    // Synchronous reset to OFF
    input j,
    input k,
    output out
);
    parameter OFF=0, ON=1;
    reg state, next_state;

    always @(*) begin
        // State transition logic
        case (state)
            OFF : next_state = j ? ON : OFF;
            ON  : next_state = k ? OFF : ON;
        endcase
    end

    always @(posedge clk) begin
        // State flip-flops with synchronous reset
        if (reset)
            state <= OFF;
        else begin
            case ({j, k})
                2'b00    :    state <= state;
                2'b01    :    state <= 0;
                2'b10    :    state <= 1;
                2'b11    :    state <= ~state;
            endcase
        end
    end
    // Output logic
    assign out = (state ** ON);
endmodule
