`timescale 1ns/1ps

module test;
reg [3:0] a = 4'b0000, b = 4'b0000;
wire [7:0] result;
reg [7:0] ans = 8'b00000000;
reg error = 1'b0;

Multiplier_4bit m(a, b, result);

// initial begin
//     $dumpfile("mul.vcd");
//     $dumpvars;
// end

initial begin
    repeat(2 ** 8) begin
        #10 ans = a * b;
        if(!(ans == result)) begin
            error = 1'b1;
            #1 error = 1'b0;
        end
        {a, b} = {a, b} + 1'b1;
    end
    $finish;
end

endmodule