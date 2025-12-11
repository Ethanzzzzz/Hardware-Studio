`timescale 1ns/1ps

module FIFO_8(clk, rst_n, wen, ren, din, dout, error);
input clk;
input rst_n;
input wen, ren;
input [8-1:0] din;
output [8-1:0] dout;
output error;

reg [7:0] dontcare;
reg [7:0] dout;
reg error, full;
reg [7:0] queue [7:0];
reg [2:0] write_pointer = 0, read_pointer = 0;

always @(posedge clk) begin
    if(!rst_n) begin
        dout <= 8'b00000000;
        error <= 1'b0;
        write_pointer <= 0;
        read_pointer <= 0;
        full <= 0;
    end
    else if(ren) begin
        if(write_pointer == read_pointer && full == 0) begin
            error <= 1'b1;
            dout <= dontcare;
        end
        else begin
            dout <= queue[read_pointer];
            read_pointer <= read_pointer + 1;
            error <= 1'b0;
            full <= 1'b0;
        end
    end
    else if(wen) begin
        if(full) begin
            error <= 1'b1;
            dout <= dontcare;
        end
        else begin
            queue[write_pointer] <= din;
            write_pointer <= write_pointer + 1;
            dout <= dontcare;
            error <= 1'b0;
            if(write_pointer + 1 == read_pointer || (write_pointer == 7 && read_pointer == 0)) begin
                full <= 1'b1;
            end
        end
    end
    else begin
        error <= 1'b0;
        dout <= dontcare;
    end
end
endmodule
