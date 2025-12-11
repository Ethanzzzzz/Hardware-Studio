`timescale 1ns/1ps 

module Booth_Multiplier_4bit(clk, rst_n, start, a, b, p);
input clk;
input rst_n; 
input start;
input signed [3:0] a, b;
output reg signed [7:0] p;

parameter WAIT = 2'b00;
parameter CAL = 2'b01;
parameter FINISH = 2'b10;

reg [1:0] state, next_state;
reg [8:0] A, S;
reg [8:0] temp;
reg [1:0] finish_cnt;
reg [2:0] cal_cnt;

always @(posedge clk) begin
    if(!rst_n) state <= WAIT;
    else state <= next_state;
end

always @(posedge clk) begin
    if(!rst_n) finish_cnt <= 2'b00;
    else begin
        if(next_state == FINISH) begin
            if(finish_cnt < 2'b10) finish_cnt <= finish_cnt + 2'b1;
            else finish_cnt <= 2'b00;
        end
        else finish_cnt <= 2'b00;
    end
end

always @(posedge clk) begin
    if(state == WAIT && next_state == CAL) begin
        A = {a, 5'b00000};
        S = {-a, 5'b00000};
        temp = {4'b0000, b, 1'b0};
        cal_cnt = 3'b000;
    end
    else if(state == CAL) begin
        case(temp[1:0])
            2'b00: temp = temp;
            2'b01: temp = temp + A;
            2'b10: temp = temp + S;
            2'b11: temp = temp;
        default: temp = temp;
        endcase
        temp = {temp[8], temp[8:1]};
        cal_cnt = cal_cnt + 3'b001;
    end
end

always @(*) begin
    if(!rst_n) begin
        next_state = WAIT;
        p = 8'd0;
    end
    else if(state == WAIT) begin
        if(start == 1'b1) begin
            next_state = CAL;
        end
        else next_state = WAIT;
        p = 8'd0;
    end
    else if(state == CAL) begin
        if(cal_cnt == 3'b011) next_state = FINISH;
        else next_state = CAL;
        p = 8'd0;
    end
    else if(state == FINISH) begin
        if(finish_cnt != 2'b00) begin
            next_state = FINISH;
            p = temp[8:1];
        end
        else begin
            next_state = WAIT;
            p = 8'd0;
        end
    end
    else begin
        next_state = next_state;
        p = p;
    end
end
endmodule
