# Verilog can be used mainly in two ways
    1. Used to write circuits - For the chip
    2. Used to write test benches - For your computer (simulation) like a ordinary programming language
- If a file ends in _tb.v are programs and if it ends with .v they are circuits
- In a circuit everything happens at the same time
- But in test bench somethings can be set to work sequentially

# In a test bench $ notifies services in the test bench. Example;
    $display    //Acts like printf in C
    $dumpfile
    $dumpvars
    $finish
    $fatal

# In a simulation signals can be 0, 1, x     x = unknown(signal that is not set yet)
- In this case if != is used for comparison instead !== Therefore a circuit with a broken state unknown would pass the test
    != With X: No clear answer therefore the test would PASS
    !== Compares Exactly(This shows the unknown state as an error without any ambiguity)

# Testbench - iverilog
- Compile testbench and circuit together: 
        iverilog -o half_adder_tb.vvp half_adder_tb.v half_adder.v
- Run Simulation:
        vvp half_adder_tb.vvp
- Show the result in GTKwave: Remember to insert the necessary inputs and outputs from the right-hand tab
        gtkwave half_adder_tb.vcd

# Always block
- This type of code block is triggered by changes in one or more signals, as specified by the code block’s sensitivity list, which is given in parentheses when the block is declared
- Always blocks are used in both combinational and sequential logic

```verilog
module top(
    input input1,
    input input2,
    intput i_clk
);
wire and_gate; 
    always @ (posedge i_clk)begin  //Sequential (Will use LUTS + FF)
    end    //   ^sensitive list (run the code block everytime there is a change in this listed item/s)
    always @ (input1 or input2) begin   //Combinational, no clock used  (Will only use LUTS) NOT RECOMMENDED!!!
        and_gate <= input1 & input2;
    end

endmodule
```
- Eventhough always block can be used with both combinational and sequential is recommended not use combinational logic as it can lead to unintended latches that can halt the whole circuit
- always block with sequential logic usually contains a clock signal and sometimes a reset
- So when writing sequential logic write it within an always block and when writing combinational-only logic, write it outside of an always block 
- In Verilog, the keyword assign is useful in creating combinational logic
        
# Latches
- A latch is a digital component that can store state without the use of a clock. In this way, latches perform a similar function as flip-flops (namely, storing state), but the method they use is different since there’s no clock involved.
- Most times latches are generated unknowingly with ambigiuos code, this creates a unpredictiable nature to the circuit which can be hard to debug. For this reason most FPGA tools will show warning if a latch is created
- Example code of a latch being created:
    ```verilog
        always @ (i_A_ or i_B)begin         //As the sensitive list doesnt contain a clock this "always" block is combinational
            if(i_A == 1'b0 && i_B == 1'b0)begin
                o_Q <= 1'b0;
            end
            else if(i_A == 1'b0 && i_B == 1'b1)begin
                o_Q <= 1'b1;
            end
            else if(i_A == 1'b1 && i_B == 1'b0)begin
                o_Q <= 1'b1;
            end
        end
    ```
- This code snippet does not handle the scenario where i_A=1 and i_B=1 therefore the FPGA tools will assume that the last state of the o_Q. The state will be retained and used in the case of i_A=1 and i_B=1, So in this scenario o_Q depends on the previous state of the o_Q output which mostly was not the intended output for the scenario
- To avoid generating latches an else statement should be used to handle any other exceptions not covered with the if statement, if not there is the circuit will not have a predictable operation
- An even better solution, however, would be not to use a combinational always or process block at all.
- Instead, we can use a sequential always or process block
    ```verilog
        always @ (posedge i_clk)begin       //As the sensitive list contains a clock this "always" block is sequential
            if(i_A == 1'b0 && i_B == 1'b0)begin
                o_Q <= 1'b0;
            end
            else if(i_A == 1'b0 && i_B == 1'b1)begin
                o_Q <= 1'b1;
            end
            else if(i_A == 1'b1 && i_B == 1'b0)begin
                o_Q <= 1'b1;
            end
        end
    ```
- One side effect of switching to a sequential always or process block is that it now takes a single clock cycle for the output to be updated. 
- If it’s critical that this logic be combinational with the output updating as soon as one of the inputs changes, with no clock delay then you need to ensure that the output is specified for all possible input conditions

# Resetting a Flip Flop
- Set/Reset pins can be used to reset a FF
- Resetting flip-flops is useful when the FPGA first powers up and initializes
- Resetting flip-flops is one method to ensure your flip-flops are in a specific state prior to operation
- Some use cases include reset your flip-flops that control a state machine to the initial state or reset a counter to some initial value, or reset a filter back to zero 
- There are two types of resets: synchronous and asynchronous
- **Synchronous** resets occur at the same time as the clock edge
- **Asynchronous** resets can occur at any time (You might trigger an asynchronous reset with a button press external to the FPGA)
- Example of a synchronous reset:
    ```verilog
        always @ (posedge i_clk)begin
            if(i_reset)begin
                o_Q = 1'b1;
            end
            else
                //Rest of the operations if the reset is not set
            end
        end
    ```
- Example of a asynchronous reset:
    ```verilog
        always @ (posedge i_clk or i_reset)begin    //As the sensitive list contains the i_reset, the clock doesnt really play a role on the reset signal been initialized
            if(i_reset)begin
                o_Q = 1'b1;
            end
            else
                //Rest of the operations if the reset is not set
            end
        end
    ```






