// HDLBits: Exams/2014_q3fsm  —  https://hdlbits.01xz.net/wiki/Exams/2014_q3fsm
// FSM that waits for start signal s, then samples w across a 3-cycle window.
// z is asserted when exactly two sampled w values were high.

module top_module (
    input clk,
    input reset,   // Synchronous reset
    input s,
    input w,
    output z
);
    parameter A = 0, B = 1, B1 = 2, B2 = 4;
    reg [2:0] state;
    reg [2:0] next_state;
    reg [1:0] count;

    always @ (*) begin
        case (state)
            A        :    next_state <= s ? B : A;
            B        :    next_state <= B1;
            B1        :    next_state <= B2;
            B2        :    next_state <= B;
            default    :    next_state <= A;
        endcase
    end

    always @ (posedge clk) begin
        if (reset)
            state <= A;
        else
            state <= next_state;
    end

    always @ (posedge clk) begin
        if (reset)
            count <= 2'b0;
        else if (state == B)
            count <= w;
        else if (state == B1 || state == B2)
            count <= count + w;
    end

    assign z = (state == B && count == 2) ? 1'b1 : 1'b0;
endmodule
