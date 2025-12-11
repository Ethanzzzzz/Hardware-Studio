`timescale 1ns/1ps

module Many_To_One_LFSR(clk, rst_n, out);
input clk;
input rst_n;
output [8-1:0] out;

reg [7:0] DFF;
wire temp1, temp2, temp3;

assign temp1 = temp2 ^ temp3;
assign temp2 = DFF[1] ^ DFF[2];
assign temp3 = DFF[3] ^ DFF[7];
assign out = DFF;

always @(posedge clk) begin
    if(!rst_n) begin
        DFF[7:0] <= 8'b10111101;
    end
    else begin
        DFF[7:1] <= DFF[6:0];
        DFF[0] <= temp1;
    end
end

endmodule