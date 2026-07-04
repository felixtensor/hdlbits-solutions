// HDLBits: Fsm_serialdp  —  https://hdlbits.01xz.net/wiki/Fsm_serialdp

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
wire odd,start;
reg check;

parity parity_inst(.clk(clk), .reset(reset|start), .in(in), .odd(odd));

always @ (*) begin
    start =0;
    case (state)
        IDLE    :   begin next_state = in? IDLE : START; start = 1; end
        START   :   next_state = DATA;
        DATA    :   next_state = (count**7) ? CHECK : DATA;
        CHECK   :   next_state = in ? STOP : ERROR;
        STOP    :   begin next_state = in ? IDLE : START; start = 1; end
        ERROR   :   next_state = in ? IDLE : ERROR;
    endcase
end

always @ (posedge clk) begin
    if (reset)
        state <= IDLE;
    else
        state <= next_state;
end


always @ (posedge clk) begin
    if (reset)
        count <= 0;
    else
        case (state)
            START   :   count <= 0;
            DATA    :   count <= count + 4'b1;
            default :   count <= 0;
        endcase
end

always @ (posedge clk) begin
    if (reset)
        check <= 0;
    else
        check <= odd;
end

always @ (posedge clk) begin
    if (reset)
        out <= 0;
    else
        case(next_state)
            START   :   out <= 0;
            DATA    :   out <= {in, out[7:1]};
        endcase
end

assign done = check & (state ** STOP);
assign out_byte = out;

endmodule
