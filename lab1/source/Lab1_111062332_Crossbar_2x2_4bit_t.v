`timescale 1ns/1ps

module crossbar2x2_testbench();
reg [3:0] in1, in2;
reg control;
wire [3:0] out1, out2;

Crossbar_2x2_4bit test(.in1(in1), .in2(in2), .control(control), .out1(out1), .out2(out2));

initial begin
    // testcase 1
    in1 = 4'b0001;
    in2 = 4'b0010;
    control = 1'b0;
    // testcase 2
    #10;
    in1 = 4'b0001;
    in2 = 4'b0010;
    control = 1'b1;
    // testcase 3
    #10;
    in1 = 4'b0001;
    in2 = 4'b0100;
    control = 1'b0;
    // testcase 4
    #10;
    in1 = 4'b0001;
    in2 = 4'b1000;
    control = 1'b1;
    #10;

    $finish;
end

// initial begin
//     $dumpfile("2x2.vcd");
//     $dumpvars;
// end

endmodule