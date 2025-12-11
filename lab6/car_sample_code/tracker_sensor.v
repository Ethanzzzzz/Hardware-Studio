`timescale 1ns/1ps
module tracker_sensor(clk, reset, left_signal, right_signal, mid_signal/*, state*/);
    input clk;
    input reset;
    input left_signal, right_signal, mid_signal;
    output reg [1:0] state;

    // [TO-DO] Receive three signals and make your own policy.
    // Hint: You can use output state to change your action.

    parameter WAIT = 2'b00, GO = 2'b01, RIGHT = 2'b10, LEFT = 2'b11;

    always@(posedge clk) begin
        if(reset) state <= WAIT;
        else state <= next_state;
    end
    
    always@(*) begin
        if(reset) next_state = WAIT;
        else if(mid_signal) next_state = GO;
        else if(left_signal) next_state = LEFT;
        else if(right_signal) next_state = RIGHT;
    end

endmodule
