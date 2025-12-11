`timescale 1ns/1ps
`include "Lab4_111062332_Mealy_Sequence_Detector.v"

module testbench;
reg clk = 1'b1, rst_n = 1'b0, in = 1'b0;
wire dec;

Mealy_Sequence_Detector test(clk, rst_n, in, dec);

always #5 clk = !clk;

initial begin
    $dumpfile("detector.vcd");
    $dumpvars;
    #5;
    rst_n = 1'b1;
    in = 1'b0;
    #10 in = 1'b1;
    #10 in = 1'b1;
    #10 in = 1'b1;
    #10 in = 1'b0;
    #10 in = 1'b1;
    #10 in = 1'b1;
    #10 in = 1'b0;
    #10 in = 1'b1;
    #10 in = 1'b0;
    #10 in = 1'b0;
    #10 in = 1'b1;
    #10 in = 1'b0;
    #10 in = 1'b1;
    #10 in = 1'b0;
    #10 in = 1'b0;
    #40 $finish;
end

endmodule