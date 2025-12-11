`timescale 1ns/1ps

module Half_Adder(a, b, cout, sum);
input a, b;
output cout, sum;

Majority M1(a, b, 1'b0, cout);
my_xor_3input x1(sum, a, b, 1'b0);
endmodule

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
endmodule;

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