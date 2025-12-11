`timescale 1ns/1ps

module Mealy (clk, rst_n, in, out, state);
input clk, rst_n;
input in;
output out;
output [3-1:0] state;

reg out;
reg [2:0] state;
reg [2:0] next_state;

parameter S0 = 3'b000;
parameter S1 = 3'b001;
parameter S2 = 3'b010;
parameter S3 = 3'b011;
parameter S4 = 3'b100;
parameter S5 = 3'b101;

always @(posedge clk) begin
    if(!rst_n) state <= S0;
    else state <= next_state;
end

always @(*) begin
    case(state)
    S0: begin
        if(in == 1'b0) begin
            out = 1'b0;
            next_state = S0;
        end
        else begin
            out = 1'b1;
            next_state = S2;
        end
    end
    S1: begin
        if(in == 1'b0) begin
            out = 1'b1;
            next_state = S0;
        end
        else begin
            out = 1'b1;
            next_state = S4;
        end
    end
    S2: begin
        if(in == 1'b0) begin
            out = 1'b1;
            next_state = S5;
        end
        else begin
            out = 1'b0;
            next_state = S1;
        end
    end
    S3: begin
        if(in == 1'b0) begin
            out = 1'b1;
            next_state = S3;
        end
        else begin
            out = 1'b0;
            next_state = S2;
        end
    end
    S4: begin
        if(in == 1'b0) begin
            out = 1'b1;
            next_state = S2;
        end
        else begin
            out = 1'b1;
            next_state = S4;
        end
    end
    S5: begin
        if(in == 1'b0) begin
            out = 1'b0;
            next_state = S3;
        end
        else begin
            out = 1'b0;
            next_state = S4;
        end
    end
    endcase
end
endmodule
