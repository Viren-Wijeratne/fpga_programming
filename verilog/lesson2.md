- Verilog can be used mainly in two ways
    1. Used to write circuits - For the chip
    2. Used to write test benches - For your computer (simulation) like a ordinary programming language
- If a file ends in _tb.v are programs and if it ends with .v they are circuits
- In a circuit everything happens at the same time
- But in test bench somethings can be set to work sequentially

- In a test bench $ notifies services in the test bench. Example;
    $display    //Acts like printf in C
    $dumpfile
    $dumpvars
    $finish
    $fatal

- In a simulation signals can be 0, 1, x     x = unknown(signal that is not set yet)
- In this case if != is used for comparison instead !== Therefore a circuit with a broken state unknown would pass the test
    != With X: No clear answer therefore the test would PASS
    !== Compares Exactly(This shows the unknown state as an error without any ambiguity)

- Compile testbench and circuit together: 
        iverilog -o half_adder_tb.vvp half_adder_tb.v half_adder.v
- Run Simulation:
        vvp half_adder_tb.vvp
- Show the result in GTKwave: Remember to insert the necessary inputs and outputs from the right-hand tab
        gtkwave half_adder_tb.vcd
        