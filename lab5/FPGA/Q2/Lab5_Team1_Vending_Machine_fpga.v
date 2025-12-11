`timescale 1ns/1ps

// TOP Module
module TOP(clk, rst, PS2_DATA, PS2_CLK, left, center, right, bottom, an, led, seg);
input clk, rst, left, center, right, bottom;
inout PS2_DATA, PS2_CLK;
output [3:0] an;
output [3:0] led;
output [6:0] seg;

wire rst_de, rst_one;
wire left_de, left_one;
wire center_de, center_one;
wire right_de, right_one;
wire bottom_de, bottom_one;
wire [3:0] buy_drink, can_buy;
wire [7:0] money;
wire returning_money;

parameter [8:0] KEYCODE_A = 9'b0_0001_1100; // A => 1C
parameter [8:0] KEYCODE_S = 9'b0_0001_1011; // S => 1B
parameter [8:0] KEYCODE_D = 9'b0_0010_0011; // D => 23
parameter [8:0] KEYCODE_F = 9'b0_0010_1011; // F => 2B
wire [511:0] key_down;
wire [8:0] last_change;
wire been_ready;

KeyboardDecoder key_de (
    .key_down(key_down),
    .last_change(last_change),
    .key_valid(been_ready),
    .PS2_DATA(PS2_DATA),
    .PS2_CLK(PS2_CLK),
    .rst(rst),
    .clk(clk)
);

Debounce de_rst(rst, rst_de, clk);
OnePulse one_rst(rst_de, rst_one, clk);

Debounce de_left(left, left_de, clk);
OnePulse one_left(left_de, left_one, clk);

Debounce de_center(center, center_de, clk);
OnePulse one_center(center_de, center_one, clk);

Debounce de_right(right, right_de, clk);
OnePulse one_right(right_de, right_one, clk);

Debounce de_bottom(bottom, bottom_de, clk);
OnePulse one_bottom(bottom_de, bottom_one, clk);

OnePulse one_a(key_down[KEYCODE_A], buy_drink[3], clk);
OnePulse one_s(key_down[KEYCODE_S], buy_drink[2], clk);
OnePulse one_d(key_down[KEYCODE_D], buy_drink[1], clk);
OnePulse one_f(key_down[KEYCODE_F], buy_drink[0], clk);

VendingMachine vm (
    .clk(clk), 
    .left(left_one), 
    .center(center_one), 
    .right(right_one),
    .bottom(bottom_one), 
    .rst(rst_one),
    .buy_drink(buy_drink),
    .can_buy(can_buy),
    .returning_money(returning_money),
    .money(money)
);

SevenSegment seven_seg (
    .display(seg),
    .an(an),
    .money(money),
    .rst(rst_one),
    .clk(clk)
);

assign led = (returning_money) ? 4'b0000 : can_buy;

endmodule

// Seven Segment Display
module SevenSegment(
    output reg [6:0] display,
    output reg [3:0] an,
    input wire [7:0] money,
    input wire rst,
    input wire clk
    );

    reg [6:0] DIGIT [9:0];
    reg [6:0] hundred, ten, one;
    reg [19:0] cnt;
    wire clk_div;

    assign clk_div = (cnt == 20'd0) ? 1'b1 : 1'b0;

    always @(posedge clk) begin
        if(rst) cnt <= 20'd0;
        else if(cnt == 20'd100000 - 20'd1) cnt <= 20'd0;
        else cnt <= cnt + 20'd1;
    end

    always @(posedge clk_div) begin
        if(rst) an <= 4'b1110;
        else if(an == 4'b1110) an <= 4'b1101;
        else if(an == 4'b1101) an <= 4'b1011;
        else an <= 4'b1110;
    end

    always @(*) begin
        if(money == 8'd100) begin
            hundred = DIGIT[1];
            ten = DIGIT[0];
            one = DIGIT[0];
        end
        else begin
            hundred = 7'b111_1111;
            case(money)
                8'd5: begin
                    ten = 7'b111_1111;
                    money = DIGIT[5];
                end
                8'd10: begin
                    ten = DIGIT[1];
                    money = DIGIT[0];
                end
                8'd15: begin
                    ten = DIGIT[1];
                    money = DIGIT[5];
                end
                8'd20: begin
                    ten = DIGIT[2];
                    money = DIGIT[0];
                end
                8'd25: begin
                    ten = DIGIT[2];
                    money = DIGIT[5];
                end
                8'd30: begin
                    ten = DIGIT[3];
                    money = DIGIT[0];
                end
                8'd35: begin
                    ten = DIGIT[3];
                    money = DIGIT[5];
                end
                8'd40: begin
                    ten = DIGIT[4];
                    money = DIGIT[0];
                end
                8'd45: begin
                    ten = DIGIT[4];
                    money = DIGIT[5];
                end
                8'd50: begin
                    ten = DIGIT[5];
                    money = DIGIT[0];
                end
                8'd55: begin
                    ten = DIGIT[5];
                    money = DIGIT[5];
                end
                8'd60: begin
                    ten = DIGIT[6];
                    money = DIGIT[0];
                end
                8'd65: begin
                    ten = DIGIT[6];
                    money = DIGIT[5];
                end
                8'd70: begin
                    ten = DIGIT[7];
                    money = DIGIT[0];
                end
                8'd75: begin
                    ten = DIGIT[7];
                    money = DIGIT[5];
                end
                8'd80: begin
                    ten = DIGIT[8];
                    money = DIGIT[0];
                end
                8'd85: begin
                    ten = DIGIT[8];
                    money = DIGIT[5];
                end
                8'd90: begin
                    ten = DIGIT[9];
                    money = DIGIT[0];
                end
                8'd95: begin
                    ten = DIGIT[9];
                    money = DIGIT[5];
                end
                default: begin
                    ten = 7'b111_1111;
                    money = DIGIT[0];
                end
            endcase
        end
    end

    always @(*) begin
        case(an)
            4'b1110: display = one;
            4'b1101: display = ten;
            4'b1011: display = hundred;
            default: display = 7'b111_1111;
        endcase
    end
    
    always @(*) begin
        DIGIT[0] = 7'b100_0000;	//0000
        DIGIT[1] = 7'b111_1001; //0001                                                
        DIGIT[2] = 7'b010_0100; //0010                                                
        DIGIT[3] = 7'b011_0000; //0011                                             
        DIGIT[4] = 7'b001_1001; //0100                                               
        DIGIT[5] = 7'b001_0010; //0101                                               
        DIGIT[6] = 7'b000_0010; //0110
        DIGIT[7] = 7'b111_1000; //0111
        DIGIT[8] = 7'b000_0000; //1000
        DIGIT[9] = 7'b001_0000;	//1001
    end
    
endmodule


// Vending Machine
module VendingMachine(clk, left, center, right, bottom, rst, buy_drink, can_buy, returning_money, money);
input clk, left, center, right, bottom, rst;
input [3:0] buy_drink;
output [3:0] can_buy;
output reg returning_money;
output reg [7:0] money;

reg clk_one_sec, start;
reg [31:0] sec_counter;

always @(posedge clk) begin
    if(start) sec_counter <= 32'd0;
    else if(sec_counter == 32'd100000000 - 32'd1) sec_counter <= 32'd0;
    else sec_counter <= sec_counter + 32'd1;
end

always @(posedge clk) begin
    if(start) clk_one_sec <= 1'b0;
    else if(sec_counter == 32'd100000000 - 32'd1) clk_one_sec <= 1'b1;
    else clk_one_sec <= 1'b0;
end

assign can_buy = {money >= 80, money >= 30, money >= 25, money >= 20};

always @(posedge clk) begin
    if(rst) money <= 0;
    else if(returning_money && clk_one_sec) money <= (money > 8'd5) ? money - 8'd5 : 8'd0;
    else if(left) money <= (money + 8'd5 >= 8'd100) ? 8'd100 : money + 8'd5;
    else if(center) money <= (money + 8'd10 >= 8'd100) ? 8'd100 : money + 8'd10;
    else if(right) money <= (money + 8'd50 >= 8'd100) ? 8'd100 : money + 8'd50;
    else if(buy_drink[3] && can_buy[3]) money <= money - 8'd80; 
    else if(buy_drink[2] && can_buy[2]) money <= money - 8'd30;
    else if(buy_drink[1] && can_buy[1]) money <= money - 8'd25;
    else if(buy_drink[0] && can_buy[0]) money <= money - 8'd20;
    else money <= money;
end

always @(posedge clk) begin
    if(bottom && money) start <= 1;
    else if(buy_drink[3] && can_buy[3] && (money > 8'd80)) start <= 1;
    else if(buy_drink[2] && can_buy[2] && (money > 8'd30)) start <= 1;
    else if(buy_drink[1] && can_buy[1] && (money > 8'd25)) start <= 1;
    else if(buy_drink[0] && can_buy[0] && (money > 8'd20)) start <= 1;   
    else start <= 0;
end

always @(posedge clk) begin
    if(returning_money) begin
        if(clk_one_sec) returning_money <= (money > 8'd5) ? 1 : 0;
        else returning_money <= returning_money;
    end
    else if(bottom && money) returning_money <= 1;
    else if(buy_drink[3] && can_buy[3] && (money > 8'd80)) returning_money <= 1;
    else if(buy_drink[2] && can_buy[2] && (money > 8'd30)) returning_money <= 1;
    else if(buy_drink[1] && can_buy[1] && (money > 8'd25)) returning_money <= 1;
    else if(buy_drink[0] && can_buy[0] && (money > 8'd20)) returning_money <= 1;   
    else returning_money <= 0;
end

endmodule


// OnePulse circuit
module OnePulse(in_debounced, in_one_pulse, clk);
input in_debounced, clk;
output in_one_pulse;

reg in_one_pulse;
reg in_debounced_delay;

always @(posedge clk)
begin
    in_one_pulse <= in_debounced & (!in_debounced_delay);
    in_debounced_delay <= in_debounced;
end

endmodule


// Debounce circuit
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


// Keyboard Decoder
module KeyboardDecoder(
    output reg [511:0] key_down,
    output wire [8:0] last_change,
    output reg key_valid,
    inout wire PS2_DATA,
    inout wire PS2_CLK,
    input wire rst,
    input wire clk
    );
    
    parameter [1:0] INIT			= 2'b00;
    parameter [1:0] WAIT_FOR_SIGNAL = 2'b01;
    parameter [1:0] GET_SIGNAL_DOWN = 2'b10;
    parameter [1:0] WAIT_RELEASE    = 2'b11;
    
    parameter [7:0] IS_INIT			= 8'hAA;
    parameter [7:0] IS_EXTEND		= 8'hE0;
    parameter [7:0] IS_BREAK		= 8'hF0;
    
    reg [9:0] key, next_key;		// key = {been_extend, been_break, key_in}
    reg [1:0] state, next_state;
    reg been_ready, been_extend, been_break;
    reg next_been_ready, next_been_extend, next_been_break;
    
    wire [7:0] key_in;
    wire is_extend;
    wire is_break;
    wire valid;
    wire err;
    
    wire [511:0] key_decode = 1 << last_change;
    assign last_change = {key[9], key[7:0]};
    
    KeyboardCtrl_0 inst (
        .key_in(key_in),
        .is_extend(is_extend),
        .is_break(is_break),
        .valid(valid),
        .err(err),
        .PS2_DATA(PS2_DATA),
        .PS2_CLK(PS2_CLK),
        .rst(rst),
        .clk(clk)
    );
    
    OnePulse op (
        .in_one_pulse(pulse_been_ready),
        .in_debounced(been_ready),
        .clk(clk)
    );
    
    always @ (posedge clk, posedge rst) begin
        if (rst) begin
            state <= INIT;
            been_ready  <= 1'b0;
            been_extend <= 1'b0;
            been_break  <= 1'b0;
            key <= 10'b0_0_0000_0000;
        end else begin
            state <= next_state;
            been_ready  <= next_been_ready;
            been_extend <= next_been_extend;
            been_break  <= next_been_break;
            key <= next_key;
        end
    end
    
    always @ (*) begin
        case (state)
            INIT:            next_state = (key_in == IS_INIT) ? WAIT_FOR_SIGNAL : INIT;
            WAIT_FOR_SIGNAL: next_state = (valid == 1'b0) ? WAIT_FOR_SIGNAL : GET_SIGNAL_DOWN;
            GET_SIGNAL_DOWN: next_state = WAIT_RELEASE;
            WAIT_RELEASE:    next_state = (valid == 1'b1) ? WAIT_RELEASE : WAIT_FOR_SIGNAL;
            default:         next_state = INIT;
        endcase
    end
    always @ (*) begin
        next_been_ready = been_ready;
        case (state)
            INIT:            next_been_ready = (key_in == IS_INIT) ? 1'b0 : next_been_ready;
            WAIT_FOR_SIGNAL: next_been_ready = (valid == 1'b0) ? 1'b0 : next_been_ready;
            GET_SIGNAL_DOWN: next_been_ready = 1'b1;
            WAIT_RELEASE:    next_been_ready = next_been_ready;
            default:         next_been_ready = 1'b0;
        endcase
    end
    always @ (*) begin
        next_been_extend = (is_extend) ? 1'b1 : been_extend;
        case (state)
            INIT:            next_been_extend = (key_in == IS_INIT) ? 1'b0 : next_been_extend;
            WAIT_FOR_SIGNAL: next_been_extend = next_been_extend;
            GET_SIGNAL_DOWN: next_been_extend = next_been_extend;
            WAIT_RELEASE:    next_been_extend = (valid == 1'b1) ? next_been_extend : 1'b0;
            default:         next_been_extend = 1'b0;
        endcase
    end
    always @ (*) begin
        next_been_break = (is_break) ? 1'b1 : been_break;
        case (state)
            INIT:            next_been_break = (key_in == IS_INIT) ? 1'b0 : next_been_break;
            WAIT_FOR_SIGNAL: next_been_break = next_been_break;
            GET_SIGNAL_DOWN: next_been_break = next_been_break;
            WAIT_RELEASE:    next_been_break = (valid == 1'b1) ? next_been_break : 1'b0;
            default:         next_been_break = 1'b0;
        endcase
    end
    always @ (*) begin
        next_key = key;
        case (state)
            INIT:            next_key = (key_in == IS_INIT) ? 10'b0_0_0000_0000 : next_key;
            WAIT_FOR_SIGNAL: next_key = next_key;
            GET_SIGNAL_DOWN: next_key = {been_extend, been_break, key_in};
            WAIT_RELEASE:    next_key = next_key;
            default:         next_key = 10'b0_0_0000_0000;
        endcase
    end

    always @ (posedge clk, posedge rst) begin
        if (rst) begin
            key_valid <= 1'b0;
            key_down <= 511'b0;
        end else if (key_decode[last_change] && pulse_been_ready) begin
            key_valid <= 1'b1;
            if (key[8] == 0) begin
                key_down <= key_down | key_decode;
            end else begin
                key_down <= key_down & (~key_decode);
            end
        end else begin
            key_valid <= 1'b0;
            key_down <= key_down;
        end
    end

endmodule
