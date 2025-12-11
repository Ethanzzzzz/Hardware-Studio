`timescale 1ns/1ps
`include "Lab3_111062332_Ping_Pong_Counter.v"

module testbench;
reg clk = 1'b1, rst_n = 1'b1, enable = 1'b0;
wire direction;
wire [3:0] out;
parameter cycle = 10;

always #(cycle/2) clk = !clk;

Ping_Pong_Counter test(clk, rst_n, enable, direction, out);

initial begin
    $dumpfile("counter.vcd");
    $dumpvars;
end

initial begin
    @(negedge clk) rst_n = 1'b0;
    @(negedge clk) begin
        rst_n = 1'b1;
    end
    @(negedge clk) begin
        enable = 1'b1;
    end
    repeat (2 ** 6 - 1) #(cycle/2);
    $finish;
end

endmodule