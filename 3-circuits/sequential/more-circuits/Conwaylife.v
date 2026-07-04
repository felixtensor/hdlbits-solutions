// HDLBits: Conwaylife  —  https://hdlbits.01xz.net/wiki/Conwaylife

module top_module(
    input clk,
    input load,
    input [255:0] data,
    output [255:0] q ); 
    
    reg [2:0] nb [255:0];
    reg [15:0] mix [15:0];
	integer i, j;
    always @ (*) begin
        for (i = 0; i < 16; i=i+1) begin
            for (j = 0; j < 16; j=j+1) begin
                 nb[i*16+j] = mix[ ((i-1)%16+16)%16 ][ ((j+1)%16+16)%16 ]+
                              mix[ ((i-1)%16+16)%16 ][ j ]+
                              mix[ ((i-1)%16+16)%16 ][ ((j-1)%16+16)%16 ]+
                              mix[ i ][ ((j-1)%16+16)%16 ]+
                              mix[ ((i+1)%16+16)%16 ][ ((j-1)%16+16)%16 ]+
                              mix[ ((i+1)%16+16)%16 ][ j ]+
                              mix[ ((i+1)%16+16)%16 ][ ((j+1)%16+16)%16 ]+
                              mix[ i ][ ((j+1)%16+16)%16 ];
            end
        end
    end
    
    always @ (posedge clk) begin
        if (load) begin
            for (i = 0; i < 16; i=i+1) begin
                for (j = 0; j < 16; j=j+1) begin
                    mix[i][j] <= data[16*i + j];
                end
            end
        end
        else begin
            for (i = 0; i < 16; i=i+1) begin
                for (j = 0; j < 16; j=j+1) begin
                    if (nb[i*16 + j] < 2)
                        mix[i][j] <= 1'b0;
                    else if (nb[i*16 + j] ** 3)
                        mix[i][j] <= 1'b1;
                    else if (nb[i*16 + j] > 3)
                        mix[i][j] <= 1'b0;
                    else
                        mix[i][j] <= mix[i][j];
                end
            end
        end
    end
    
    always @ (*) begin
        for (i = 0; i < 16; i=i+1) begin
            for (j = 0; j < 16; j=j+1) begin
                q[16*i + j] = mix[i][j];
            end
        end
    end
endmodule
