module Debounce(in, in_debounced, clk);
input in;
input clk;
output in_debounced;

reg [3:0] dff;

always @(posedge clk)
begin
    dff[3:1] <= dff[2:0];
    dff[0] <= in;
end

assign in_debounced = ((dff == 4'b1111) ? 1'b1 : 1'b0);

endmodule