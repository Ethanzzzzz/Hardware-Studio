`timescale 1ns/1ps

module Toggle_Flip_Flop_testbench();
reg clk = 1'b0, t = 1'b0, rst_n = 1'b0;
wire q;

always #(5) clk = ~clk;

Toggle_Flip_Flop tff(clk, q, t, rst_n);
initial begin
    @(negedge clk) begin
        t = 1'b1;
        rst_n = 1'b1;
    end
    @(negedge clk) begin
        t = 1'b0;
        rst_n = 1'b1;
    end
    @(negedge clk) begin
        t = 1'b1;
        rst_n = 1'b1;
    end
    @(negedge clk) begin
        t = 1'b0;
        rst_n = 1'b1;
    end
    @(negedge clk) $finish;
end

initial begin
    $dumpfile("tff.vcd");
    $dumpvars;
end
endmodule