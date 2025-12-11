`timescale 1ns/1ps

module Mux_4x1_4bit(a, b, c, d, sel, f);
input [4-1:0] a, b, c, d;
input [2-1:0] sel;
output [4-1:0] f;

wire [3:0] out1, out2;

mux2 m1(a, c, sel[1], out1);
mux2 m2(b, d, sel[1], out2);
mux2 m3(out1, out2, sel[0], f);

endmodule

module mux2(a, b, s, out);

input [3:0] a, b;
input s;
output [3:0] out;

wire [3:0] a_prime, b_prime;
wire not_s;

not n1(not_s, s);
and a1 [3:0] (a_prime, a, not_s);
and a2 [3:0] (b_prime, b, s);
or o1 [3:0] (out, a_prime, b_prime);

endmodule