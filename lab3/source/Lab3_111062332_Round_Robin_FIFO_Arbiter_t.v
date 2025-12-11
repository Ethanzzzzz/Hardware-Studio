`timescale 1ns/1ps
`include "Lab3_111062332_Round_Robin_FIFO_Arbiter.v"

module testbench;
reg clk = 1'b0, rst_n = 1'b0;
reg [3:0] wen = 4'bx;
reg [7:0] a = 8'b00000000, b = 8'b00000000, c = 8'b00000000, d = 8'b00000000;
wire valid;
wire [7:0] dout;
parameter cycle = 10;

Round_Robin_FIFO_Arbiter test(clk, rst_n, wen, a, b, c, d, dout, valid);

always #(cycle/2) clk <= !clk;

initial begin
    $dumpfile("arbiter.vcd");
    $dumpvars;
end

initial begin
    @(negedge clk) begin
        rst_n <= 1'b1;
        wen <= 4'b1111;
        a <= 8'd87;
        b <= 8'd56;
        c <= 8'd9;
        d <= 8'd13;
    end
    @(negedge clk) begin
        wen <= 4'b1000;
        a <= 8'd0;
        b <= 8'd0;
        c <= 8'd0;
        d <= 8'd85;
    end
    @(negedge clk) begin
        wen <= 4'b0100;
        a <= 8'd0;
        b <= 8'd0;
        c <= 8'd139;
        d <= 8'd0;
    end
    @(negedge clk) begin
        wen <= 4'b0000;
        a <= 8'd0;
        b <= 8'd0;
        c <= 8'd0;
        d <= 8'd0;
    end
    @(negedge clk) begin
        wen <= 4'b0000;
        a <= 8'd0;
        b <= 8'd0;
        c <= 8'd0;
        d <= 8'd0;
    end
    @(negedge clk) begin
        wen <= 4'b0000;
        a <= 8'd0;
        b <= 8'd0;
        c <= 8'd0;
        d <= 8'd0;
    end
    @(negedge clk) begin
        wen <= 4'b0001;
        a <= 8'd51;
        b <= 8'd0;
        c <= 8'd0;
        d <= 8'd0;
    end
    @(negedge clk) begin
        wen <= 4'b0000;
        a <= 8'd0;
        b <= 8'd0;
        c <= 8'd0;
        d <= 8'd0;
    end
    @(negedge clk) begin
        wen <= 4'b0000;
        a <= 8'd0;
        b <= 8'd0;
        c <= 8'd0;
        d <= 8'd0;
    end
    #(cycle) $finish;
end

endmodule