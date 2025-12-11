`timescale 1ns/1ps

module Crossbar_4x4_4bit(in1, in2, in3, in4, control, out1, out2, out3, out4);
input [4-1:0] in1, in2, in3, in4;
input [5-1:0] control;
output [4-1:0] out1, out2, out3, out4;
wire [3:0] w1, w2, w3, w4, w5, w6;


Crossbar_2x2_4bit c1(in1, in2, control[0], w1, w2);
Crossbar_2x2_4bit c2(w1, w4, control[1], out1, out2);
Crossbar_2x2_4bit c3(w2, w3, control[2], w4, w5);
Crossbar_2x2_4bit c4(in3, in4, control[3], w3, w6);
Crossbar_2x2_4bit c5(w5, w6, control[4], out3, out4);

endmodule

module Crossbar_2x2_4bit(in1, in2, control, out1, out2);
input [4-1:0] in1, in2;
input control;
output [4-1:0] out1, out2;
wire [3:0] a, b, c, d;
wire n_control;

not n1(n_control, control);
demux d1(in1, a, b, control);
demux d2(in2, c, d, n_control);
mux m1(a, c, control, out1);
mux m2(b, d, n_control, out2);
endmodule

module demux(in, a, b, s);
input [3:0] in;
input s;
output [3:0] a, b;
wire ns;

not n1(ns, s);
and a1 [3:0] (a, in, ns);
and a2 [3:0] (b, in, s);
endmodule

module mux(a, b, s, out);
input [3:0] a, b;
input s;
output [3:0] out;
wire ns;
wire [3:0] outa, outb; 

not n1(ns, s);
and a1 [3:0] (outa, a, ns);
and a2 [3:0] (outb, b, s);
or o1 [3:0] (out, outa, outb);
endmodule
