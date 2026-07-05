// HDLBits: Lemmings4  —  https://hdlbits.01xz.net/wiki/Lemmings4
// Lemmings controller with digging and fatal falls. A fall reaching the
// 20-cycle threshold transitions to SPLAT instead of resuming walking.

module top_module(
    input clk,
    input areset,    // Freshly brainwashed Lemmings walk left.
    input bump_left,
    input bump_right,
    input ground,
    input dig,
    output reg walk_left,
    output reg walk_right,
    output reg aaah,
    output reg digging
);
    // Direction is encoded in paired walking, falling, and digging states.
    parameter LEFT = 0, RIGHT = 1, FALL_L = 2, FALL_R = 3, DIG_L = 4, DIG_R = 5, SPLAT = 6;
    reg [2:0] state, next_state;
    reg [15:0] threshold;

    always @ (*) begin
        // State transition logic
        case (state)
            LEFT    :    next_state = ground ? (dig ? DIG_L : (bump_left ? RIGHT : LEFT)) : FALL_L;
            RIGHT    :    next_state = ground ? (dig ? DIG_R : (bump_right ? LEFT : RIGHT)) : FALL_R;
            FALL_L    :    next_state = ground ? (threshold > 19 ? SPLAT : LEFT) : FALL_L;
            FALL_R    :    next_state = ground ? (threshold > 19 ? SPLAT : RIGHT) : FALL_R;
            DIG_L    :    next_state = ground ? DIG_L : FALL_L;
            DIG_R    :    next_state = ground ? DIG_R : FALL_R;
            SPLAT    :    next_state = SPLAT;
        endcase
    end

    always @ (posedge clk or posedge areset) begin
        // State Flip-Flops with asynchronous reset
        if (areset)
            state <= LEFT;
        else begin
            state <= next_state;
            threshold <= (state == FALL_L || state == FALL_R) ? (threshold + 1) : 0;
        end
    end

    always @ (*) begin
        // Output logic
        case (state)
            LEFT    :    {walk_left, walk_right, aaah, digging} = 4'b1000;
            RIGHT    :    {walk_left, walk_right, aaah, digging} = 4'b0100;
            FALL_L    :    {walk_left, walk_right, aaah, digging} = 4'b0010;
            FALL_R    :    {walk_left, walk_right, aaah, digging} = 4'b0010;
            DIG_L    :    {walk_left, walk_right, aaah, digging} = 4'b0001;
            DIG_R    :    {walk_left, walk_right, aaah, digging} = 4'b0001;
            SPLAT    :    {walk_left, walk_right, aaah, digging} = 4'b0000;
        endcase
    end
endmodule
