`timescale 1ns/1ps

module Greatest_Common_Divisor (clk, rst_n, start, a, b, done, gcd);
input clk, rst_n;
input start;
input [15:0] a;
input [15:0] b;
output reg done;
output reg [15:0] gcd;

parameter WAIT = 2'b00;
parameter CAL = 2'b01;
parameter FINISH = 2'b10;

reg [1:0] state, next_state;
reg [15:0] cal_a, cal_b, temp;
reg [1:0] finish_cnt;

always @(posedge clk) begin
    if(!rst_n) state <= WAIT;
    else state <= next_state;
end

always @(posedge clk) begin
    if(state == WAIT && next_state == CAL) begin
        cal_a <= a;
        cal_b <= b;
    end
    else if(state == CAL) begin
        if(cal_a > cal_b) begin
            cal_a = temp;
            cal_b <= cal_b;
        end
        else begin
            cal_a <= cal_a;
            cal_b <= temp;
        end
    end
    else begin
        cal_a <= cal_a;
        cal_b <= cal_b;
    end
end

always @(posedge clk) begin
    if(!rst_n) begin
        finish_cnt <= 2'b00;
        done <= 1'b0;
    end
    else begin
        if(next_state == FINISH) begin
            if(finish_cnt < 2'b10) begin
                finish_cnt <= finish_cnt + 2'b1;
                done <= 1'b1;
            end
            else begin
                finish_cnt <= 2'b00;
                done <= 1'b0;
            end
        end
        else begin
            finish_cnt <= 2'b00;
            done <= 1'b0;
        end
    end
end

always @(*) begin
    if(!rst_n) begin
        next_state = WAIT;
        gcd = 16'd0;
    end
    else if(state == WAIT) begin
        if(start == 1'b1) next_state = CAL;
        else next_state = WAIT;
        gcd = 16'd0;
    end
    else if(state == CAL) begin
        if(cal_a > cal_b) temp = cal_a - cal_b;
        else temp = cal_b - cal_a;
        if(temp == 0 || cal_a == 0) next_state = FINISH;
        else next_state = CAL;
        gcd = 16'd0;
    end
    else if(state == FINISH) begin
        if(done) begin
            next_state = FINISH;
            if(cal_a == 0) gcd = cal_b;
            else gcd = cal_a;
        end
        else begin
            next_state = WAIT;
            gcd = 16'd0;
        end
    end
    else begin
        next_state = next_state;
        gcd = gcd;
    end
end

endmodule
