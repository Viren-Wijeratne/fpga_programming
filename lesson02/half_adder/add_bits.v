//Chapter 2: on the board, the half adder adds the two buttons
//A buttons counts for 1 while it is pressed, and for 0 otherwise

module top(
    input wire btn1,
    input wire btn2,
    output wire [5:0] led
);

wire sum;
wire carry;
wire btn1_pressed = ~btn1;  //Buttons are active-LOW
wire btn2_pressed = ~btn2;

half_adder adder(   //We are calling the instance half_adder in this module and calling it adder
    .a (btn1_pressed),
    .b (btn2_pressed),
    .sum (sum),
    .carry (carry)
);

//The answer is a 2-bit number: led[1] is worth two, led[0] is worth one

assign led[0] = ~sum;
assign led[1] = ~carry;

assign led[5:2] = 4'b1111;  //Turn off rest of the unused LEDs

endmodule