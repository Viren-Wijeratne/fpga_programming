# this constraints file is used to define for better manipulation of the clock
# sdc = Synopsys Design Constraints
# nextpnr should be notfied about this file using the "--sdc toggleLed.sdc" flag 
# Onboard 27 MHz oscillator, FPGA pin 52

create_clock -name i_clk -period 40 [get_ports {i_clk}]