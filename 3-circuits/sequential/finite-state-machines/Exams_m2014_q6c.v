// HDLBits: Exams/m2014_q6c  —  https://hdlbits.01xz.net/wiki/Exams/m2014_q6c
// Derive the next-state logic equations for a 6-state FSM from its one-hot encoded
// current state (y[6:1]) and input w. Each bit of next_state represents whether
// the corresponding state will be active in the next clock cycle.
//
// States: A(y[1]), B(y[2]), C(y[3]), D(y[4]), E(y[5]), F(y[6])
// Y2 = next_state[1] → state B active next cycle
// Y4 = next_state[3] → state D active next cycle

module top_module (
    input [6:1] y,
    input w,
    output Y2,
    output Y4);

    wire [5:0] next_state;

    // Next-state logic: each line = when does this state become active
    assign next_state[5] = y[4] & ~w;                           // → state F (y[6]): from D when !w
    assign next_state[4] = y[3] & ~w | y[5] & ~w;               // → state E (y[5]): from C or F when !w
    assign next_state[3] = y[2] & w | y[3] & w | y[5] & w | y[6] & w;  // → state D (y[4]): from B,C,E,F when w
    assign next_state[2] = y[2] & ~w | y[6] & ~w;               // → state C (y[3]): from B or F when !w
    assign next_state[1] = y[1] & ~w;                           // → state B (y[2]): from A when !w
    assign next_state[0] = y[1] & w | y[4] & w;                 // → state A (y[1]): from A or D when w

    assign Y2 = next_state[1];   // Y2 = state B active next cycle
    assign Y4 = next_state[3];   // Y4 = state D active next cycle
endmodule
