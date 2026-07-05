// HDLBits: Cs450/counter_2bc  —  https://hdlbits.01xz.net/wiki/Cs450/counter_2bc
// 2-bit saturating branch-prediction counter (bimodal predictor).
//
// 4 states: SNT(00) → WNT(01) → WT(10) → ST(11)
//   SNT = Strongly Not Taken (00)
//   WNT = Weakly Not Taken   (01)
//   WT  = Weakly Taken       (10)
//   ST  = Strongly Taken     (11)
//
// Training: taken → increment (saturating at ST), not taken → decrement (saturating at SNT)
// Prediction: MSB of counter — 1 → taken, 0 → not taken

module top_module(
    input clk,
    input areset,
    input train_valid,
    input train_taken,
    output reg [1:0] state
);
    localparam SNT = 2'b00;    // Strongly Not Taken
    localparam WNT = 2'b01;    // Weakly Not Taken
    localparam WT = 2'b10;     // Weakly Taken
    localparam ST = 2'b11;     // Strongly Taken

    always @ (posedge clk or posedge areset) begin
        if (areset)
            state <= WNT;                        // reset to weakly not-taken
        else if (train_valid) begin
            if (train_taken)
                state <= (state == ST) ? ST : (state + 2'b1);   // saturating increment
            else
                state <= (state == SNT) ? SNT : (state - 2'b1); // saturating decrement
        end
    end
endmodule
