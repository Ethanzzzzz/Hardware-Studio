`timescale 1ns/1ps
`include "Lab4_111062332_Content_Addressable_Memory.v"

module testbench;
reg clk = 1'b0, wen = 1'b0, ren = 1'b0;
reg [3:0] addr = 4'b0000;
reg [7:0] din = 8'd0;
wire [3:0] dout;
wire hit;
parameter cycle = 10;

Content_Addressable_Memory test(clk, wen, ren, din, addr, dout, hit);

always #(cycle/2) clk = !clk;

initial begin
    $dumpfile("cam.vcd");
    $dumpvars;
end

initial begin
    @(negedge clk) begin
        ren <= 1'b0;
        wen <= 1'b1;
        addr <= 4'd0;
        din <= 8'd4;
    end
    @(negedge clk) begin
        ren <= 1'b0;
        wen <= 1'b1;
        addr <= 4'd7;
        din <= 8'd8;
    end
    @(negedge clk) begin
        ren <= 1'b0;
        wen <= 1'b1;
        addr <= 4'd15;
        din <= 8'd35;
    end
    @(negedge clk) begin
        ren <= 1'b0;
        wen <= 1'b1;
        addr <= 4'd9;
        din <= 8'd8;
    end
    @(negedge clk) begin
        ren <= 1'b0;
        wen <= 1'b0;
        addr <= 4'd0;
        din <= 8'd0;
    end
    #(3 * cycle);
    @(negedge clk) begin
        ren <= 1'b1;
        wen <= 1'b0;
        addr <= 4'd0;
        din <= 8'd4;
    end
    @(negedge clk) begin
        ren <= 1'b1;
        wen <= 1'b0;
        addr <= 4'd0;
        din <= 8'd8;
    end
    @(negedge clk) begin
        ren <= 1'b1;
        wen <= 1'b0;
        addr <= 4'd0;
        din <= 8'd35;
    end
    @(negedge clk) begin
        ren <= 1'b1;
        wen <= 1'b0;
        addr <= 4'd0;
        din <= 8'd87;
    end
    @(negedge clk) begin
        ren <= 1'b1;
        wen <= 1'b0;
        addr <= 4'd0;
        din <= 8'd45;
    end
    @(negedge clk) begin
        ren <= 1'b0;
        wen <= 1'b0;
        addr <= 4'd0;
        din <= 8'd0;
    end
    #(4 * cycle);
    $finish;
end

endmodule