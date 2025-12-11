`timescale 1ns/1ps

module Memory (clk, ren, wen, addr, din, dout);
input clk;
input ren, wen;
input [7-1:0] addr;
input [8-1:0] din;
output reg [8-1:0] dout;

parameter M = 128, N = 8;

reg [N-1:0] memory [M-1:0];

always @(posedge clk) begin
    if(ren) dout <= memory[addr];
    else if(wen) begin
        memory[addr] <= din;
        dout <= 8'd0;
    end
    else dout <= 8'd0;
end
endmodule
