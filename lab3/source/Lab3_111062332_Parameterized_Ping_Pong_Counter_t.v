`timescale 1ns/1ps
`include "Lab3_111062332_Parameterized_Ping_Pong_Counter.v"

module testbench;
reg clk = 1'b0, rst_n = 1'b0, enable = 1'b1, flip = 1'b0;
reg [3:0] min = 4'd0, max = 4'd6;
wire direction;
wire [3:0] out;
parameter cycle = 10;

Parameterized_Ping_Pong_Counter test(clk, rst_n, enable, flip, max, min, direction, out);

always #(cycle/2) clk <= !clk;

initial begin
    $dumpfile("paracounter.vcd");
    $dumpvars;
end

initial begin
    @(negedge clk) rst_n <= 1'b1;
    #(cycle * 3);
    @(negedge clk) max = 4'd3;
    repeat(5)#(cycle);
    @(negedge clk) max = 4'd8;
    #(cycle);
    @(negedge clk) flip = 1'b1;
    @(negedge clk) flip = 1'b0;
    repeat(10) #(cycle);
    $finish;
end

endmodule