`timescale 1ns/1ps
`include "Lab3_111062332_FIFO_8.v"

module testbench;
reg clk = 1'b1, rst_n= 1'b1, ren = 1'b0, wen = 1'b0;
reg [7:0] din = 8'b00000000;
wire error;
wire [7:0] dout;
parameter cycle = 10;

FIFO_8 f1(clk, rst_n, wen, ren, din, dout, error);

always #(cycle/2) clk <= !clk;

initial begin
    $dumpfile("fifo.vcd");
    $dumpvars;
end

initial begin
    clk <= 1'b0;
    rst_n <= 1'b0;
    din <= 0;
    ren <=1'b1;
    wen <= 1'b0;
    #(cycle);
    rst_n <= 1'b1;
    #(cycle);
    ren <= 1'b0;
    wen <= 1'b1;
    din <= 8'd56;
    #10 din <= 8'd11;
    #10 din <= 8'd42;
    #10 din <= 8'd10;
    #10 din <= 8'd23;
    #10 din <= 8'd20;
    #10 din <= 8'd6;
    #10 din <= 8'd85;
    #10 begin
        ren <= 1'b1;
        din <= 8'd45;
    end
    #10 begin
        ren <= 1'b0;
        din <= 8'd12;
    end
    #10 din <= 8'd77;
    #10 wen <= 1'b0;
    #(2*cycle) $finish;
end

// initial begin
//     @(negedge clk) rst_n <= 1'b0;
//     @(negedge clk) rst_n <= 1'b1;
//     @(negedge clk) begin // read
//         din <= 1'd0;
//         wen <= 1'b0;
//         ren <= 1'b1;
//     end
//     @(negedge clk) begin // write
//         din <= 11;
//         wen <= 1'b1;
//         ren <= 1'b0;
//     end
//     @(negedge clk) begin // read
//         din <= 1'd0;
//         wen <= 1'b0;
//         ren <= 1'b1;
//     end
//     @(negedge clk) begin // read
//         din <= 1'd0;
//         wen <= 1'b0;
//         ren <= 1'b1;
//     end
//     @(negedge clk) begin // write
//         din <= 22;
//         wen <= 1'b1;
//         ren <= 1'b0;
//     end
//     @(negedge clk) begin // write
//         din <= 33;
//         wen <= 1'b1;
//         ren <= 1'b0;
//     end
//     @(negedge clk) begin // write
//         din <= 44;
//         wen <= 1'b1;
//         ren <= 1'b0;
//     end
//     @(negedge clk) begin // write
//         din <= 55;
//         wen <= 1'b1;
//         ren <= 1'b0;
//     end
//     @(negedge clk) begin // write
//         din <= 66;
//         wen <= 1'b1;
//         ren <= 1'b0;
//     end
//     @(negedge clk) begin // write
//         din <= 77;
//         wen <= 1'b1;
//         ren <= 1'b0;
//     end
//     @(negedge clk) begin // write
//         din <= 88;
//         wen <= 1'b1;
//         ren <= 1'b0;
//     end
//     @(negedge clk) begin // write
//         din <= 99;
//         wen <= 1'b1;
//         ren <= 1'b0;
//     end
//     @(negedge clk) begin // read
//         din <= 0;
//         wen <= 1'b0;
//         ren <= 1'b1;
//     end
//     @(negedge clk) begin // read
//         din <= 0;
//         wen <= 1'b0;
//         ren <= 1'b1;
//     end
//     @(negedge clk) begin // read
//         din <= 0;
//         wen <= 1'b0;
//         ren <= 1'b1;
//     end
//     @(negedge clk) begin // read
//         din <= 0;
//         wen <= 1'b0;
//         ren <= 1'b1;
//     end
//     @(negedge clk) begin // read
//         din <= 0;
//         wen <= 1'b0;
//         ren <= 1'b1;
//     end
//     @(negedge clk) begin // read
//         din <= 0;
//         wen <= 1'b0;
//         ren <= 1'b1;
//     end
//     @(negedge clk) begin // read
//         din <= 0;
//         wen <= 1'b0;
//         ren <= 1'b1;
//     end
//     @(negedge clk) begin // read
//         din <= 0;
//         wen <= 1'b0;
//         ren <= 1'b1;
//     end
//     @(negedge clk) begin // read
//         din <= 0;
//         wen <= 1'b0;
//         ren <= 1'b1;
//     end
//     #(cycle * 2) $finish;
// end

endmodule