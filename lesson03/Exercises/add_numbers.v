//Turns on all the lights in the board (200+55=255)
// Abnormal addition result when 40+30
module top(
        input wire btn1,
        input wire btn2,
        output wire [5:0] led 
);

// parameter FIRST = 23;
// parameter SECOND = 19;

// parameter FIRST = 200;
// parameter SECOND = 55;

// This sum gives a incorrect output as 40+30=6? Why?
parameter FIRST = 40;
parameter SECOND = 30;

wire [7:0] a;
wire [7:0] b;
wire [7:0] sum;

wire btn1_pressed = ~(btn1);
wire btn2_pressed = ~(btn2);

// If the btn1 pressed it represents the number 23, if not pressed 0.
// If the btn2 pressed it represents the number 19, if not pressed 0.

assign a = btn1_pressed ? FIRST :0;
assign b = btn2_pressed ? SECOND:0;

adder8 adder(
    .a (a),
    .b (b),
    .carry_in (1'b0),
    .sum (sum),
    .carry_out ()   //Not used here
);

assign led = ~sum[5:0]; 
endmodule