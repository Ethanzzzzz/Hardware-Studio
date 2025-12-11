`timescale 1ns/1ps

module Built_In_Self_Test(clk, rst_n, scan_en, scan_in, scan_out);
input clk;
input rst_n;
input scan_en;
output scan_in;
output scan_out;

Many_To_One_LFSR m1(clk, rst_n, scan_in);
Scan_Chain_Design s1(clk, rst_n, scan_in, scan_en, scan_out);

endmodule

module SDFF(clk, rst_n, scan_en, scan_in, data, out);
input clk, rst_n, scan_en, scan_in, data;
output reg out;

always @(posedge clk) begin
    if(!rst_n) out <= 1'b0;
    else if(scan_en) out <= scan_in;
    else out <= data;
end
endmodule

module Scan_Chain_Design(clk, rst_n, scan_in, scan_en, scan_out);
input clk;
input rst_n;
input scan_in;
input scan_en;
output scan_out;

wire [3:0] a, b;
wire [7:0] p;
assign p = a * b;
assign scan_out = b[0];

SDFF s7(clk, rst_n, scan_en, scan_in, p[7], a[3]);
SDFF s6(clk, rst_n, scan_en, a[3], p[6], a[2]);
SDFF s5(clk, rst_n, scan_en, a[2], p[5], a[1]);
SDFF s4(clk, rst_n, scan_en, a[1], p[4], a[0]);
SDFF s3(clk, rst_n, scan_en, a[0], p[3], b[3]);
SDFF s2(clk, rst_n, scan_en, b[3], p[2], b[2]);
SDFF s1(clk, rst_n, scan_en, b[2], p[1], b[1]);
SDFF s0(clk, rst_n, scan_en, b[1], p[0], b[0]);
endmodule

module Many_To_One_LFSR(clk, rst_n, out);
input clk;
input rst_n;
output out;

reg [7:0] DFF;
wire temp1, temp2, temp3;

assign temp1 = temp2 ^ temp3;
assign temp2 = DFF[1] ^ DFF[2];
assign temp3 = DFF[3] ^ DFF[7];
assign out = DFF[7];

always @(posedge clk) begin
    if(!rst_n) begin
        DFF[7:0] <= 8'b10111101;
    end
    else begin
        DFF[7:1] <= DFF[6:0];
        DFF[0] <= temp1;
    end
end

endmodule
