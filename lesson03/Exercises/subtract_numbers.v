//To convert a binary number to a negative number (x) we need to take its bitwise inverse (~x) and add 1 ((~x) + 1, or simply -x on a vector/expression of fixed width)   


module top(
        input wire btn1,
        input wire btn2,
        output wire [5:0] led 
);

parameter signed [7:0] FIRST = 8'sd42;      // "s" in "8'sd23" refers to signed   
parameter signed [7:0] SECOND = 8'sd19;
parameter signed [7:0] NEGATIVE = (~SECOND) + 8'sd1; 

wire [7:0] a;
wire [7:0] b;
wire [7:0] sum;

wire btn1_pressed = ~(btn1);
wire btn2_pressed = ~(btn2);

// If the btn1 pressed it represents the number 23, if not pressed 0.
// If the btn2 pressed it represents the number 19, if not pressed 0.

assign a = btn1_pressed ? FIRST     :8'sd0;
assign b = btn2_pressed ? NEGATIVE  :8'sd0;

adder8 adder(
    .a (a),
    .b (b),
    .carry_in (1'b0),
    .sum (sum),
    .carry_out ()   //Not used here
);

assign led = ~sum[5:0]; 
endmodule