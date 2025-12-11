`timescale 1ns/1ps

module testbench;
reg [3:0] rs = 4'b0000, rt = 4'b0000;
reg [2:0] sel = 3'b000;
wire [3:0] rd, ans;
reg error = 1'b0;

Decode_And_Execute test(rs, rt, sel, rd);
check c1(rs, rt, sel, ans);

// initial begin
//     $dumpfile("decode_and_execute.vcd");
//     $dumpvars;
// end

initial begin
    repeat(2 ** 11) begin
        #10 if(rd == ans) error = 1'b0;
        else begin
            error = 1'b1;
            #1 error = 1'b0;
        end
        {rs, rt, sel} = {rs, rt, sel} + 1'b1;
    end
    $finish;
end
endmodule

module check(rs, rt, sel, rd);
input [3:0] rs, rt;
input [2:0] sel;
output reg [3:0] rd;

always @(*) begin
    case(sel)
    3'b000: rd <= rs - rt;
    3'b001: rd <= rs + rt;
    3'b010: rd <= rs | rt;
    3'b011: rd <= rs & rt;
    3'b100: rd <= {rt[3], rt[3:1]};
    3'b101: rd <= {rs[2:0], rs[3]};
    3'b110: rd <= {3'b101, rs < rt};
    3'b111: rd <= {3'b111, rs == rt};
    endcase
end

endmodule