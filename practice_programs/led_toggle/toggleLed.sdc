# this constraints file is used to define for better manipulation of the clock
# sdc = Synopsys Design Constraints
# nextpnr should be notfied about this file using the "--sdc toggleLed.sdc" flag 
# Onboard 27 MHz oscillator => 1/(27*10^6) = 37.037ns

create_clock -name i_clk -period 37.037 [get_ports {i_clk}]