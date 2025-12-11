`timescale 1ns/1ps

module NAND_Implement (a, b, sel, out);
input a, b;
input [3-1:0] sel;
output out;
wire out_nand, out_and, out_or, out_nor, out_xor, out_xnor, out_not;

// instruction output
nand na1(out_nand, a, b); 
my_and a1(out_and, a, b);
my_or o1(out_or, a, b);
my_nor no1(out_nor, a, b);
my_xor x1(out_xor, a, b);
my_xnor xn1(out_xnor, a, b);
my_not n1(out_not, a);

MUX8x1 m1(out_nand, out_and, out_or, out_nor, out_xor, out_xnor, out_not, out_not, sel, out);
endmodule

module MUX8x1(a, b, c, d, e, f, g, h, sel, out);
input a, b, c, d, e, f, g, h;
input [2:0] sel;
output out;
wire out_abcd, out_efgh;

MUX4x1 m1(a, b, c, d, sel[1], sel[0], out_abcd);
MUX4x1 m2(e, f, g, h, sel[1], sel[0], out_efgh);
MUX2x1 m3(out_abcd, out_efgh, sel[2], out);
endmodule


module MUX4x1(a, b, c, d, sel_1, sel_0, out);
input a, b, c, d;
input sel_1, sel_0;
output out;
wire out_ab, out_cd;

MUX2x1 m1(a, b, sel_0, out_ab);
MUX2x1 m2(c, d, sel_0, out_cd);
MUX2x1 m3(out_ab, out_cd, sel_1, out);
endmodule


module MUX2x1(a, b, sel, out);
input a, b, sel;
output out;
wire not_sel, out_a, out_b;

my_not n1(not_sel, sel);
my_and a1(out_a, a, not_sel);
my_and a2(out_b, b, sel);
my_or o1(out, out_a, out_b);
endmodule


module my_not(out, a);
input a;
output out;

nand na1(out, a, 1'b1);
endmodule


module my_and(out, a, b);
input a, b;
output out;
wire w1;

nand na1(w1, a, b);
my_not n1(out, w1);
endmodule


module my_or(out, a, b);
input a, b;
output out;
wire not_a, not_b;

my_not n1(not_a, a);
my_not n2(not_b, b);
nand na1(out, not_a, not_b);
endmodule


module my_nor(out, a, b);
input a, b;
output out;
wire w1;

my_or o1(w1, a, b);
my_not n1(out, w1);

endmodule

module my_xor(out, a, b);
input a, b;
output out;
wire w1, w2, not_a, not_b;

my_not n1(not_a, a);
my_not n2(not_b, b);
my_and a1(w1, a, not_b);
my_and a2(w2, not_a, b);
my_or o1(out, w1, w2);
endmodule

module my_xnor(out, a, b);
input a, b;
output out;
wire w1;

my_xor x1(w1, a, b);
my_not n1(out, w1);
endmodule