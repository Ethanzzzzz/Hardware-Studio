`timescale 1ns/1ps

module Built_In_Self_Test(clk, d_clk, reset, scan_en, LSFR_reset_value, SDFF_Q, AN, display);
input clk, d_clk;
input reset;
input scan_en;
input [7:0] LSFR_reset_value;
output reg [3:0] AN;
output reg [6:0] display;
output [7:0] SDFF_Q;
wire scan_in, scan_out;
wire debounced_d_clk, one_pulse_d_clk, debounced_reset, one_pulse_reset;
wire clk_div;
integer cnt = 0;
reg [6:0] DIGIT [15:0];
reg [6:0] SCAN_IN, A, B, SCAN_OUT;
// clk divider
always @(posedge clk) begin
    if(cnt == 400000) cnt <= 0;
    else cnt <= cnt + 1;
end
assign clk_div = (cnt == 0) ? 1'b1 : 1'b0;
// debounce and onepulse
debounce db1(d_clk, clk, debounced_d_clk);
debounce db2(reset, clk, debounced_reset);
onepulse op1(debounced_d_clk, clk, one_pulse_d_clk);
onepulse op2(debounced_reset, clk, one_pulse_reset);
// inside modules instantiation
Many_To_One_LFSR mtol(clk, one_pulse_d_clk, one_pulse_reset, LSFR_reset_value, scan_in);
Scan_Chain_Design scd(clk, one_pulse_d_clk, one_pulse_reset, scan_in, scan_en, scan_out, SDFF_Q);
// fpga inplementation
always @(*) begin
    case(cnt)
        0: AN = 4'b1110;
        100000: AN = 4'b1101;
        200000: AN = 4'b1011;
        300000: AN = 4'b0111;
    endcase
end
always @(*) begin
    case(AN)
        4'b1110: display = SCAN_OUT;
        4'b1101: display = B;
        4'b1011: display = A;
        4'b0111: display = SCAN_IN;
    endcase
end
always @(posedge clk_div) begin
    SCAN_IN <= DIGIT[{3'b0, scan_in}];
    A <= DIGIT[SDFF_Q[7:4]];
    B <= DIGIT[SDFF_Q[3:0]];
    SCAN_OUT <= DIGIT[{3'b0, scan_out}];
end
always @(*) begin
    DIGIT[4'd0] = 7'b100_0000;
    DIGIT[4'd1] = 7'b111_1001;
    DIGIT[4'd2] = 7'b010_0100;
    DIGIT[4'd3] = 7'b011_0000;
    DIGIT[4'd4] = 7'b001_1001;
    DIGIT[4'd5] = 7'b001_0010;
    DIGIT[4'd6] = 7'b000_0010;
    DIGIT[4'd7] = 7'b111_1000;
    DIGIT[4'd8] = 7'b000_0000;
    DIGIT[4'd9] = 7'b001_0000;
    DIGIT[4'd10] = 7'b000_1000;
    DIGIT[4'd11] = 7'b000_0011;
    DIGIT[4'd12] = 7'b100_0110;
    DIGIT[4'd13] = 7'b010_0001;
    DIGIT[4'd14] = 7'b000_0110;
    DIGIT[4'd15] = 7'b000_1110;
end
endmodule

module debounce(in, clk, out);
input in, clk;
output out;
reg [3:0] DFF;
always @(posedge clk) begin
    DFF[3:1] <= DFF[2:0];
    DFF[0] <= in;
end
assign out = (DFF == 4'b1111) ? 1'b1 : 1'b0;
endmodule


module onepulse(debounced, clk, one_pulse);
input debounced, clk;
output reg one_pulse;
reg debounced_delay;

always @(posedge clk) begin
    one_pulse <= debounced & (!debounced_delay);
    debounced_delay <= debounced;
end
endmodule


module Scan_Chain_Design(clk, d_clk, reset, scan_in, scan_en, scan_out, SDFF_Q);
input clk, d_clk;
input reset;
input scan_in;
input scan_en;
output scan_out;
output [7:0] SDFF_Q;

wire [3:0] a, b;
wire [7:0] p;

assign p = a * b;
assign scan_out = b[0];
assign SDFF_Q = {a[3:0], b[3:0]};

SDFF s7(clk, d_clk, reset, scan_en, scan_in, p[7], a[3]);
SDFF s6(clk, d_clk, reset, scan_en, a[3], p[6], a[2]);
SDFF s5(clk, d_clk, reset, scan_en, a[2], p[5], a[1]);
SDFF s4(clk, d_clk, reset, scan_en, a[1], p[4], a[0]);
SDFF s3(clk, d_clk, reset, scan_en, a[0], p[3], b[3]);
SDFF s2(clk, d_clk, reset, scan_en, b[3], p[2], b[2]);
SDFF s1(clk, d_clk, reset, scan_en, b[2], p[1], b[1]);
SDFF s0(clk, d_clk, reset, scan_en, b[1], p[0], b[0]);
endmodule

module SDFF(clk, d_clk, reset, scan_en, scan_in, data, out);
input clk, d_clk, reset, scan_en, scan_in, data;
output reg out;

always @(posedge clk) begin
    if(reset) out <= 1'b0;
    else if(d_clk) begin
        if(scan_en) out <= scan_in;
        else out <= data;
    end
    else out <= out;
end
endmodule

module Many_To_One_LFSR(clk, d_clk, reset, in, out);
input clk, d_clk;
input reset;
input [7:0] in;
output out;

reg [7:0] DFF;
wire temp1, temp2, temp3;

assign temp1 = temp2 ^ temp3;
assign temp2 = DFF[1] ^ DFF[2];
assign temp3 = DFF[3] ^ DFF[7];
assign out = DFF[7];

always @(posedge clk) begin
    if(reset) begin
        DFF[7:0] <= in;
    end
    else if(d_clk) begin
        DFF[7:1] <= DFF[6:0];
        DFF[0] <= temp1;
    end
    else DFF <= DFF;
end

endmodule

