// HDLBits: Fsm_serial  —  https://hdlbits.01xz.net/wiki/Fsm_serial
// Serial receiver FSM: wait for a low start bit, receive 8 data bits, then
// accept a high stop bit. ERROR waits until the line returns idle high.

module top_module(
    input clk,
    input in,
    input reset,    // Synchronous reset
    output done
);
    // States for idle, start, data, stop, and error recovery.
    localparam IDLE = 3'd0, START = 3'd1, DATA = 3'd2, STOP = 3'd3, ERROR = 3'd4;
    reg [2:0] state, next_state;
    reg [3:0] count;
    reg temp;
    // State transition logic (combinational)
    always @ (*) begin
        case (state)
            IDLE    :    next_state = in ? IDLE : START;
            START    :    next_state = DATA;
            DATA    :    next_state = (count == 8) ? (in ? STOP : ERROR) : DATA;
            STOP    :    next_state = in ? IDLE : START;
            ERROR    :    next_state = in ? IDLE : ERROR;
        endcase
    end

    // State flip-flops (sequential) with synchronous reset
    always @ (posedge clk) begin
        if (reset)
            state <= IDLE;
        else
            state <= next_state;
    end

    // Count received data bits.
    always @ (posedge clk) begin
        if (reset)
            count <= 0;
        else
            case (next_state)
                START    :    count <= 0;
                DATA    :    count <= count + 4'b1;
                default    :    count <= count;
            endcase
    end

    always @ (posedge clk) begin
        case (next_state)
            STOP    :    temp <= 1;
            default    :    temp <= 0;
        endcase
    end

    // Output logic
    assign done = temp;
endmodule
