`timescale 1ns/1ps

module Ripple_Carry_Adder(a, b, cin, cout, sum);
input [8-1:0] a, b;
input cin;
output cout;
output [8-1:0] sum;
wire c1, c2, c3, c4, c5, c6, c7;

Full_Adder add0(a[0], b[0], cin, c1, sum[0]);
Full_Adder add1(a[1], b[1], c1, c2, sum[1]);
Full_Adder add2(a[2], b[2], c2, c3, sum[2]);
Full_Adder add3(a[3], b[3], c3, c4, sum[3]);
Full_Adder add4(a[4], b[4], c4, c5, sum[4]);
Full_Adder add5(a[5], b[5], c5, c6, sum[5]);
Full_Adder add6(a[6], b[6], c6, c7, sum[6]);
Full_Adder add7(a[7], b[7], c7, cout, sum[7]);
    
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