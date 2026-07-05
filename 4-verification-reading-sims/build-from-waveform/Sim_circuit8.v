// HDLBits: Sim/circuit8  —  https://hdlbits.01xz.net/wiki/Sim/circuit8

module top_module (
    input clock,
    input a,
    output p,
    output reg q
);
    reg state;
    always @ (negedge clock) begin
        state <= a;
    end
    always @ (negedge clock) begin
        q <= a;
    end
    assign p = clock ? a : state;
endmodule
