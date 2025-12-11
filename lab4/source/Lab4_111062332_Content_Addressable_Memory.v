`timescale 1ns/1ps

module Content_Addressable_Memory(clk, wen, ren, din, addr, dout, hit);
input clk;
input wen, ren;
input [7:0] din;
input [3:0] addr;
output [3:0] dout;
output hit;

reg [7:0] CAM [15:0];
reg [3:0] dout, read_value; // read_value saves the addr contains din at all time
reg hit;

always @(posedge clk) begin
    if(ren) begin
        if(read_value != 4'b0000 || (read_value == 4'b0000 && CAM[4'b0000] == din)) begin
            dout <= read_value;
            hit <= 1'b1;
        end
        else begin
            dout <=4'b0000;
            hit <= 1'b0;
        end
    end
    else if(wen) begin
        CAM[addr] <= din;
        dout <= 4'b0000;
        hit <= 1'b0;
    end
    else begin
        dout <= 4'b0000;
        hit <= 1'b0;
    end
end

always @(*) begin
    if(CAM[4'b1111] == din) read_value = 4'b1111;
    else if(CAM[4'b1110] == din) read_value = 4'b1110;
    else if(CAM[4'b1101] == din) read_value = 4'b1101;
    else if(CAM[4'b1100] == din) read_value = 4'b1100;
    else if(CAM[4'b1011] == din) read_value = 4'b1011;
    else if(CAM[4'b1010] == din) read_value = 4'b1010;
    else if(CAM[4'b1001] == din) read_value = 4'b1001;
    else if(CAM[4'b1000] == din) read_value = 4'b1000;
    else if(CAM[4'b0111] == din) read_value = 4'b0111;
    else if(CAM[4'b0110] == din) read_value = 4'b0110;
    else if(CAM[4'b0101] == din) read_value = 4'b0101;
    else if(CAM[4'b0100] == din) read_value = 4'b0100;
    else if(CAM[4'b0011] == din) read_value = 4'b0011;
    else if(CAM[4'b0010] == din) read_value = 4'b0010;
    else if(CAM[4'b0001] == din) read_value = 4'b0001;
    else if(CAM[4'b0000] == din) read_value = 4'b0000;
    else read_value = 4'b0000;
end

endmodule
