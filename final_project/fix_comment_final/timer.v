`timescale 1ns / 1ps

module timer(
    input clk,
    input reset,
    input timer_start, timer_tick,
    output timer_up
    );
    
    // signal declaration
    reg [6:0] timer_reg, timer_next;
    
    // register control
    always @(posedge clk or posedge reset)begin
        if(reset)
            timer_reg <= 7'b1111111;
        else
            timer_reg <= timer_next;
    end
    
    // next state logic
    always @(*)begin
        if(timer_start)
            timer_next = 7'b1111111;
            //  (1/60)s per tick, so 127*(1/60) is approximately equal to 2 sec
        else if((timer_tick) && (timer_reg != 0))
            timer_next = timer_reg - 1;
        else
            timer_next = timer_reg;
    end
            
    // output
    assign timer_up = (timer_reg == 0);
    
endmodule
