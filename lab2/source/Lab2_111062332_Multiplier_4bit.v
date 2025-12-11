`timescale 1ns/1ps

module Multiplier_4bit(a, b, p);
input [4-1:0] a, b;
output [8-1:0] p;
wire [3:0] b0a, b1a, b2a, b3a, c_r1, c_r2, c_r3;
wire [7:0] p;
wire temp1, temp2, temp3, temp4, temp5, temp6;

my_and_3input a1(b0a[0], a[0], b[0], 1'b1);
my_and_3input a2(b0a[1], a[1], b[0], 1'b1);
my_and_3input a3(b0a[2], a[2], b[0], 1'b1);
my_and_3input a4(b0a[3], a[3], b[0], 1'b1);

my_and_3input a5(b1a[0], a[0], b[1], 1'b1);
my_and_3input a6(b1a[1], a[1], b[1], 1'b1);
my_and_3input a7(b1a[2], a[2], b[1], 1'b1);
my_and_3input a8(b1a[3], a[3], b[1], 1'b1);

my_and_3input a9(b2a[0], a[0], b[2], 1'b1);
my_and_3input a10(b2a[1], a[1], b[2], 1'b1);
my_and_3input a11(b2a[2], a[2], b[2], 1'b1);
my_and_3input a12(b2a[3], a[3], b[2], 1'b1);

my_and_3input a13(b3a[0], a[0], b[3], 1'b1);
my_and_3input a14(b3a[1], a[1], b[3], 1'b1);
my_and_3input a15(b3a[2], a[2], b[3], 1'b1);
my_and_3input a16(b3a[3], a[3], b[3], 1'b1);

my_and_3input a17(p[0], b0a[0], 1'b1, 1'b1);
Full_Adder f1(b0a[1], b1a[0], 1'b0, c_r1[0], p[1]);

Full_Adder f2(b0a[2], b1a[1], c_r1[0], c_r1[1], temp1);
Full_Adder f3(temp1, b2a[0], 1'b0, c_r2[0], p[2]);

Full_Adder f4(b0a[3], b1a[2], c_r1[1], c_r1[2], temp2);
Full_Adder f5(temp2, b2a[1], c_r2[0], c_r2[1], temp3);
Full_Adder f6(temp3, b3a[0], 1'b0, c_r3[0], p[3]);

Full_Adder f7(b1a[3], 1'b0, c_r1[2], c_r1[3], temp4);
Full_Adder f8(temp4, b2a[2], c_r2[1], c_r2[2], temp5);
Full_Adder f9(temp5, b3a[1], c_r3[0], c_r3[1], p[4]);

Full_Adder f10(b2a[3], c_r1[3], c_r2[2], c_r2[3], temp6);
Full_Adder f11(temp6, b3a[2], c_r3[1], c_r3[2], p[5]);

Full_Adder f12(b3a[3], c_r2[3], c_r3[2], p[7], p[6]);
endmodule


// reused modules

module Full_Adder (a, b, cin, cout, sum);
input a, b, cin;
output cout, sum;

Majority M1(a, b, cin, cout);
my_xor_3input x1(sum, a, b, cin);
endmodule

module Majority(a, b, c, out);
input a, b, c;
output out;
wire w1, w2, w3, w4, w5;

nand na1(w1, a, b);
nand na2(w2, a, c);
nand na3(w3, b, c);
nand na4(w4, w1, w2);
nand na5(w5, w4, 1'b1); // not
nand na6(out, w3, w5);
endmodule

module my_not_3input(out_a, out_b, out_c, a, b, c);
input a, b, c;
output out_a, out_b, out_c;

nand na1(out_a, a, 1'b1);
nand na2(out_b, b, 1'b1);
nand na3(out_c, c, 1'b1);
endmodule

module my_and_3input(out, a, b, c);
input a, b, c;
output out;
wire w1, w2, w3;

nand na1(w1, a, b);
nand na2(w2, w1, 1'b1); // not
nand na3(w3, w2, c);
nand na4(out, w3, 1'b1); // not
endmodule

module my_or_3input(out, a, b, c);
input a, b, c;
output out;
wire not_a, not_b, not_c;
wire w1, w2;

my_not_3input n1(not_a, not_b, not_c, a, b, c);
nand na1(w1, not_a, not_b);
nand na2(w2, w1, 1'b1); // not
nand na3(out, w2, not_c);
endmodule

module my_xor_3input(out, a, b, c);
input a, b, c;
output out;
wire w1, w2, w3, w4, w5, not_a, not_b, not_c;

my_not_3input n1(not_a, not_b, not_c, a, b, c);
my_and_3input a1(w1, not_a, not_b, c);
my_and_3input a2(w2, not_a, b, not_c);
my_and_3input a3(w3, a, not_b, not_c);
my_and_3input a4(w4, a, b, c);
my_or_3input o1(w5, w1, w2, w3);
my_or_3input o2(out, w4, w5, 1'b0);
endmodule