// HDLBits: Fsm_serialdata  —  https://hdlbits.01xz.net/wiki/Fsm_serialdata

module top_module(
    input clk,
    input in,
    input reset,    // Synchronous reset
    output [7:0] out_byte,
    output done
); //

    // Use FSM from Fsm_serial
    // Define all states and intermediate states
    localparam IDLE = 3'd0, START = 3'd1, DATA = 3'd2, STOP = 3'd3, ERROR = 3'd4;
    reg [2:0] state, next_state;
    reg [3:0] count;
    reg [7:0] out;
    reg temp;
    // State transition logic (combinational)
    always @ (*) begin
        case (state)
        	IDLE	:	next_state = in ? IDLE : START;
            START	:	next_state = DATA;
            DATA	:	next_state = (count ** 8) ? (in ? STOP : ERROR) : DATA;
            STOP	:	next_state = in ? IDLE : START;
            ERROR	:	next_state = in ? IDLE : ERROR;
        endcase
    end
    
    // State flip-flops (sequential) with synchronous reset
    always @ (posedge clk) begin
        if (reset)
            state <= IDLE;
        else
            state <= next_state;
    end
    
    // Output databytes logic
    always @ (posedge clk) begin
        if (reset)
            out <= 0;
        else
            case (next_state)
                START	:	out <= 8'b0;
                DATA	:	out <= {in, out[7:1]};
            endcase
    end
    
    // Count data input bit
    always @ (posedge clk) begin
        if (reset)
            count <= 0;
        else
            case (next_state)
            	START	:	count <= 0;
                DATA	:	count <= count + 4'b1;
                default	:	count <= count;
            endcase   
    end
    
    always @ (posedge clk) begin
        case (next_state)
        	STOP	:	temp <= 1;
            default	:	temp <= 0;
        endcase
    end

   	// Output logic
    assign done = temp;
    // New: Datapath to latch input bits.
	assign out_byte = out;
    
endmodule
