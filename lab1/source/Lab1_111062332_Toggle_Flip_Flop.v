`timescale 1ns/1ps

module Toggle_Flip_Flop(clk, q, t, rst_n);
input clk;
input t;
input rst_n;
output q;
wire w1, w2;

my_xor x1(w1, q, t);
and a1(w2, rst_n, w1);
D_Flip_Flop dff(clk, w2, q);
endmodule

module my_xor(out, a, b);
input a, b;
output out;
wire na, nb, w1, w2;

not n1(na, a);
not n2(nb, b);
and a1(w1, a, nb);
and a2(w2, na, b);
or o1(out, w1, w2);
endmodule

module D_Flip_Flop(clk, d, q);
input clk;
input d;
output q;

wire not_clk, Q;

not n1(not_clk, clk);

D_Latch Master_Latch(not_clk, d, Q);
D_Latch Slave_Latch(clk, Q, q);

endmodule

module D_Latch(e, d, q);
input e;
input d;
output q;
wire w1, w2;
wire not_d;
wire q, not_q;

not n1(not_d, d);
nand a1(w1, d, e);
nand a2(w2, not_d, e);
nand a3(q, w1, not_q);
nand a4(not_q, w2, q);

endmodule