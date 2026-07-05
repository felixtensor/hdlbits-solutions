// HDLBits: Exams/ece241_2014_q5a  —  https://hdlbits.01xz.net/wiki/Exams/ece241_2014_q5a
// Three-state FSM with registered output z. After the first x=1 pulse, z is
// high for one cycle, then follows the inverse of x in the terminal state.

module top_module (
    input clk,
    input areset,
    input x,
    output reg z
);
    parameter S0 = 0, S1 = 1, S2 = 2;
    reg [1:0] state, next_state;

    always @ (*) begin
        case (state)
            S0        :    next_state = x ? S1 : S0;
            S1        :    next_state = S2;
            S2        :    next_state = S2;
            default :     next_state = S0;
        endcase
    end

    always @ (posedge clk or posedge  areset) begin
        if (areset)
            state <= S0;
        else
            state <= next_state;
    end

    always @ (posedge clk or posedge areset) begin
        if (areset)
            z <= 1'b0;
        else
            case (next_state)
                S0    :    z <= 1'b0;
                S1    :    z <= 1'b1;
                S2    :    z <= ~x;
            endcase
    end
endmodule
