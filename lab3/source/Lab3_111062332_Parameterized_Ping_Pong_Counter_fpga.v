`timescale 1ns/1ps

module onepulse(debounced, clk, one_pulse);
input debounced, clk;
output reg one_pulse;
reg debounced_delay;

always @(posedge clk) begin
    one_pulse <= debounced & (!debounced_delay);
    debounced_delay <= debounced;
end
endmodule

module Parameterized_Ping_Pong_Counter (clk, reset, enable, flip, max, min, segment_out, AN);
input clk, reset;
input enable;
input flip;
input [4-1:0] max;
input [4-1:0] min;
output reg [6:0] segment_out;
output reg [3:0] AN;

reg [3:0] out, next_out;
reg direction, next_direction;
integer i = 0, j = 0;
reg [6:0] direction_l, direction_r, out_l, out_r;
reg [3:0] DFF1, DFF2;
wire debounced_reset, one_pulse_reset, debounced_flip, one_pulse_flip;
reg clk_div;
parameter div_const = 10 ** 5;

// clk divider

always @(posedge clk) begin
    if(i == 4 * div_const) i <= 0;
    else i <= i + 1;
end

always @(posedge clk_div) begin
    if(j == 100) j <= 0;
    else j <= j + 1;
end

always @(*) begin
    if(i == 0) clk_div = 1'b1;
    else clk_div = 1'd0;
end

// debounce

always @(posedge clk_div) begin
    DFF1[3:1] <= DFF1[2:0];
    DFF1[0] <= reset;
    DFF2[3:1] <= DFF2[2:0];
    DFF2[0] <= flip;
end

assign debounced_reset = (DFF1 == 4'b1111) ? 1'b1 : 1'b0;
assign debounced_flip = (DFF2 == 4'b1111) ? 1'b1 : 1'b0;

// one pulse

onepulse o1(debounced_reset, clk_div, one_pulse_reset);
onepulse o2(debounced_flip, clk_div, one_pulse_flip);

// counter

always @(posedge clk_div) begin
    if(one_pulse_reset) begin
        out <= min;
        direction <= 1'b1;
    end
    else if(j == 0 && enable && max > min && !(out == min && min == max) && out <= max && out >= min) begin
        if(out == max) begin
            out = out - 1;
            direction = 1'b0;
        end
        else if(out == min) begin
            out = out + 1;
            direction = 1'b1;
        end
        else if(one_pulse_flip) begin
            out <= (direction) ? out - 1 : out + 1;
            direction = !direction;
        end
        
        else begin
            out <= (direction) ? out + 1 : out - 1;
        end
    end
    else begin
        direction <= direction;
        out <= out;
    end
end

// fpga

always @(*) begin
    case(i)
        0: AN = 4'b1110;
        1 * div_const: AN = 4'b1101;
        2 * div_const: AN = 4'b1011;
        3 * div_const: AN = 4'b0111;
    endcase
end

always @(posedge clk_div) begin
    if(direction) begin
        direction_l = 7'b101_1100;
        direction_r = 7'b101_1100;
    end
    else begin
        direction_l = 7'b110_0011;
        direction_r = 7'b110_0011;
    end
end

always @(posedge clk_div) begin
    case(out)
        4'd0: begin
            out_l = 7'b100_0000;
            out_r = 7'b100_0000;
        end
        4'd1: begin
            out_l = 7'b100_0000;
            out_r = 7'b111_1001;
        end
        4'd2: begin
            out_l = 7'b100_0000;
            out_r = 7'b010_0100;
        end
        4'd3: begin
            out_l = 7'b100_0000;
            out_r = 7'b011_0000;
        end
        4'd4: begin
            out_l = 7'b100_0000;
            out_r = 7'b001_1001;
        end
        4'd5: begin
            out_l = 7'b100_0000;
            out_r = 7'b001_0010;
        end
        4'd6: begin
            out_l = 7'b100_0000;
            out_r = 7'b000_0010;
        end
        4'd7: begin
            out_l = 7'b100_0000;
            out_r = 7'b111_1000;
        end
        4'd8: begin
            out_l = 7'b100_0000;
            out_r = 7'b000_0000;
        end
        4'd9: begin
            out_l = 7'b100_0000;
            out_r = 7'b001_0000;
        end
        4'd10: begin
            out_l = 7'b111_1001;
            out_r = 7'b100_0000;
        end
        4'd11: begin
            out_l = 7'b111_1001;
            out_r = 7'b111_1001;
        end
        4'd12: begin
            out_l = 7'b111_1001;
            out_r = 7'b010_0100;
        end
        4'd13: begin
            out_l = 7'b111_1001;
            out_r = 7'b011_0000;
        end
        4'd14: begin
            out_l = 7'b111_1001;
            out_r = 7'b001_1001;
        end
        4'd15: begin
            out_l = 7'b111_1001;
            out_r = 7'b001_0010;
        end
    endcase
end

always @(*) begin
    case(AN)
        4'b1110: segment_out = direction_r;
        4'b1101: segment_out = direction_l;
        4'b1011: segment_out = out_r;
        4'b0111: segment_out = out_l;
    endcase
end

endmodule