SOURCES := \
	top.v \
	pll.v

JSON := build/recorder.json
LPF := pins.lpf
TOP := top
CONFIG := build/recorder.config
BIT := build/recorder.bin

.PHONY: all clean

all: $(BIT)

$(JSON): $(SOURCES) $(LPF) | build
	yosys -p "synth_ecp5 -top $(TOP) -abc9 -json $(JSON)" $(SOURCES)

$(CONFIG): $(JSON) $(LPF)
	nextpnr-ecp5 --25k --package CABGA256 --json $(JSON) --textcfg $(CONFIG) --lpf $(LPF) --freq 100

$(BIT): $(CONFIG)
	ecppack --compress --bit $(BIT) $(CONFIG)

flash: $(BIT)
	icesprog $(BIT)

clean:
	rm -rf $(JSON) $(CONFIG) $(BIT)