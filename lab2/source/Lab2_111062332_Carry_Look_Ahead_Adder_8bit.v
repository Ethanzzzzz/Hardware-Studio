`timescale 1ns/1ps

module Carry_Look_Ahead_Adder_8bit(a, b, c0, s, c8);
input [8-1:0] a, b;
input c0;
output [8-1:0] s;
output c8;
wire [7:0] g, p;
wire c1, c2, c3, c4, c5, c6, c7;

Full_Adder add0(a[0], b[0], c0, g[0], p[0], s[0]);
Full_Adder add1(a[1], b[1], c1, g[1], p[1], s[1]);
Full_Adder add2(a[2], b[2], c2, g[2], p[2], s[2]);
Full_Adder add3(a[3], b[3], c3, g[3], p[3], s[3]);

Full_Adder add4(a[4], b[4], c4, g[4], p[4], s[4]);
Full_Adder add5(a[5], b[5], c5, g[5], p[5], s[5]);
Full_Adder add6(a[6], b[6], c6, g[6], p[6], s[6]);
Full_Adder add7(a[7], b[7], c7, g[7], p[7], s[7]);

CLA_gen_4bit g1(c0, g[0], p[0], g[1], p[1], g[2], p[2], g[3], p[3], c1, c2, c3, g03, p03);
CLA_gen_4bit g2(c4, g[4], p[4], g[5], p[5], g[6], p[6], g[7], p[7], c5, c6, c7, g47, p47);
CLA_gen_2bit g3(c0, g03, p03, g47, p47, c4, c8);
endmodule


module Full_Adder(a, b, cin, g, p, sum);
input a, b, cin;
output p, g, sum;
wire w1, w2, w3;

// sum = a ^ b ^ cin, g = a & b, p = a | b

my_xor_3input x1(sum, a, b, cin);
my_and_4input a1(g, a, b, 1'b1, 1'b1);
my_or_4input o1(p, a, b, 1'b0, 1'b0);
endmodule


module CLA_gen_4bit(c0, g0, p0, g1, p1, g2, p2, g3, p3, c1, c2, c3, g03, p03);
input c0, g0, p0, g1, p1, g2, p2, g3, p3;
output c1, c2, c3, g03, p03;
// output [3:0] g_4bit, p_4bit;
wire w1, w2, w3, w4, w5, w6, w7, w8, w9;

// c1 = g0 + c0p0(w1)
// c2 = g1 + g0p1(w2) + c0p0p1(w3)
// c3 = g2 + g1p2(w4) + g0p1p2(w5) + c0p0p1p2(w6)

my_and_4input a1(w1, c0, p0, 1'b1, 1'b1);
my_and_4input a2(w2, g0, p1, 1'b1, 1'b1);
my_and_4input a3(w3, c0, p0, p1, 1'b1);
my_and_4input a4(w4, g1, p2, 1'b1, 1'b1);
my_and_4input a5(w5, g0, p1, p2, 1'b1);
my_and_4input a6(w6, c0, p0, p1, p2);
my_or_4input o1(c1, g0, w1, 1'b0, 1'b0);
my_or_4input o2(c2, g1, w2, w3, 1'b0);
my_or_4input o3(c3, g2, w4, w5, w6);

// g03 = g3 + g2p3(w7) + g1p2p3(w8) + g0p1p2p3(w9)
my_and_4input a7(w7, g2, p3, 1'b1, 1'b1);
my_and_4input a8(w8, g1, p2, p3, 1'b1);
my_and_4input a9(w9, g0, p1, p2, p3);
my_or_4input o4(g03, g3, w7, w8, w9);
my_and_4input a10(p03, p0, p1, p2, p3);
endmodule


module CLA_gen_2bit(c0, g03, p03, g47, p47, c4, c8);
input c0, g03, p03, g47, p47;
output c4, c8;
wire w1, w2;

// c4 = g03 + c0p03
// c8 = g47 + c4p47

my_and_4input a1(w1, c0, p03, 1'b1, 1'b1);
my_or_4input o1(c4, g03, w1, 1'b0, 1'b0);
my_and_4input a2(w2, c4, p47, 1'b1, 1'b1);
my_or_4input o2(c8, g47, w2, 1'b0, 1'b0);
endmodule


module my_not_4input(out_a, out_b, out_c, out_d, a, b, c, d);
input a, b, c, d;
output out_a, out_b, out_c, out_d;

nand na1(out_a, a, 1'b1);
nand na2(out_b, b, 1'b1);
nand na3(out_c, c, 1'b1);
nand na4(out_d, d, 1'b1);
endmodule


module my_and_4input(out, a, b, c, d);
input a, b, c, d;
output out;
wire ab, cd;
wire not_ab, not_cd, temp;

nand na1(ab, a, b);
nand na2(not_ab, ab, 1'b1);
nand na3(cd, c, d);
nand na4(not_cd, cd, 1'b1);
nand na5(temp, not_ab, not_cd);
nand na6(out, temp, 1'b1);
endmodule


module my_or_4input(out, a, b, c, d);
input a, b, c, d;
output out;
wire not_a, not_b, not_c, not_d;
wire or_ab, or_cd;
wire not_or_ab, not_or_cd;

my_not_4input n1(not_a, not_b, not_c, not_d, a, b, c, d);
nand na1(or_ab, not_a, not_b);
nand na2(or_cd, not_c, not_d);
nand na3(not_or_ab, or_ab, 1'b1);
nand na4(not_or_cd, or_cd, 1'b1);
nand na5(out, not_or_ab, not_or_cd);
endmodule


module my_xor_3input(out, a, b, c);
input a, b, c;
output out;
wire w1, w2, w3, w4, w5, not_a, not_b, not_c;

nand na1(not_a, a, 1'b1); // not
nand na2(not_b, b, 1'b1);
nand na3(not_c, c, 1'b1);
my_and_4input a1(w1, not_a, not_b, c, 1'b1);
my_and_4input a2(w2, not_a, b, not_c, 1'b1);
my_and_4input a3(w3, a, not_b, not_c, 1'b1);
my_and_4input a4(w4, a, b, c, 1'b1);
my_or_4input o1(w5, w1, w2, w3, 1'b0);
my_or_4input o2(out, w4, w5, 1'b0, 1'b0);
endmodule