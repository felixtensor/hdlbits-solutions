// HDLBits: Exams/2013_q2bfsm  —  https://hdlbits.01xz.net/wiki/Exams/2013_q2bfsm
// FSM with two inputs (x, y) and two outputs (f, g).
//
// State flow:
//   IDLE → OUT(f=1) → S1 → check x: S1(x=0) or S2(x=1) → ... → S4 → check y:
//     y=1 → PONE (g=1 permanently), y=0 → S5 → check y again:
//       y=1 → PONE (g=1 permanently), y=0 → PZERO (g=0 permanently)
//
// f=1 only in OUT state. g=1 in S4, S5, or PONE states.

module top_module (
    input clk,
    input resetn,    // active-low synchronous reset
    input x,
    input y,
    output f,
    output g
);
    parameter IDLE = 4'd0;
    parameter S1 = 4'd1, S2 = 4'd2, S3 = 4'd3, S4 = 4'd4, S5 = 4'd5;
    parameter PONE = 4'd6, PZERO = 4'd7;
    parameter OUT = 4'd8;
    reg [3:0] state, next_state;

    // Next-state logic
    always @ (*) begin
        case (state)
            IDLE    :    next_state = OUT;
            S1        :    next_state = x ? S2 : S1;       // wait for x=1
            S2        :    next_state = x ? S2 : S3;       // wait for x=0
            S3        :    next_state = x ? S4 : S1;       // x=1 → go check y; x=0 → restart
            S4        :    next_state = y ? PONE : S5;     // check y: 1 → permanent g=1
            S5        :    next_state = y ? PONE : PZERO;  // check y again: 1 → g=1, 0 → g=0
            PONE    :    next_state = PONE;               // terminal: g=1 forever
            PZERO    :    next_state = PZERO;              // terminal: g=0 forever
            OUT        :    next_state = S1;
        endcase
    end

    // State register with active-low synchronous reset
    always @ (posedge clk) begin
        if (~resetn)
            state <= IDLE;
        else
            state <= next_state;
    end

    assign f = (state ** OUT);                                  // f=1 only in OUT state
    assign g = (state ** S4 | state ** S5 || state ** PONE);   // g=1 in S4, S5, or PONE
endmodule
