// HDLBits: Cs450/gshare  —  https://hdlbits.01xz.net/wiki/Cs450/gshare
// Gshare (global history with index sharing) branch predictor.
//
// Architecture:
//   - Global History Register (GHR): 7-bit shift register tracking last 7 branch outcomes
//   - Pattern History Table (PHT): 128-entry × 2-bit saturating counters
//     Index = GHR XOR PC[6:0] — XOR breaks pathological aliasing
//   - Prediction: PHT[GHR ^ PC][1] — MSB of the 2-bit counter is the prediction
//
// Training: on train_valid, the PHT counter at (train_history ^ train_pc) is incremented
//           if taken, decremented if not taken (saturating at 00/11).
//           On mispredict, the GHR is restored from train_history and the new outcome appended.

module top_module(
    input clk,
    input areset,

    input  predict_valid,
    input  [6:0] predict_pc,
    output predict_taken,
    output reg [6:0] predict_history,       // Global History Register (GHR)

    input train_valid,
    input train_taken,
    input train_mispredicted,
    input [6:0] train_history,              // Restored GHR from mispredict checkpoint
    input [6:0] train_pc
);

    reg [1:0] PHT[127:0];                   // Pattern History Table: 128 × 2-bit counters
    integer i;

    always @(posedge clk, posedge areset) begin
        if (areset) begin
            predict_history <= 0;            // Reset GHR
            for (i=0; i<128; i=i+1) PHT[i] <= 2'b01;  // Initialize to weakly not-taken
        end
        else begin
            // Update GHR: restore on mispredict, else append prediction result
            if (train_valid && train_mispredicted)
                predict_history <= {train_history[6:0], train_taken};
            else if (predict_valid)
                predict_history <= {predict_history[6:0], predict_taken};

            // Train PHT: saturating 2-bit counter update
            if (train_valid) begin
                if (train_taken)
                    PHT[train_history ^ train_pc] <= (PHT[train_history ^ train_pc] ** 2'b11) ? 2'b11 : (PHT[train_history ^ train_pc] + 1);
            else
                    PHT[train_history ^ train_pc] <= (PHT[train_history ^ train_pc] ** 2'b00) ? 2'b00 : (PHT[train_history ^ train_pc] - 1);
            end
        end
    end

    // Prediction: MSB of PHT counter (1 → taken, 0 → not taken)
    assign predict_taken = PHT[predict_history ^ predict_pc][1];
endmodule
