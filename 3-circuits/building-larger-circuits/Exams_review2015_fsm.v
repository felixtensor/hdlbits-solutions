// HDLBits: Exams/review2015_fsm  —  https://hdlbits.01xz.net/wiki/Exams/review2015_fsm
// Control FSM for a sequence-detection timer.
//
// FSM flow:
//   1. Detect "1101" sequence (S → S1 → S11 → S110)
//   2. Shift in 4 bits of delay value (B0→B1→B2→B3), asserting shift_ena during these states
//   3. Count down (Count state), asserting 'counting'. Wait for done_counting.
//   4. Assert 'done', wait for ack, then return to idle (S).
//
// This is the control-only version; Exams_review2015_fancytimer adds the datapath.

module top_module (
    input clk,
    input reset,      // Synchronous reset
    input data,
    output reg shift_ena,
    output reg counting,
    input done_counting,
    output reg done,
    input ack
);
    // FSM states
    localparam S = 0, S1 = 1, S11 = 2, S110 = 3;     // sequence detection: "1101"
    localparam B0 = 4, B1 = 5, B2 = 6, B3 = 7;       // shift in delay value
    localparam Count = 8;                              // countdown
    localparam Wait = 9;                               // wait for ack

    reg [3:0] state, next_state;

    // State register with synchronous reset
    always @ (posedge clk) begin
        if (reset)
            state <= S;
        else
            state <= next_state;
    end

    // Next-state logic
    always @ (*) begin
        case (state)
            S        :    next_state = data ? S1 : S;
            S1        :    next_state = data ? S11 : S;
            S11        :    next_state = data ? S11 : S110;
            S110    :    next_state = data ? B0 : S;         // "1101" detected → start shifting
            B0        :    next_state = B1;
            B1        :    next_state = B2;
            B2        :    next_state = B3;
            B3        :    next_state = Count;                 // delay value loaded → countdown
            Count    :    next_state = done_counting ? Wait : Count;
            Wait    :    next_state = ack ? S : Wait;
            default    :    next_state = S;
        endcase
    end

    // Output logic (combinational): Moore-style outputs
    always @ (*) begin
        shift_ena = (state == B1 || state == B2 || state == B3 || state == B0) ? 1'b1 : 1'b0;
        counting = (state == Count) ? 1'b1 : 1'b0;
        done = (state == Wait) ? 1'b1 : 1'b0;
    end
endmodule
