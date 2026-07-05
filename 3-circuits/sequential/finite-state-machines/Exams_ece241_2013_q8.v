// HDLBits: Exams/ece241_2013_q8  —  https://hdlbits.01xz.net/wiki/Exams/ece241_2013_q8
// Three-state sequence detector with active-low asynchronous reset.
// z is asserted when the FSM is in S2 and x is high.

module top_module (
    input clk,
    input aresetn,    // Asynchronous active-low reset
    input x,
    output z
);
    parameter S0 = 0, S1 = 1, S2 = 2;
    reg [1:0] state, next_state;

    always @ (*) begin
        case (state)
            S0  :   next_state = x ? S1 : S0;
            S1  :   next_state = x ? S1 : S2;
            S2  :   next_state = x ? S1 : S0;
        endcase
    end

    always @ (posedge clk, negedge aresetn)
        if(~aresetn)
            state <= S0;
        else
            state <= next_state;

    assign z = (state == S2 && x == 1) ? 1'b1 : 1'b0;

endmodule
