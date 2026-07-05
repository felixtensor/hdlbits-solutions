// HDLBits: Fsm_ps2data  —  https://hdlbits.01xz.net/wiki/Fsm_ps2data
// PS/2 packet detector with a 3-byte datapath. done marks a complete packet,
// and out_bytes holds the most recent three received bytes.

module top_module(
    input clk,
    input [7:0] in,
    input reset,    // Synchronous reset
    output reg [23:0] out_bytes,
    output done
);
    // States for detecting and collecting a 3-byte PS/2 packet.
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

    // Datapath: store incoming bytes in arrival order.
    always @ (posedge clk) begin
        case (state)
            BYTE1    :    out_bytes[23:16] <= in;
            BYTE2    :    out_bytes[15:8] <= in;
            BYTE3    :    out_bytes[7:0] <= in;
            DONE    :    out_bytes[23:16] <= in;
        endcase
    end
    assign done = (state == DONE);
endmodule
