// HDLBits: Fsm_serialdp  —  https://hdlbits.01xz.net/wiki/Fsm_serialdp
// UART-style serial receiver with parity checking.
//
// Protocol: idle high, start bit (0), 8 data bits (LSB first), parity bit (odd),
//           stop bit (1). Done is asserted after a valid stop bit and correct parity.
//
// States: IDLE → START → DATA (8 cycles) → CHECK → STOP/ERROR

module top_module(
input clk,
input in,
input reset, // Synchronous reset
output [7:0] out_byte,
output done
);
    localparam IDLE=0, START=1, DATA=2, STOP=3, ERROR=4, CHECK=6;
reg[2:0] state,next_state;
reg[3:0] count;
reg[7:0] out;
wire odd;
reg start;
reg check;

parity parity_inst(.clk(clk), .reset(reset|start), .in(in), .odd(odd));

// FSM state transition logic
always @ (*) begin
    start =0;
    case (state)
        IDLE    :   begin next_state = in? IDLE : START; start = 1; end  // wait for start bit (0)
        START   :   next_state = DATA;                                    // begin receiving data
        DATA    :   next_state = (count==7) ? CHECK : DATA;               // receive 8 bits, then check parity
        CHECK   :   next_state = in ? STOP : ERROR;                       // check stop bit; parity is tracked separately
        STOP    :   begin next_state = in ? IDLE : START; start = 1; end  // stop bit received → done, or next frame
        ERROR   :   next_state = in ? IDLE : ERROR;                       // wait for idle before retry
    endcase
end

// State register with synchronous reset
always @ (posedge clk) begin
    if (reset)
        state <= IDLE;
    else
        state <= next_state;
end

// Bit counter: tracks how many data bits received
always @ (posedge clk) begin
    if (reset)
        count <= 0;
    else
        case (state)
            START   :   count <= 0;              // reset counter at start of frame
            DATA    :   count <= count + 4'b1;    // increment each data bit
            default :   count <= 0;
        endcase
end

// Parity check: keep the odd-parity result for the STOP state
always @ (posedge clk) begin
    if (reset)
        check <= 0;
    else
        check <= odd;
end

// Shift register: assemble the received byte, LSB first
always @ (posedge clk) begin
    if (reset)
        out <= 0;
    else
        case(next_state)
            START   :   out <= 0;                      // clear register
            DATA    :   out <= {in, out[7:1]};         // shift in LSB first
        endcase
end

assign done = check & (state == STOP);    // done = correct parity AND accepted stop bit
assign out_byte = out;

endmodule
