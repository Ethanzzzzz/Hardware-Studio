`timescale 1ns/1ps
`include "Lab3_111062332_Multi_Bank_Memory.v"

module testbench;
reg clk = 1'b1, ren = 1'b0, wen = 1'b0;
reg [10:0] waddr = 11'b00_00_0000000, raddr = 11'b00_00_0000000;
reg [7:0] din = 7'b0000000;
wire [7:0] dout;
parameter cycle = 10;

Multi_Bank_Memory test(clk, ren, wen, waddr, raddr, din, dout);

always #(cycle/2) clk <= !clk;

initial begin
    $dumpfile("bank.vcd");
    $dumpvars;
end

initial begin
    @(negedge clk) begin
        ren <= 1'b0;
        wen <= 1'b1;
        raddr <= 11'b00_00_0000000;
        waddr <= 11'b01_10_0000001;
        din <= 11;
    end
    @(negedge clk) begin
        ren <= 1'b1;
        wen <= 1'b1;
        raddr <= 11'b01_10_0000001;
        waddr <= 11'b01_10_0000001;
        din <= 11;
    end
    @(negedge clk) begin
        ren <= 1'b1;
        wen <= 1'b1;
        raddr <= 11'b01_10_0000001;
        waddr <= 11'b01_01_0000001;
        din <= 22;
    end
    @(negedge clk) begin
        ren <= 1'b1;
        wen <= 1'b1;
        raddr <= 11'b01_01_0000001;
        waddr <= 11'b00_00_0000000;
        din <= 33;
    end
    @(posedge clk) #cycle $finish;
end
endmodule