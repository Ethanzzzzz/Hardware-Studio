`timescale 1ns/1ps

module Dmux_1x4_4bit(in, a, b, c, d, sel);

input [4-1:0] in;
input [2-1:0] sel;
output [4-1:0] a, b, c, d;

wire [3:0] w1, w2;

dmux2 d1(in, w1, w2, sel[1]);
dmux2 d2(w1, a, b, sel[0]);
dmux2 d3(w2, c, d, sel[0]);

endmodule

module dmux2(in, a, b, s);
input [3:0] in;
input s;
output [3:0] a, b;

wire not_s;

not n1(not_s, s);
and a1 [3:0] (a, in, not_s);
and s2 [3:0] (b, in, s);

endmodule