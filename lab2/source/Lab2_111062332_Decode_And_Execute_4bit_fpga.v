`timescale 1ns/1ps

module Decode_And_Execute(rs, rt, sel, rd, an);
input [4-1:0] rs, rt;
input [3-1:0] sel;
output [7-1:0] rd;
output [3:0] an;
wire [3:0] ins000, ins001, ins010, ins011, ins100, ins101, ins110, ins111;
wire [3:0] segment;

SUB s(rs, rt, ins000);
ADD a(rs, rt, ins001);
BITWISE_OR bo(rs, rt, ins010);
BITWISE_AND ba(rs, rt, ins011);
RT_ARI_LEFT_SHIFT rals(rt, ins100);
RS_CIR_RIGHT_SHIFT rcrs(rs, ins101);
COMPARE_LT cl(rs, rt, ins110);
COMPARE_EQ ce(rs, rt, ins111);
MUX8x1 m1(ins000[0], ins001[0], ins010[0], ins011[0], ins100[0], ins101[0], ins110[0], ins111[0], sel, segment[0]);
MUX8x1 m2(ins000[1], ins001[1], ins010[1], ins011[1], ins100[1], ins101[1], ins110[1], ins111[1], sel, segment[1]);
MUX8x1 m3(ins000[2], ins001[2], ins010[2], ins011[2], ins100[2], ins101[2], ins110[2], ins111[2], sel, segment[2]);
MUX8x1 m4(ins000[3], ins001[3], ins010[3], ins011[3], ins100[3], ins101[3], ins110[3], ins111[3], sel, segment[3]);

seven_segment_display d1(segment, rd);
my_buf b0(an[0], 1'b0);
my_buf b1(an[1], 1'b1);
my_buf b2(an[2], 1'b1);
my_buf b3(an[3], 1'b1);
endmodule


// generate display signal
module seven_segment_display(in, out);
input [3:0] in;
output [6:0] out;
// Capital letters are for prime
wire [5:0] term0, term1, term2, term3, term4, term5, term6;
wire [3:0] n_in;

// my_not_5input n1(n_in[3], n_in[2], n_in[1], n_in[0], , in[3], in[2], in[1], in[0], );
not n1 [3:0] (n_in, in);

and a1(term0[0], in[0], n_in[1], n_in[2], n_in[3]); // ab'c'd'
and a2(term0[1], n_in[0], n_in[1], in[2], n_in[3]); // a'b'cd'
and a3(term0[2], in[0], in[1], n_in[2], in[3]); // abc'd
and a4(term0[3], in[0], n_in[1], in[2], in[3]); // ab'cd

and a5(term1[0], in[0], n_in[1], in[2], n_in[3]); //ab'cd'
and a6(term1[1], n_in[0], in[1], in[2], n_in[3]); // a'bcd'
and a7(term1[2], in[0], in[1], n_in[2], in[3]); // abc'd
and a8(term1[3], n_in[0], n_in[1], in[2], in[3]); // a'b'cd
and a9(term1[4], n_in[0], in[1], in[2], in[3]); // a'bcd
and a10(term1[5], in[0], in[1], in[2], in[3]); // abcd

and a11(term2[0], n_in[0], in[1], n_in[2], n_in[3]); //a'bc'd'
and a12(term2[1], n_in[0], n_in[1], in[2], in[3]); // a'b'cd
and a13(term2[2], n_in[0], in[1], in[2], in[3]); // a'bcd
and a14(term2[3], in[0], in[1], in[2], in[3]); // abcd

and a15(term3[0], in[0], n_in[1], n_in[2], n_in[3]); // ab'c'd'
and a16(term3[1], n_in[0], n_in[1], in[2], n_in[3]); // a'b'cd'
and a17(term3[2], in[0], in[1], in[2], n_in[3]); // abcd'
and a18(term3[3], n_in[0],in[1], n_in[2], in[3]); // a'bc'd
and a19(term3[4], in[0], in[1], in[2], in[3]); // abcd

and a20(term4[0], in[0], n_in[1], n_in[2], n_in[3]); // ab'c'd'
and a21(term4[1], in[0], in[1], n_in[2], n_in[3]); // abc'd'
and a22(term4[2], n_in[0], n_in[1], in[2], n_in[3]); // a'b'cd'
and a23(term4[3], in[0], n_in[1], in[2], n_in[3]); // ab'cd'
and a24(term4[4], in[0], in[1], in[2], n_in[3]); // abcd'
and a25(term4[5], in[0], n_in[1], n_in[2], in[3]); // ab'c'd

and a26(term5[0], in[0], n_in[1], n_in[2], n_in[3]); // ab'c'd'
and a27(term5[1], n_in[0], in[1], n_in[2], n_in[3]); // a'bc'd'
and a28(term5[2], in[0], in[1], n_in[2], n_in[3]); // abc'd'
and a29(term5[3], in[0], in[1], in[2], n_in[3]); // abcd'
and a30(term5[4], in[0], n_in[1], in[2], in[3]); // ab'cd

and a31(term6[0], n_in[0], n_in[1], n_in[2], n_in[3]); // a'b'c'd'
and a32(term6[1], in[0], n_in[1], n_in[2], n_in[3]); // ab'c'd'
and a33(term6[2], in[0], in[1], in[2], n_in[3]); // abcd'
and a34(term6[3], n_in[0], n_in[1], in[2], in[3]); // a'b'cd

or o0(out[0], term0[0], term0[1], term0[2], term0[3]);
or o1(out[1], term1[0], term1[1], term1[2], term1[3], term1[4], term1[5]);
or o2(out[2], term2[0], term2[1], term2[2], term2[3]);
or o3(out[3], term3[0], term3[1], term3[2], term3[3], term3[4]);
or o4(out[4], term4[0], term4[1], term4[2], term4[3], term4[4], term4[5]);
or o5(out[5], term5[0], term5[1], term5[2], term5[3], term5[4]);
or o6(out[6], term6[0], term6[1], term6[2], term6[3]);

endmodule


// Instructions
module SUB(a, b, out);
input [3:0] a, b;
output [3:0] out;
wire c2, c3, c4, c5;
wire [3:0] not_b;

my_not n1(not_b[0], b[0]);
my_not n2(not_b[1], b[1]);
my_not n3(not_b[2], b[2]);
my_not n4(not_b[3], b[3]);

Full_Adder add1(a[0], not_b[0], 1'b1, c2, out[0]); // 2's complement
Full_Adder add2(a[1], not_b[1], c2, c3, out[1]);
Full_Adder add3(a[2], not_b[2], c3, c4, out[2]);
Full_Adder add4(a[3], not_b[3], c4, c5, out[3]);
endmodule


module ADD(a, b, out);
input [3:0] a, b;
output [3:0] out;
wire c2, c3, c4, c5;

Full_Adder add1(a[0], b[0], 1'b0, c2, out[0]);
Full_Adder add2(a[1], b[1], c2, c3, out[1]);
Full_Adder add3(a[2], b[2], c3, c4, out[2]);
Full_Adder add4(a[3], b[3], c4, c5, out[3]);
endmodule


module BITWISE_OR(a, b, out);
input [3:0] a, b;
output [3:0] out;

my_or o1(out[0], a[0], b[0]);
my_or o2(out[1], a[1], b[1]);
my_or o3(out[2], a[2], b[2]);
my_or o4(out[3], a[3], b[3]);
endmodule


module BITWISE_AND(a, b, out);
input [3:0] a, b;
output [3:0] out;

my_and o1(out[0], a[0], b[0]);
my_and o2(out[1], a[1], b[1]);
my_and o3(out[2], a[2], b[2]);
my_and o4(out[3], a[3], b[3]);
endmodule


module RT_ARI_LEFT_SHIFT(in, out);
input [3:0] in;
output [3:0] out;

my_buf b1(out[0], in[1]);
my_buf b2(out[1], in[2]);
my_buf b3(out[2], in[3]);
my_buf b4(out[3], in[3]);
endmodule


module RS_CIR_RIGHT_SHIFT(in, out);
input [3:0] in;
output [3:0] out;

my_buf b1(out[0], in[3]);
my_buf b2(out[1], in[0]);
my_buf b3(out[2], in[1]);
my_buf b4(out[3], in[2]);
endmodule


module COMPARE_LT(a, b, out);
input [3:0] a, b;
output [3:0] out;
wire cond1, cond2, cond3, cond4, not_a1, not_a2, not_a3, not_a4;
wire eq1, eq2, eq3, eq4;
wire w1, w2, w3, w4, w5, w6, w7, w8, w9, w10;
// first bit (most significant)
my_not n1(not_a1, a[3]);
my_and a1(cond1, not_a1, b[3]);
// second bit
my_xnor xn1(eq1, a[3], b[3]);
my_not n2(not_a2, a[2]);
my_and a2(w1, not_a2, b[2]);
my_and a3(cond2, eq1, w1);
// third bit
my_xnor xn2(eq2, a[2], b[2]);
my_not n3(not_a3, a[1]);
my_and a4(w2, not_a3, b[1]);
my_and a5(w3, eq1, eq2);
my_and a6(cond3, w2, w3);
// forth bit
my_xnor xn3(eq3, a[1], b[1]);
my_not n4(not_a4, a[0]);
my_and a7(w4, not_a4, b[0]);
my_and a8(w5, eq1, eq2);
my_and a9(w6, w5, eq3);
my_and a10(cond4, w4, w6);
// generate output
my_buf b1(out[3], 1'b1);
my_buf b2(out[2], 1'b0);
my_buf b3(out[1], 1'b1);
my_or o1(w7, cond1, cond2);
my_or o2(w8, cond3, cond4);
my_or o3(out[0], w7, w8);
endmodule


module COMPARE_EQ(a, b, out);
input [3:0] a, b;
output [3:0] out;
wire eq1, eq2, eq3, eq4;
wire w1, w2;
// compare bitwisely
my_xnor xn1(eq1, a[3], b[3]);
my_xnor xn2(eq2, a[2], b[2]);
my_xnor xn3(eq3, a[1], b[1]);
my_xnor xn4(eq4, a[0], b[0]);
my_and a1(w1, eq1, eq2);
my_and a2(w2, eq3, eq4);
// generate output
my_buf b1(out[3], 1'b1);
my_buf b2(out[2], 1'b1);
my_buf b3(out[1], 1'b1);
my_and a3(out[0], w1, w2);
endmodule


// Primitive gates using Universal_Gate
module my_buf(out, a);
input a;
output out;

Universal_Gate u1(out, a, 1'b0);
endmodule


module my_not(out, a);
input a;
output out;

Universal_Gate u1(out, 1'b1, a);
endmodule


module my_and(out, a, b);
input a, b;
output out;
wire not_b;

my_not n1(not_b, b);
Universal_Gate u1(out, a, not_b);
endmodule


module my_or(out, a, b);
input a, b;
output out;
wire not_a, temp;

my_not n1(not_a, a);
Universal_Gate u1(temp, not_a, b);
my_not n2(out, temp);
endmodule


module my_xor(out, a, b);
input a, b;
output out;
wire w1, w2, not_a, not_b;

Universal_Gate u1(w1, a, b);
Universal_Gate u2(w2, b, a);
my_or o1(out, w1, w2);
endmodule


module my_xnor(out, a, b);
input a, b;
output out;
wire w1;

my_xor x1(w1, a, b);
my_not n1(out, w1);
endmodule


// Reused modules
module Full_Adder (a, b, cin, cout, sum);
input a, b, cin;
output cout, sum;
wire temp;

Majority M1(a, b, cin, cout);
my_xor x1(temp, a, b);
my_xor x2(sum, temp, cin);
endmodule


module Majority(a, b, c, out);
input a, b, c;
output out;
wire ab, bc, ca, temp;

my_and a1(ab, a, b);
my_and a2(bc, b, c);
my_and a3(ca, c, a);
my_or o1(temp, ab, bc);
my_or o2(out, temp, ca);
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