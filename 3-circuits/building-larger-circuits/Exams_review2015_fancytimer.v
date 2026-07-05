// HDLBits: Exams/review2015_fancytimer  —  https://hdlbits.01xz.net/wiki/Exams/review2015_fancytimer
// Sequence detector + timer with programmable delay.
//
// FSM flow:
//   1. Detect pattern "1101" in the input bit stream (S → S1 → S11 → S110 → B0)
//   2. Shift in 4 bits (B0→B1→B2→B3) that form a 4-bit delay value
//   3. Count down from delay to 0 (Count state), asserting 'counting'
//   4. Assert 'done', wait for ack, then return to S
//
// The delay value is shifted in serially during states B0-B3 using shift_ena.
// counting_limit counts 1000 clock cycles for each delay decrement.

module top_module (
    input clk,
    input reset,      // Synchronous reset
    input data,
    output [3:0] count,
    output reg counting,
    output reg done,
    input ack
);
    // FSM states
    localparam S = 0, S1 = 1, S11 = 2, S110 = 3;     // sequence detection: "1101"
    localparam B0 = 4, B1 = 5, B2 = 6, B3 = 7;       // shift in 4-bit delay value
    localparam Count = 8;                              // countdown phase
    localparam Wait = 9;                               // wait for ack

    reg [3:0] state, next_state, delay;
    reg [9:0] counting_limit;
    wire counting_done;
    reg shift_ena;

    assign count = delay;                               // output current countdown value
    assign counting_done = (count == 4'd0 && counting_limit == 10'd999);

    // State register
    always @ (posedge clk) begin
        if (reset)
            state <= S;
        else
            state <= next_state;
    end

    // Next-state logic
    always @ (*) begin
        case (state)
            S        :    next_state = data ? S1 : S;
            S1        :    next_state = data ? S11 : S;
            S11        :    next_state = data ? S11 : S110;
            S110    :    next_state = data ? B0 : S;
            B0        :    next_state = B1;
            B1        :    next_state = B2;
            B2        :    next_state = B3;
            B3        :    next_state = Count;
            Count    :    next_state = counting_done ? Wait : Count;
            Wait    :    next_state = ack ? S : Wait;
            default    :    next_state = S;
        endcase
    end

    // shift_ena: asserted during the 4 shift-in states (B0-B3)
    always @ (posedge clk) begin
        if (reset)
            shift_ena <= 1'b0;
        else if (next_state == B0 || next_state == B1 || next_state == B2 || next_state == B3)
            shift_ena <= 1'b1;
        else
            shift_ena <= 1'b0;
    end

    // counting output: high during Count state
    always @ (posedge clk) begin
        if (reset)
            counting <= 1'b0;
        else if (next_state == Count)
            counting <= 1'b1;
        else
            counting <= 1'b0;
    end

    // done output: high during Wait state
    always @ (posedge clk) begin
        if (reset)
            done <= 1'b0;
        else if (next_state == Wait)
            done <= 1'b1;
        else
            done <= 1'b0;
    end

    // delay shift register: captures 4 data bits during B0-B3, counts down in Count state
    always @ (posedge clk) begin
        if (reset)
            delay <= 4'b0;
        else if (shift_ena)
            delay <= {delay[2:0], data};                // shift in next delay bit
        else if (counting_limit == 10'd999)
            delay <= delay - 1'b1;                       // decrement delay after 1000 cycles
        else
            delay <= delay;
    end

    // counting_limit: wraps from 0 to 999 to create a 1000-cycle timer tick
    always @(posedge clk) begin
        if(reset) begin
            counting_limit <= 10'd0;
        end
        else if(counting) begin
            if(counting_limit == 10'd999) begin
                counting_limit <= 10'd0;                 // wrap to 0 after 1000 cycles
            end
            else begin
                counting_limit <= counting_limit + 1'b1;
            end
        end
        else begin
            counting_limit <= counting_limit;
        end
    end

endmodule
