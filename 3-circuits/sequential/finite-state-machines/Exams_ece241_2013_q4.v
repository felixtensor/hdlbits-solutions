// HDLBits: Exams/ece241_2013_q4  —  https://hdlbits.01xz.net/wiki/Exams/ece241_2013_q4
// Water-level controller FSM. States encode the active sensor range and the
// transition direction so dfr can indicate whether the level is falling.

module top_module (
    input clk,
    input reset,
    input [3:1] s,
    output reg fr3,
    output reg fr2,
    output reg fr1,
    output reg dfr
);
    parameter S0 = 3'd0, S1 = 3'd1, S12 = 3'd2, S2 = 3'd3, S23 = 3'd4, S3 = 3'd5;
    reg [2:0] state, next_state;

    // State transition logic
    always @ (*) begin
        case (state)
            S0        :    next_state = s[1] ? S1 : S0;
            S1        :    next_state = s[2] ? S2 : (s[1] ? S1 : S0);
            S12        :    next_state = s[2] ? S2 : (s[1] ? S12 : S0);
            S2        :    next_state = s[3] ? S3 : (s[2] ? S2 : S12);
            S23        :    next_state = s[3] ? S3 : (s[2] ? S23 : S12);
            S3        :    next_state = s[3] ? S3 : S23;
            default    :    next_state = 'dx;
        endcase
    end

    // State flip-flops with synchronous reset
    always @ (posedge clk) begin
        if (reset)
            state <= S0;
        else
            state <= next_state;
    end
    // Combinational output logic
    always @ (*) begin
        case (state)
            S0        :    {fr3, fr2, fr1, dfr} = 4'b1111;
            S1        :    {fr3, fr2, fr1, dfr} = 4'b0110;
            S12        :    {fr3, fr2, fr1, dfr} = 4'b0111;
            S2        :    {fr3, fr2, fr1, dfr} = 4'b0010;
            S23        :    {fr3, fr2, fr1, dfr} = 4'b0011;
            S3        :    {fr3, fr2, fr1, dfr} = 4'b0000;
            default    :    {fr3, fr2, fr1, dfr} = 'x;
        endcase
    end
endmodule
