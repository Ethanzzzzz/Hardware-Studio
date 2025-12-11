`timescale 1ns/1ps
`include "Lab5_111062332_Greatest_Common_Divisor.v"

module testbench;
reg clk = 1'b0, rst_n = 1'b1, start = 1'b0;
reg [15:0] a, b;
wire done;
wire [15:0] gcd;
parameter cycle = 10;

Greatest_Common_Divisor test(clk, rst_n, start, a, b, done, gcd);

always #(cycle/2) clk = !clk;

initial begin
    $dumpfile("gcd.vcd");
    $dumpvars;
    
    @(negedge clk) begin
        rst_n = 1'b0;
        a = 16'd40;
        b = 16'd24;
    end
    @(negedge clk) begin
        rst_n = 1'b1;
        start = 1'b1;
    end
    @(negedge clk) start = 1'b0;
    #(6.5 * cycle);
    $finish;
end
endmodule