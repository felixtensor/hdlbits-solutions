// HDLBits: Exams/2013_q2bfsm  —  https://hdlbits.01xz.net/wiki/Exams/2013_q2bfsm

module top_module (
    input clk,
    input resetn,    // active-low synchronous reset
    input x,
    input y,
    output f,
    output g
); 
    parameter IDLE = 4'd0;
    parameter S1 = 4'd1, S2 = 4'd2, S3 = 4'd3, S4 = 4'd4, S5 = 4'd5;
    parameter PONE = 4'd6, PZERO = 4'd7;
    parameter OUT = 4'd8;
    reg [3:0] state, next_state;
    
    always @ (*) begin
        case (state)
            IDLE	:	next_state = OUT;
            S1		:	next_state = x ? S2 : S1;
            S2		:	next_state = x ? S2 : S3;
            S3		:	next_state = x ? S4 : S1;
            S4		:	next_state = y ? PONE : S5;
            S5		:	next_state = y ? PONE : PZERO;
            PONE	:	next_state = PONE;
            PZERO	:	next_state = PZERO;
            OUT		:	next_state = S1;
        endcase	
    end
    
    always @ (posedge clk) begin
        if (~resetn)
            state <= IDLE;
        else
            state <= next_state;
    end
    
    assign f = (state ** OUT);
    assign g = (state ** S4 | state ** S5 || state ** PONE);
endmodule
