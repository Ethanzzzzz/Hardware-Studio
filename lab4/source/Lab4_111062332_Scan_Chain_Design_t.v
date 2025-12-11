`timescale 1ns/1ps
`include "Lab4_111062332_Scan_Chain_Design.v"

module testbench;
reg clk = 1'b0, rst_n = 1'b0, scan_en = 1'b0, scan_in = 1'b0;
reg [3:0] a = 4'b0110, b = 4'b1100; // p = 01001000; (00010010)
wire scan_out;
parameter cycle = 10;

Scan_Chain_Design test(clk, rst_n, scan_in, scan_en, scan_out);

always #(cycle/2) clk = !clk;

initial begin
    $dumpfile("scanchain.vcd");
    $dumpvars;
end

initial begin
    @(negedge clk) begin
        rst_n <= 1'b1;
        scan_en <= 1'b1;
        scan_in <= b[0];
    end
    @(negedge clk) scan_in <= b[1];
    @(negedge clk) scan_in <= b[2];
    @(negedge clk) scan_in <= b[3];
    @(negedge clk) scan_in <= a[0];
    @(negedge clk) scan_in <= a[1];
    @(negedge clk) scan_in <= a[2];
    @(negedge clk) scan_in <= a[3];
    @(negedge clk) scan_en <= 1'b0;
    @(negedge clk) scan_en <= 1'b1;
    #(8 * cycle);
    $finish;
end

endmodule