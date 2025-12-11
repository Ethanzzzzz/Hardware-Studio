`timescale 1ns/1ps

module Round_Robin_FIFO_Arbiter(clk, rst_n, wen, a, b, c, d, dout, valid);
input clk;
input rst_n;
input [4-1:0] wen;
input [8-1:0] a, b, c, d;
output reg [8-1:0] dout;
output reg valid;

wire [7:0] da, db, dc, dd;
reg [3:0] ren;
wire [3:0] error;
reg [2:0] fifo_output;
reg [1:0] cnt;

always @(*) begin
    if(valid) begin
        if(fifo_output == 3'b000) dout <= da;
        else if(fifo_output == 3'b001) dout <= db;
        else if(fifo_output == 3'b010) dout <= dc;
        else if(fifo_output == 3'b011) dout <= dd;
    end
    else dout <= 8'b00000000;
end

always @(posedge clk) begin
    if(!rst_n) begin
        cnt <= 0;
        fifo_output <= 3'b100;
    end
    else begin
        cnt <= cnt + 1;
        fifo_output <= {1'b0, cnt};
    end
end

always @(*) begin
    ren[0] = cnt == 2'b00 && !wen[0];
    ren[1] = cnt == 2'b01 && !wen[1];
    ren[2] = cnt == 2'b10 && !wen[2];
    ren[3] = cnt == 2'b11 && !wen[3];
end

always @(error, fifo_output) begin
    if(fifo_output == 3'b100) valid <= 1'b0;
    else if(wen[fifo_output] || error[fifo_output]) valid <= 1'b0;
    else valid <= 1'b1;
end

FIFO_8 fa(clk, rst_n, wen[0], ren[0], a, da, error[0]);
FIFO_8 fb(clk, rst_n, wen[1], ren[1], b, db, error[1]);
FIFO_8 fc(clk, rst_n, wen[2], ren[2], c, dc, error[2]);
FIFO_8 fd(clk, rst_n, wen[3], ren[3], d, dd, error[3]);
endmodule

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