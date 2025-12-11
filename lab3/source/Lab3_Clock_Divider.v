`timescale 1ns/1ps

module Clock_Divider (clk, rst_n, sel, clk1_2, clk1_4, clk1_8, clk1_3, dclk);
input clk, rst_n;
input [2-1:0] sel;
output clk1_2;
output clk1_4;
output clk1_8;
output clk1_3;
output dclk;

clk2 c2(clk, rst_n, clk1_2);
clk3 c3(clk, rst_n, clk1_3);
clk4 c4(clk, rst_n, clk1_4);
clk8 c8(clk, rst_n, clk1_8);
MUX4_1 m1(clk1_3, clk1_2, clk1_4, clk1_8, sel, dclk);
endmodule

module MUX4_1(a, b, c, d, sel, out);
input a, b, c, d;
input [1:0] sel;
output reg out;

always @(*) begin
    case(sel)
        2'b00: out <= a;
        2'b01: out <= b;
        2'b10: out <= c;
        2'b11: out <= d;
    endcase
end

endmodule

module clk2(clk, rst_n, clk_div);
input clk, rst_n;
output reg clk_div;

integer cnt;

always @(posedge clk) begin
    if(!rst_n)
        cnt <= 0;
    else if(cnt == 1)
        cnt <= 0;
    else
        cnt <= cnt + 1;
end

always @(*) begin
    if(!clk && !rst_n)
        clk_div = 0;
    else if(cnt == 0)
        clk_div = 1;
    else
        clk_div = 0;
end

endmodule

module clk3(clk, rst_n, clk_div);
input clk, rst_n;
output reg clk_div;

integer cnt;

always @(posedge clk) begin
    if(!rst_n)
        cnt <= 0;
    else if(cnt == 4)
        cnt <= 0;
    else
        cnt <= cnt + 2;
end

always @(*) begin
    if(!clk && !rst_n)
        clk_div = 0;
    else if(cnt == 0)
        clk_div = 1;
    else
        clk_div = 0;
end

endmodule

module clk4(clk, rst_n, clk_div);
input clk, rst_n;
output reg clk_div;

integer cnt;

always @(posedge clk) begin
    if(!rst_n)
        cnt <= 0;
    else if(cnt == 3)
        cnt <= 0;
    else
        cnt <= cnt + 1;
end

always @(*) begin
    if(!clk && !rst_n)
        clk_div <= 0;
    else if(cnt < 1)
        clk_div = 1;
    else
        clk_div = 0;
end
endmodule

module clk8(clk, rst_n, clk_div);
input clk, rst_n;
output reg clk_div;

integer cnt;

always @(posedge clk) begin
    if(!rst_n)
        cnt <= 0;
    else if(cnt == 7)
        cnt <= 0;
    else
        cnt <= cnt + 1;
end

always @(*) begin
    if(!clk && !rst_n)
        clk_div = 0;
    else if(cnt == 0)
        clk_div = 1;
    else
        clk_div = 0;
end
endmodule