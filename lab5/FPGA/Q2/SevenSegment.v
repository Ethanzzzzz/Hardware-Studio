module SevenSegment(
    output reg [6:0] display,
    output reg [3:0] an,
    input wire [6:0] money,
    input wire rst,
    input wire clk
    );

    reg [6:0] DIGIT [9:0];
    reg [6:0] hundred, ten, one;
    reg [20:0] cnt;
    reg clk_div;

    assign clk_div = (cnt == 20'd0) ? 1'b1 : 1'b0;

    always @(posedge clk) begin
        if(rst) cnt <= 20'd0;
        else if(cnt == 20'd100000) cnt <= 20'd0;
        else cnt <= cnt + 20'd1;
    end

    always @(posedge clk_div) begin
        if(rst) an <= 4'b1110;
        else if(an == 4'b1110) an <= 4'b1101;
        else if(an == 4'b1101) an <= 4'b1011;
        else an <= 4'b1110;
    end

    always @(*) begin
        if(money == 7'd100) begin
            hundred = DIGIT[4'd1];
            ten = DIGIT[4'd0];
            one = DIGIT[4'd0];
        end
        else begin
            hundred = 7'b111_1111;
            if(money < 10) begin
                ten = 7'b111_1111;
                one = DIGIT[money];
            end
            else begin
                ten = DIGIT[money / 10];
                one = DIGIT[money % 10];
            end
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
        DIGIT[4'd0] = 7'b100_0000;	//0000
        DIGIT[4'd1] = 7'b111_1001;  //0001                                                
        DIGIT[4'd2] = 7'b010_0100;  //0010                                                
        DIGIT[4'd3] = 7'b011_0000;  //0011                                             
        DIGIT[4'd4] = 7'b001_1001;  //0100                                               
        DIGIT[4'd5] = 7'b001_0010;  //0101                                               
        DIGIT[4'd6] = 7'b000_0010;  //0110
        DIGIT[4'd7] = 7'b111_1000;  //0111
        DIGIT[4'd8] = 7'b000_0000;  //1000
        DIGIT[4'd9] = 7'b001_0000;	//1001
    end
    
endmodule
