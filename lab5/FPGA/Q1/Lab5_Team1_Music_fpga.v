`timescale 1ns/1ps


module for_fpga(clk,PS2_CLK,PS2_DATA,pmod_1,pmod_2,pmod_4);//haven't add keyboard input yet
input clk;
inout PS2_CLK,PS2_DATA;
output pmod_1,pmod_2,pmod_4;

wire [31:0] freq;
assign pmod_2 = 1'd1;	//no gain(6dB)
assign pmod_4 = 1'd1;	//turn-on

reg [20:0]one_sec_counter;
reg [20:0]half_sec_counter;
reg clk_one_sec;
reg clk_half_sec;
reg cur_time_state=0;
reg cur_audio_state=0;
reg [5:0]tone=6'd1;

wire w,s,r,enter;
reg rst;

parameter [8:0] KEYCODE_W = 9'b0_0001_1101; // W => 1D
parameter [8:0] KEYCODE_S = 9'b0_0001_1011; // S => 1B
parameter [8:0] KEYCODE_R = 9'b0_0010_1101; // R => 2D
parameter [8:0] KEYCODE_ENTER = 9'b0_0101_1010; // ENTER => 5A


wire [511:0] key_down;
wire [8:0] last_change;
wire been_ready;
//time state
parameter stage_full=1'b0;
parameter stage_half=1'b1;
//up or down state
parameter stage_ascend=1'b0;
parameter stage_descend=1'b1;

OnePulse one_a(key_down[KEYCODE_W], w, clk);
OnePulse one_s(key_down[KEYCODE_S], s, clk);
OnePulse one_d(key_down[KEYCODE_R], r, clk);
OnePulse one_f(key_down[KEYCODE_ENTER], enter, clk);


KeyboardDecoder key_de (
    .key_down(key_down),
    .last_change(last_change),
    .key_valid(been_ready),
    .PS2_DATA(PS2_DATA),
    .PS2_CLK(PS2_CLK),
    .rst(rst),//solve by controlling rst signal by rst_start_counter
    .clk(clk)
);

Decoder decoder00 (
	.tone(tone),
	.freq(freq)
);

PWM_gen pwm_0 ( 
	.clk(clk), 
	.rst(rst), 
	.freq(freq),
	.duty(10'd512), 
	.PWM(pmod_1)
);

//clk divider generator
always@(posedge clk)
begin
	//one
	if(w || s || r || enter)//keyboard input
	begin
		one_sec_counter<=1'b0;
		clk_one_sec<=1'b0;
	end
	else if(one_sec_counter==100000000)
    begin
        one_sec_counter<=1'b0;
        clk_one_sec<=1'b1;
    end
    else
    begin
        one_sec_counter<=one_sec_counter+1'b1;
        clk_one_sec<=1'b0;
    end

	//half
	if(w || s || r || enter)//keyboard input
	begin
		half_sec_counter<=1'b0;
		clk_half_sec<=1'b0;
	end
    else if(half_sec_counter==50000000)
    begin
        half_sec_counter<=1'b0;
        clk_half_sec<=1'b1;
    end
    else
    begin
        half_sec_counter<=half_sec_counter+1'b1;
        clk_half_sec<=1'b0;
    end

end

reg [17:0]rst_start_counter=18'b0;

always@(posedge clk)
begin
	if(rst_start_counter<=100000)
    begin
        rst_start_counter<=rst_start_counter+1'b1;
        rst<=1'b0;
    end
    else rst<=1'b1;

    if(enter)//enter
	begin
		tone<=6'd1;
		cur_audio_state<=stage_ascend;
		cur_time_state<=stage_full;
	end
	else
	begin
		if(r)//r is pressed
		begin
			cur_time_state<=!cur_time_state;
		end
		else if(w)//w is pressed
		begin
			cur_audio_state<=stage_ascend;
		end
		else if(s)//s is pressed
		begin
			cur_audio_state<=stage_descend;
		end


		//time handle
		if(cur_time_state==stage_half)
		begin
			if(clk_half_sec)
			begin
				if(cur_audio_state==stage_ascend)
				begin
					if(tone!=6'd40)tone<=tone+1'b1;
				end
				else if(cur_audio_state==stage_descend)
				begin
					if(tone!=6'd1)tone<=tone-1'b1;
				end
			end
			
		end
		else if(cur_time_state==stage_full)
		begin
			if(clk_one_sec)
			begin
				if(cur_audio_state==stage_ascend)
				begin
					if(tone!=6'd40)tone<=tone+1'b1;
				end
				else if(cur_audio_state==stage_descend)
				begin
					if(tone!=6'd1)tone<=tone-1'b1;
				end
			end
		end
	end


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


module Decoder (
	input [5:0] tone,
	output reg [31:0] freq 
);

always @(*) begin
	case (tone)
		6'd1: freq = 32'd262;	//Do-m
		6'd2: freq = 32'd294;	//Re-m
		6'd3: freq = 32'd330;	//Mi-m
		6'd4: freq = 32'd349;	//Fa-m
		6'd5: freq = 32'd392;	//Sol-m
		6'd6: freq = 32'd440;	//La-m
		6'd7: freq = 32'd494;	//Si-m

		6'd8: freq = 32'd262 << 1;	//Do-h
		6'd9: freq = 32'd294 << 1;
		6'd10: freq = 32'd330 << 1;
		6'd11: freq = 32'd349 << 1;
		6'd12: freq = 32'd392 << 1;
		6'd13: freq = 32'd440 << 1;
		6'd14: freq = 32'd494 << 1;

		6'd15: freq = 32'd262 << 2;
		6'd16: freq = 32'd294 << 2;
		6'd17: freq = 32'd330 << 2;
		6'd18: freq = 32'd349 << 2;
		6'd19: freq = 32'd392 << 2;
		6'd20: freq = 32'd440 << 2;
		6'd21: freq = 32'd494 << 2;

		6'd22: freq = 32'd262 << 3;
		6'd23: freq = 32'd294 << 3;
		6'd24: freq = 32'd330 << 3;
		6'd25: freq = 32'd349 << 3;
		6'd26: freq = 32'd392 << 3;
		6'd27: freq = 32'd440 << 3;
		6'd28: freq = 32'd494 << 3;

		6'd29: freq = 32'd262 << 4;
		6'd30: freq = 32'd294 << 4;
		6'd31: freq = 32'd330 << 4;
		6'd32: freq = 32'd349 << 4;
		6'd33: freq = 32'd392 << 4;
		6'd34: freq = 32'd440 << 4;
		6'd35: freq = 32'd494 << 4;


		default : freq = 32'd20000;	//Do-dummy
	endcase
end

endmodule


module PWM_gen (
    input wire clk,
    input wire rst,
	input [31:0] freq,
    input [9:0] duty,
    output reg PWM
);

wire [31:0] count_max = 100_000_000 / freq;
wire [31:0] count_duty = count_max * duty / 1024;
reg [31:0] count;
    
always @(posedge clk, posedge rst) begin
    if (rst) begin
        count <= 0;
        PWM <= 0;
    end else if (count < count_max) begin
        count <= count + 1;
		if(count < count_duty)
            PWM <= 1;
        else
            PWM <= 0;
    end else begin
        count <= 0;
        PWM <= 0;
    end
end

endmodule