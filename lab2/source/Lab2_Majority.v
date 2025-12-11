`timescale 1ns/1ps

module Majority(a, b, c, out);
input a, b, c;
output out;
wire w1, w2, w3, w4, w5;

nand na1(w1, a, b);
nand na2(w2, a, c);
nand na3(w3, b, c);
nand na4(w4, w1, w2);
my_not n1(w5, w4);
nand na5(out, w3, w5);
endmodule

module my_not(out, a);
input a;
output out;

nand na1(out, a, 1'b1);
endmodule;

