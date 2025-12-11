`timescale 1ns/1ps
`include "Lab5_111062332_Booth_Multiplier_4bit.v"

module testbench;
reg clk = 1'b0, rst_n = 1'b1, start = 1'b0;
reg signed [3:0] a, b;
wire signed [7:0] p;

Booth_Multiplier_4bit inst(clk, rst_n, start, a, b, p);

always #5 clk = !clk;

initial begin
    $dumpfile("booth.vcd");
    $dumpvars;
    @(negedge clk) rst_n = 1'b0;
    @(negedge clk) rst_n = 1'b1;
    @(negedge clk)
        a = 4'd3;
        b = 4'd6;
    @(negedge clk) start = 1'b1;
    @(negedge clk) start = 1'b0;
    #(60) 
    @(negedge clk) rst_n = 1'b0;
    @(negedge clk) rst_n = 1'b1;
    @(negedge clk)
        a = -4'd3;
        b = 4'd6;
    @(negedge clk) start = 1'b1;
    @(negedge clk) start = 1'b0;
    #(60)
    @(negedge clk) rst_n = 1'b0;
    @(negedge clk) rst_n = 1'b1;
    @(negedge clk)
        a = 4'd3;
        b = -4'd6;
    @(negedge clk) start = 1'b1;
    @(negedge clk) start = 1'b0;
    #(60)
    @(negedge clk) rst_n = 1'b0;
    @(negedge clk) rst_n = 1'b1;
    @(negedge clk)
        a = -4'd3;
        b = -4'd6;
    @(negedge clk) start = 1'b1;
    @(negedge clk) start = 1'b0;
    #(60)
    $finish;
end

endmodule