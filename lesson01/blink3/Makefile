#Chapter 1: Build a circuit and send it to the Tank Nano 9K
# make gate		build the one-gate circuit
# make gates	build the six gates, one per LED
# make blink	build the blinking LED
# make flash-gate / flash-gates / flash-blink	send it to the board
# make keep-gate	write it into the boards permanent memory instead 

BUILD ?= build
DEVICE = GW1NR-LV9QN88PC6/I5
FAMILY = GW1N-9C
FREQ   = 27

gate gates blink: %: $(BUILD)/%.fs

$(BUILD)/%.json: %.v
	mkdir -p $(BUILD)
	yosys -q -p "read_verilog $<; synth_gowin -top top -json $@"

$(BUILD)/%_pnr.json: $(BUILD)/%.json %.cst
	nextpnr-himbaechel --json $< --write $@ --device $(DEVICE) \
		--vopt family=$(FAMILY) --vopt cst=$*.cst --freq $(FREQ)

$(BUILD)/%.fs: $(BUILD)/%_pnr.json
	gowin_pack -d $(FAMILY) -o $@ $<

flash-%: $(BUILD)/%.fs
	openFPGALoader -b tangnano9k $<

# The same, into the boards permanent memory (Flash): the circuit will still be there when th board os unplugged and plugged in again
keep-%: $(BUILD)/%.fs
	openFPGALoader -b tangnano9k -f $<

clean:
	rm -rf $(BUILD)

.PHONY: gate gates blink clean
.PRECIOUS: $(BUILD)/%.json $(BUILD)/%_pnr.json