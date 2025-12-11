`timescale 1ns/1ps

module test;
reg [7:0] a = 8'b00000000, b = 8'b00000000;
reg cin = 1'b0;
wire [7:0] sum, ans_sum;
wire c8, ans_c8;
reg error = 1'b0, ac = 1'b1;

add a1(a, b, cin, ans_c8, ans_sum);
Carry_Look_Ahead_Adder_8bit c1(a, b, cin, sum, c8);

// initial begin
//     $dumpfile("cla.vcd");
//     $dumpvars;
// end

initial begin
    repeat(2 ** 17) begin
        #10;
        if(!(ans_sum == sum) || !(ans_c8 == c8)) begin
            $display("WRONG!!!!!!!!\nans: sum = %b, c8 = %b\nyour result: sum, %b, c8 = %b", ans_sum, ans_c8, sum, c8);
            error = 1'b1;
            #1 error = 1'b0;
            ac = 1'b0;
        end
        {cin, a, b} = {cin, a, b} + 1'b1;
    end
    if(ac) $display("All Correct!");
    $finish;
end
endmodule

module add(a, b, cin, cout, sum);
input [7:0] a, b;
input cin;
output [7:0] sum;
output cout;
assign {cout, sum} = a + b + cin; 
endmodule
