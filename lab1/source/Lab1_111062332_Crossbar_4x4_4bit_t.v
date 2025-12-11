`timescale 1ns/1ps

module crosscar_testbench();
reg [3:0] in1, in2, in3, in4;
reg [4:0] control;
wire [3:0] out1, out2, out3, out4;

Crossbar_4x4_4bit test(in1, in2, in3, in4, control, out1, out2, out3, out4);

initial begin
    // initialilze
    in1 = 4'b0001;
    in2 = 4'b0010;
    in3 = 4'b0100;
    in4 = 4'b1000;
    control = 5'b00000;
    // testcase 1
    #10;
    in1 = 4'b0001;
    in2 = 4'b0010;
    in3 = 4'b0100;
    in4 = 4'b1000;
    control = 5'b00001;
    // testcase 2
    #10;
    in1 = 4'b0001;
    in2 = 4'b0010;
    in3 = 4'b0100;
    in4 = 4'b1000;
    control = 5'b00010;
    // testcase 3
    #10;
    in1 = 4'b0001;
    in2 = 4'b0010;
    in3 = 4'b0100;
    in4 = 4'b1000;
    control = 5'b00100;
    // testcase 4
    #10;
    in1 = 4'b0001;
    in2 = 4'b0010;
    in3 = 4'b0100;
    in4 = 4'b1000;
    control = 5'b01000;
    // testcase 5
    #10;
    in1 = 4'b0001;
    in2 = 4'b0010;
    in3 = 4'b0100;
    in4 = 4'b1000;
    control = 5'b10000;
    #10;
    $finish;
end

// initial begin
//     $dumpfile("4x4.vcd");
//     $dumpvars;
// end
endmodule