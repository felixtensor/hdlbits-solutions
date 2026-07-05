// HDLBits: Cs450/history_shift  —  https://hdlbits.01xz.net/wiki/Cs450/history_shift
// 32-bit Global History Register (GHR) for branch prediction.
//
// The GHR is a shift register that tracks the outcomes of recent branches:
//   - During prediction: appends predict_taken to GHR (shift left, new bit in LSB)
//   - On mispredict: rewinds GHR to the train_history checkpoint and appends the
//     corrected train_taken outcome
//   - On reset: clears all history bits to 0

module top_module(
    input clk,
    input areset,

    input predict_valid,
    input predict_taken,
    output reg [31:0] predict_history,

    input train_mispredicted,
    input train_taken,
    input [31:0] train_history          // GHR snapshot saved at prediction time (for recovery)
);
    always @ (posedge clk, posedge areset) begin
        if (areset)
            predict_history <= 0;
        else if (train_mispredicted)
            predict_history <= {train_history[30:0], train_taken};   // restore + correct
        else if (predict_valid)
            predict_history <= {predict_history[30:0], predict_taken}; // shift + append
    end
endmodule
