SIM_VCD := sim/dump.vcd

.PHONY: sim wave lint clean

sim:
	iverilog -g2012 -Wall -o sim/counter.vvp src/counter_8bit.v tb/tb_counter_8bit.v
	vvp sim/counter.vvp

wave: sim
	gtkwave $(SIM_VCD) &

lint:
	verilator --lint-only -Wall src/counter_8bit.v

clean:
	rm -f sim/counter.vvp sim/dump.vcd
