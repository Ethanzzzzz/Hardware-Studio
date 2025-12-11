`timescale 1ns/1ps

module Multi_Bank_Memory (clk, ren, wen, waddr, raddr, din, dout);
input clk;
input ren, wen;
input [11-1:0] waddr;
input [11-1:0] raddr;
input [8-1:0] din;
output [8-1:0] dout;

reg [7:0] dout;
wire [7:0] d0, d1, d2, d3;
reg [3:0] ren_fanout, wen_fanout;

always @(*) begin
    ren_fanout[0] <= !raddr[10] & !raddr[9] & ren;
    ren_fanout[1] <= !raddr[10] & raddr[9] & ren;
    ren_fanout[2] <= raddr[10] & !raddr[9] & ren;
    ren_fanout[3] <= raddr[10] & raddr[9] & ren;

    wen_fanout[0] <= !waddr[10] & !waddr[9] & wen;
    wen_fanout[1] <= !waddr[10] & waddr[9] & wen;
    wen_fanout[2] <= waddr[10] & !waddr[9] & wen;
    wen_fanout[3] <= waddr[10] & waddr[9] & wen;
end

Bank s0(clk, ren_fanout[0], wen_fanout[0], waddr[8:0], raddr[8:0], din, d0);
Bank s1(clk, ren_fanout[1], wen_fanout[1], waddr[8:0], raddr[8:0], din, d1);
Bank s2(clk, ren_fanout[2], wen_fanout[2], waddr[8:0], raddr[8:0], din, d2);
Bank s3(clk, ren_fanout[3], wen_fanout[3], waddr[8:0], raddr[8:0], din, d3);

always @(d0, d1, d2, d3, posedge clk) begin
    case(raddr[10:9])
        2'b00: dout <= d0;
        2'b01: dout <= d1;
        2'b10: dout <= d2;
        2'b11: dout <= d3;
    endcase
end

endmodule

module Bank(clk, ren, wen, waddr, raddr, din, dout);
input clk, ren, wen;
input [8:0] waddr, raddr;
input [7:0] din;
output [7:0] dout;

reg [7:0] dout;
reg [6:0] addr [3:0];
reg [3:0] ren_fanout, wen_fanout;
wire [7:0] d0, d1, d2, d3;

always @(*) begin
    ren_fanout[0] <= !raddr[8] & !raddr[7] & ren;
    ren_fanout[1] <= !raddr[8] & raddr[7] & ren;
    ren_fanout[2] <= raddr[8] & !raddr[7] & ren;
    ren_fanout[3] <= raddr[8] & raddr[7] & ren;

    wen_fanout[0] <= !waddr[8] & !waddr[7] & wen;
    wen_fanout[1] <= !waddr[8] & waddr[7] & wen;
    wen_fanout[2] <= waddr[8] & !waddr[7] & wen;
    wen_fanout[3] <= waddr[8] & waddr[7] & wen;
end

always @(*) begin
    addr[0] <= (ren_fanout[0] & raddr[6:0]) | (wen_fanout[0] & waddr[6:0] & !ren_fanout[0]);
    addr[1] <= (ren_fanout[1] & raddr[6:0]) | (wen_fanout[1] & waddr[6:0] & !ren_fanout[1]);
    addr[2] <= (ren_fanout[2] & raddr[6:0]) | (wen_fanout[2] & waddr[6:0] & !ren_fanout[2]);
    addr[3] <= (ren_fanout[3] & raddr[6:0]) | (wen_fanout[3] & waddr[6:0] & !ren_fanout[3]);
end

Sub_Bank s0(clk, ren_fanout[0], wen_fanout[0], addr[0], din, d0);
Sub_Bank s1(clk, ren_fanout[1], wen_fanout[1], addr[1], din, d1);
Sub_Bank s2(clk, ren_fanout[2], wen_fanout[2], addr[2], din, d2);
Sub_Bank s3(clk, ren_fanout[3], wen_fanout[3], addr[3], din, d3);

always @(d0, d1, d2, d3) begin
    case(raddr[8:7])
        2'b00: dout <= d0;
        2'b01: dout <= d1;
        2'b10: dout <= d2;
        2'b11: dout <= d3;
    endcase
end

endmodule

module Sub_Bank(clk, ren, wen, addr, din, dout);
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