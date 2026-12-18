// This program is the used to clarify the usage of <= in verilog 
// Two flip-flops trade their values at everytime, with no third one needed (In C usually a third variable)
module swap(
    input wire clk,
    output reg a = 0,
    output reg b = 1
);

always @(posedge clk)begin
    a <= b;     // Both lines check the values BEFORE the tick and both flipflops change together, ON the tick
    b <= a;
end

endmodule

/*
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

- Conclusion on what to use when (= or <=):
    - always @(posedge clk) -->  <=
    - assign --> =
    - Test Bench --> =

*/