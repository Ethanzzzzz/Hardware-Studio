module VendingMachine(left, center, right, bottom, clk, clk_one_sec, rst, drink, money);
input left, center, right, top, bottom, clk, clk_one_sec, rst;
output reg [3:0] drink;
output reg [7:0] money;

parameter insert = 2'b00;
parameter cancel = 2'b10;
parameter buy = 2'b11;

parameter coffee = 4'b1000;
parameter coke = 4'b0100;
parameter oolong = 4'b0010;
parameter water = 4'b0001;
parameter [8:0] KEYCODE_A = 9'b0_0001_1100; // A => 1C
parameter [8:0] KEYCODE_S = 9'b0_0001_1011; // S => 1B
parameter [8:0] KEYCODE_D = 9'b0_0010_0011; // D => 23
parameter [8:0] KEYCODE_F = 9'b0_0010_1011; // F => 2B

reg [1:0] state;
reg [1:0] next_state;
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

always @(posedge clk) begin
    if(rst) state <= insert;
    else state <= next_state;
end

always @(*) begin
    if(rst) begin
        next_state = insert;
        money = 7'd0;
    end
    else begin
        case(state)
            insert: begin
                if(left) begin // +5
                    if(money + 8'd5 > 8'd100) money = 8'd100;
                    else money = money + 8'd5;
                end
                else if(center) begin // +10
                    if(money + 8'd10 > 8'd100) money = 8'd100;
                    else money = money + 8'd10;
                end
                else if(right) begin // +50
                    if(money + 8'd50 > 8'd100) money = 8'd100;
                    else money = money + 8'd50;
                end
                else if(bottom) begin
                    next_state = cancel;
                end
                else if(been_ready && key_down[last_change] == 1'b1) begin
                    if(drink == coffee) begin
                        next_state = buy;
                        money = money - 8'd80;
                    end
                    else if(drink == coke) begin
                        next_state = buy;
                        money = money - 8'd30;
                    end
                    else if(drink == oolong) begin
                        next_state = buy;
                        money = money - 8'd25;
                    end
                    else if(drink == water) begin
                        next_state = buy;
                        money = money - 8'd20;
                    end
                    else begin
                        next_state = next_state;
                        money = money;
                    end
                end
                else begin
                    next_state = next_state;
                    money = money;
                end
            end
            cancel:
                if(money == 8'd0) begin
                    next_state = insert;
                    money = money;
                end
                else if(clk_one_sec) begin 
                    next_state = next_state;
                    money = money - 8'd5;
                end
            buy:
                if(money == 8'd0) begin
                    next_state = insert;
                    money = money;
                end
                else if(clk_one_sec) begin 
                    next_state = next_state;
                    money = money - 8'd5;
                end
        endcase
    end
    else begin
        next_state = next_state;
        money = money;
    end
end

always @(*) begin
    case(last_change)
    KEYCODE_A: drink = 4'b1000;
    KEYCODE_S: drink = 4'b0100;
    KEYCODE_D: drink = 4'b0010;
    KEYCODE_F: drink = 4'b0001;
    default: drink = 4'b0000;
    endcase
end

endmodule