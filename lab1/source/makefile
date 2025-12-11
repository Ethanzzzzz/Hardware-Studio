VERILOG = iverilog
SRC1 = Mux_4x1_4bit_t.v Lab1_Mux_4x1_4bit.v
SRC2 = D_Flip_Flop_t.v Lab1_D_Flip_Flop.v

all : 
	$(VERILOG) -o mux.vvp $(SRC1)
	vvp mux.vvp 
	$(VERILOG) -o dff.vvp $(SRC2)
	vvp dff.vvp

mux:
	$(VERILOG) -o mux.vvp $(SRC1)
	vvp mux.vvp

dff:
	$(VERILOG) -o dff.vvp $(SRC2)
	vvp dff.vvp

warm: 
	$(VERILOG) -o warm.vvp Lab1_Fanout_4.v Fanout_4_t.v
	vvp warm.vvp

dmux:
	$(VERILOG) -o dmux.vvp Lab1_111062332_Dmux_1x4_4bit.v dmux_t.v
	vvp dmux.vvp

2x2:
	$(VERILOG) -o 2x2.vvp Lab1_111062332_Crossbar_2x2_4bit.v Lab1_111062332_Crossbar_2x2_4bit_t.v
	vvp 2x2.vvp

4x4:
	$(VERILOG) -o 4x4.vvp Lab1_111062332_Crossbar_4x4_4bit.v Lab1_111062332_Crossbar_4x4_4bit_t.v
	vvp 4x4.vvp

tff:
	$(VERILOG) -o tff.vvp Lab1_111062332_Toggle_Flip_Flop.v T_Flip_Flop_t.v
	vvp tff.vvp

clean:
	rm *.vvp *.vcd

# 真的不會寫 makefile qq