`timescale 1ns/1ps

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

