# Flipflop
- When writing the testbench, the clock used for the testbench is defined by
```verilog
    always #5 clk = ~clk;
```
- When there is no @.. infront of the "always" statement but #number, that means the "always" block should run at that specified numbers' delay in nanoseconds forever
    eg: always #5 ...   // Run forever loop while triggering every 5 ns whatever is specified afterwards
        always #15 ...  // Run forever loop while triggering every 15 ns whatever is specified afterwards

# Usage of <=
- In C we do something like 
        int a = 5; b = 6;
        int tmp;
        tmp = a; a = b; b = tmp;
- Therefore now a = 6; b = 5;
- But when we use <= in verilog we dont have to use a tmp reg to swap the values 
- If we tried this in C without a third variable the swap will be stuck a = 6; b = 6;
- this works in verilog because in the two flipflops used outputs of the both flipflops are connected each others inputsand the check happens BEFORE a clock pulse comes through to read "d"
- So when pulse ultimatley arrives what is seen in the respective "d" line will be read, as both changes at the same clock pulse they will not interfer with each others "d" input
- The same problem which was seen with the C program will come up if = is used, instead of <=

    +-------<---------------<--------+
    |                                |
    |   +-------+       +-------+    |
    +-->|d     q|------>|d     q|-->-+
        |   D   |       |   D   |
    +-->|>      |   +-->|>      |
    |   +-------+   |   +-------+
    |               |
    +-------+-------+
            |
           clk

- Conclusion on what to use when (= or <= and reg):
    +------------------------+----+-----------------------------+
    | always @(posedge clk)  | <= | reg (turns into a flipflop) |
    | assign                 | =  |                             |
    | Test Bench             | =  | reg (variable)              |
    +------------------------+----+-----------------------------+