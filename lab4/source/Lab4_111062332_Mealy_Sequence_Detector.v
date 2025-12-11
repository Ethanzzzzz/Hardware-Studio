`timescale 1ns/1ps

/*
      input   output
   |  0   1 |  0  1
---------------------
S0 | S4  S1 |  0  0
S1 | S2  S6 |  0  0
S2 | S3  S1 |  0  0
S3 | S4  S1 |  0  1
S4 | S4  S5 |  0  0
S5 | S2  S3 |  0  0
S6 | S4  S7 |  0  0
S7 | S4  S7 |  1  0
*/

module Mealy_Sequence_Detector (clk, rst_n, in, dec);
input clk, rst_n;
input in;
output dec;

parameter S0 = 3'b000, S1 = 3'b001, S2 = 3'b010, S3 = 3'b011, S4 = 3'b100, S5 = 3'b101, S6 = 3'b110, S7 = 3'b111;
reg [2:0] state, next_state;
reg [1:0] cnt;
reg dec;

always @(posedge clk) begin
    if(!rst_n) cnt <= 2'b00;
    else if(cnt == 2'b11) cnt <= 2'b00;
    else cnt <= cnt + 1;
end

always @(posedge clk) begin
    if(!rst_n) state <= S0;
    else if(cnt == 2'b11) state <= S0;
    else state <= next_state;
end

always @(*) begin
    if(!rst_n) begin
        next_state = S0;
        dec = 1'b0;
    end
    else if(state == S0) begin
        next_state = (in) ? S1 : S4;
        dec = (in) ? 1'b0 : 1'b0;
    end
    else if(state == S1) begin
        next_state = (in) ? S6 : S2;
        dec = (in) ? 1'b0 : 1'b0;
    end
    else if(state == S2) begin
        next_state = (in) ? S0 : S3;
        dec = (in) ? 1'b0 : 1'b0;
    end
    else if(state == S3) begin
        next_state = S0;
        dec = (in) ? 1'b1 : 1'b0;
    end
    else if(state == S4) begin
        next_state = (in) ? S5 : S0;
        dec = (in) ? 1'b0 : 1'b0;
    end
    else if(state == S5) begin
        next_state = (in) ? S3 : S0;
        dec = (in) ? 1'b0 : 1'b0;
    end
    else if(state == S6) begin
        next_state = (in) ? S7 : S0;
        dec = (in) ? 1'b0 : 1'b0;
    end
    else if(state == S7) begin
        next_state = S0;
        dec = (in) ? 1'b0 : 1'b1;
    end
end

endmodule
