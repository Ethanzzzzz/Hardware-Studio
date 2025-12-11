`timescale 1ns/1ps;

module Dmux_testbench();
    reg [3:0] in;
    reg [1:0] sel;
    wire [3:0] a, b, c, d;

    Dmux_1x4_4bit dmux(.in(in), .a(a), .b(b), .c(c), .d(d), .sel(sel));

    initial begin
        // initialize
        in = 4'b0000;
        sel = 2'b00;
        // testcase 1
        #10;
        in = 4'b1100;
        sel = 2'b00;
        // testcase 2
        #10;
        in = 4'b1100;
        sel = 2'b01;
        // testcase 3
        #10;
        in = 4'b1100;
        sel = 2'b10;
        //testcase 4
        #10;
        in = 4'b1100;
        sel = 2'b11;
        #10;
        $finish;
    end

    initial begin
        $dumpfile("dmux.vcd");
        $dumpvars;
    end
endmodule