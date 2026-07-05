// HDLBits: Fsm_ps2  —  https://hdlbits.01xz.net/wiki/Fsm_ps2
// PS/2 packet detector: wait for a first byte with in[3]=1, then consume the
// next two bytes and assert done for one cycle.

module top_module(
    input clk,
    input [7:0] in,
    input reset,    // Synchronous reset
    output done
);
    parameter BYTE1 = 2'd0, BYTE2 = 2'd1, BYTE3 = 2'd2, DONE =2'd3;
    reg [1:0] state;
    reg [1:0] next_state;

    // State transition logic (combinational)
    always @ (*) begin
        case (state)
            BYTE1    :    next_state = in[3] ? BYTE2 : BYTE1;
            BYTE2    :    next_state = BYTE3;
            BYTE3    :    next_state = DONE;
            DONE    :    next_state = in[3] ? BYTE2 : BYTE1;
        endcase
    end

    // State flip-flops (sequential)
    always @ (posedge clk) begin
        if (reset)
            state <= BYTE1;
        else
            state <= next_state;
    end

    // Output logic
    assign done = (state ** DONE);
endmodule
