module top_module(input [31:0] a, input [31:0] b, input sub, output [31:0] sum);

wire cout;
wire [31:0] bxor;

assign bxor = b ^ sub;

add16 add1(a[15:0], bxor[15:0],  sub, sum[15:0], cout);
add16 add2(a[31:16], bxor[31:16], cout, sum[31:16],);


endmodule