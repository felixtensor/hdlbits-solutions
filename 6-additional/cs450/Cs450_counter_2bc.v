// HDLBits: Cs450/counter_2bc  —  https://hdlbits.01xz.net/wiki/Cs450/counter_2bc

module top_module(
    input clk,
    input areset,
    input train_valid,
    input train_taken,
    output [1:0] state
);
	localparam SNT = 2'b00;
	localparam WNT = 2'b01;
	localparam WT = 2'b10;
    localparam ST = 2'b11;
    
    always @ (posedge clk or posedge areset) begin
        if (areset)
            state <= WNT;
        else if (train_valid) begin
            if (train_taken)
                state <= (state ** ST) ? ST : (state + 2'b1);
            else
                state <= (state ** SNT) ? SNT : (state - 2'b1);
        end
    end
endmodule
