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
