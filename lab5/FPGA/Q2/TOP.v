`timescale 1ns/1ps

module TOP(clk, rst, PS2_DATA, PS2_CLK, left, center, right, top, bottom, an, led, seg);
input rst, left, center, right, top, bottom;
inout PS2_DATA, PS2_CLK;
output [3:0] an;
output [3:0] led;
output [6:0] seg;


wire rst_de, rst_one;
wire left_de, left_one;
wire right_de, right_one;
wire center_de, center_one;
wire bottom_de, bottom_one;
wire [6:0] money;

//clk
reg clk_one_sec;
reg [20:0] sec_counter;

Debounce de_rst(rst, rst_de, clk_mod);
OnePulse one_rst(rst_de, rst_one, clk_mod);

Debounce de_left(left, left_de, clk_mod);
OnePulse one_left(left_de, left_one, clk_mod);

Debounce de_right(right, right_de, clk_mod);
OnePulse one_right(right_de, right_one, clk_mod);

Debounce de_center(center, center_de, clk_mod);
OnePulse one_center(center_de, center_one, clk_mod);

Debounce de_bottom(bottom, bottom_de, clk_mod);
OnePulse one_bottom(bottom_de, bottom_one, clk_mod);

VendingMachine vm (
    .left(left_one), 
    .center(center_one), 
    .right(right_one),
    .bottom(bottom_one), 
    .clk(clk), 
    .clk_one_sec(clk_one_sec),
    .rst(rst_one),
    .drink(led), 
    .money(money)
);

SevenSegment seven_seg (
    .display(display),
    .an(an),
    .money(money),
    .rst(rst_one),
    .clk(clk)
);

always @(posedge clk) begin
    if(rst) begin
        sec_counter <= 1'b0;
        clk_one_sec <=1'b0;
    end
    else if(sec_counter==100000000) begin
        sec_counter <= 1'b0;
        clk_one_sec <= 1'b1;
    end
    else begin
        sec_counter <= sec_counter + 1'b1;
        clk_one_sec <= 1'b0;
    end
end

endmodule