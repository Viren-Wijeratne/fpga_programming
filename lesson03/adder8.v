//8-bit Ripple-carry adder
module adder8(
    input wire [7:0] a,
    input wire [7:0] b,
    input wire carry_in,
    output wire [7:0] sum,
    output wire carry_out
);
    // These are the wires that run horizontally between columns, there is no carry[0] as this connections comes from outside the chip called carry_in
    // carry[1] goes from column 0 to column 1
    // carry[2] goes from column 1 to column 2 and so on upto carry[7]
    wire [7:1] carry;

    // Column0 is the righthand one, as we add on paper
    full_adder column0 (.a(a[0]), .b(b[0]), .carry_in(carry_in), .sum(sum[0]), .carry_out(carry[1]));
    full_adder column1 (.a(a[1]), .b(b[1]), .carry_in(carry[1]), .sum(sum[1]), .carry_out(carry[2]));
    full_adder column2 (.a(a[2]), .b(b[2]), .carry_in(carry[2]), .sum(sum[2]), .carry_out(carry[3]));
    full_adder column3 (.a(a[3]), .b(b[3]), .carry_in(carry[3]), .sum(sum[3]), .carry_out(carry[4]));
    full_adder column4 (.a(a[4]), .b(b[4]), .carry_in(carry[4]), .sum(sum[4]), .carry_out(carry[5]));
    full_adder column5 (.a(a[5]), .b(b[5]), .carry_in(carry[5]), .sum(sum[5]), .carry_out(carry[6]));
    full_adder column6 (.a(a[6]), .b(b[6]), .carry_in(carry[6]), .sum(sum[6]), .carry_out(carry[7]));
    full_adder column7 (.a(a[7]), .b(b[7]), .carry_in(carry[7]), .sum(sum[7]), .carry_out(carry_out));

endmodule

/*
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
             sum[7]            sum[6]      sum[5]      sum[4]      sum[3]      sum[2]           sum[1]           sum[0]
*/