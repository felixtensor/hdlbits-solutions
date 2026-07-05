// HDLBits: Dualedge  —  https://hdlbits.01xz.net/wiki/Dualedge
// Dual-edge triggered flip-flop: captures d on both rising and falling edges of clk.
//
// FPGA flip-flops can't natively trigger on both edges, so we use two flip-flops:
//   q_0 updates on posedge based on current q_1 value
//   q_1 updates on negedge based on current q_0 value
//   q = q_0 XOR q_1 — XOR recovers the captured value
//
// The XOR trick: when d is stable and q=old, writing q_0 = d ^ q_1 on posedge
// and q_1 = d ^ q_0 on negedge keeps the q output stable until the next transition.

module top_module (
    input clk,
    input d,
    output q
);
    reg q_0;
    reg q_1;
    always @ (posedge clk) begin
        q_0 = d ^ q_1;              // posedge: latch d using negedge latch state
    end
    always @ (negedge clk) begin
        q_1 = d ^ q_0;              // negedge: latch d using posedge latch state
    end
    assign q = q_0 ^ q_1;           // XOR recovers the captured d value
endmodule
