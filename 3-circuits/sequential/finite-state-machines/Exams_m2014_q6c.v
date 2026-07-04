// HDLBits: Exams/m2014_q6c  —  https://hdlbits.01xz.net/wiki/Exams/m2014_q6c

module top_module (
    input [6:1] y,
    input w,
    output Y2,
    output Y4);
	
    wire [5:0] next_state;
    
    assign next_state[5] = y[4] & ~w;
    assign next_state[4] = y[3] & ~w | y[5] & ~w;
    assign next_state[3] = y[2] & w | y[3] & w | y[5] & w | y[6] & w;
    assign next_state[2] = y[2] & ~w | y[6] & ~w;
    assign next_state[1] = y[1] & ~w;
    assign next_state[0] = y[1] & w | y[4] & w;
    
    assign Y2 = next_state[1];
    assign Y4 = next_state[3];
endmodule
