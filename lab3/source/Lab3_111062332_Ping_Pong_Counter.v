`timescale 1ns/1ps

module Ping_Pong_Counter (clk, rst_n, enable, direction, out);
input clk, rst_n;
input enable;
output reg direction;
output reg [4-1:0] out;

always @(posedge clk) begin
    if(!rst_n) begin
        out <= 4'b0000;
        direction <= 1'b1;
    end
    else if(enable) begin
        if(direction) begin
            if(out == 4'b1111) begin
                out <= 4'b1110;
                direction <= 1'b0;
            end
            else begin
                out <= out + 1;
                direction <= direction;
            end
        end
        else begin
            if(out == 4'b0000) begin
                out <= 4'b0001;
                direction <= 1'b1;
            end
            else begin
                out <= out - 1;
                direction <= direction;
            end
        end
    end
end

endmodule
