`timescale 1ns/1ps

module Fanout_4(in, out);
input in;
output [3:0] out;

wire not_in;

not n1(not_in, in);

not n2(out[0], not_in);
not n3(out[1], not_in);
not n4(out[2], not_in);
not n5(out[3], not_in);

endmodule