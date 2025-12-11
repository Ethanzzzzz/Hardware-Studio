`timescale 1ns/1ps
`include "Lab4_111062332_Built_In_Self_Test.v"

module testbench;
reg clk = 1'b0 , rst_n = 1'b0, scan_en = 1'b0;
wire scan_in, scan_out;
parameter cycle = 10;

Built_In_Self_Test test(clk, rst_n, scan_en, scan_in, scan_out);

always #(cycle/2) clk = !clk;

initial begin
    $dumpfile("bist.vcd");
    $dumpvars;
end

initial begin
    #(cycle) rst_n = 1'b1;
    scan_en = 1'b1;
    #(8 * cycle);
    scan_en = 1'b0;
    #(cycle);
    scan_en = 1'b1;
    #(9 * cycle) $finish;   
end
endmodule