# Lessons from the full_adder.v and full_adder_tb.v
# Half Adder
- When writing a for loop make sure not to use ++ in verilog, eg: i++ or ++i does not exist in verilog, for that use i=i+1 instead
- The full adder user two half_adder modules named first and second to create the full_adder
- Without discretly defining the expected outputs we let the tools calculate them and use the results to compare with the circuit outputs (in the tb)
- Schematic of the full adder

                                    +------------+
carry_in--------------------------->|            |--sum---------------------------------->
                                    | half-adder |
                                +-->|            |--carry_extra--+
        +------------+          |   +------------+               |  +----+
    a-->|            |--sum_ab--+                                +->|    |
        | half-adder |                                              | OR |--carry_out---->
    b-->|            |--carry_ab----------------------------------->|    |
        +------------+                                              +----+

# Full Adder
- Consider the for loop in the full_adder_tb.v
```verilog
    for (i=0; i<8; i=i+1)begin      //Verilog has no i++
        a = i[2];
        b = i[1];
        carry_in = i[0];
        //The expected values are calculated by verilog and is compared against the circuits output values
        expected = a + b + carry_in;
        #10;
        $display("%b + %b + %b = %b%b", a, b, carry_in, carry_out, sum);
        if({carry_out, sum} !== expected)begin
            $display("            ^ wrong, expected %b", expected);
            errors = errors + 1;
        end
    end
```
- In Verilog, integer is a 32-bit signed variable. You can access its individual bits directly using bit selection
- Essentially using the binary representation of i to generate every possible combination of the three inputs.
- The expression i[2] is a bit-select operation.
- Verilog treats integer variables as bit-addressable values.
- The bit positions start at zero:
    i[31] ........ i[3] i[2] i[1] i[0]
                         ↑    ↑    ↑
                         |    |    |
                         |    |    Least Significant Bit (LSB)
                         |    |
                         |    Second bit
                         |
                         Third bit

- Schematic of the 8bit-adder

            a[7] b[7]       a[6] b[6]  a[5] b[5]  a[4] b[4]  a[3] b[3]  a[2] b[2]       a[1] b[1]       a[0] b[0]
              |  |            |  |       |  |       |  |       |  |       |  |            |  |            |  |
              v  v            v  v       v  v       v  v       v  v       v  v            v  v            v  v       
            +------+        +------+   +------+   +------+   +------+   +------+        +------+        +------+
            |      |carry[7]|      |   |      |   |      |   |      |   |      |carry[2]|      |carry[1]|      |
carry_out<--| col7 |<-------| col6 |<--| col5 |<--| col4 |<--| col3 |<--| col2 |<------ | col1 |<-------| col0 |<--carry_in
            |      |        |      |   |      |   |      |   |      |   |      |        |      |        |      |
            +------+        +------+   +------+   +------+   +------+   +------+        +------+        +------+
               |               |          |          |          |          |               |               |
               v               v          v          v          v          v               v               v
              sum[7]          sum[6]     sum[5]     sum[4]     sum[3]     sum[2]          sum[1]          sum[0]

# Subtracting binary numbers
- Substraction of two numbers can be done by inverting the second operand to negative and add the two operands a + (-b)
- Inorder to convert a binary number to a negative number (x) we need to 
    1. Take its bitwise inverse (~x)
    2. Add 1 ((~x) + 1, or simply -x on a vector/expression of fixed width)   

- We can declare explicitley a number to be signed
```verilog
    parameter signed [7:0] FIRST = 8'sd42;      // "s" in "8'sd23" refers to signed 
```
# Multiplexing
```verilog
    assign a = btn1_pressed ? FIRST     :8'sd0;
```
- This looks like a IF ternary operator in C, and it acts like it as well but in terms of circuits it implements a multiplexer