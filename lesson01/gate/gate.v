//This program simulates an and gate using two switches and one LED

//Outside of the chip
module top(
    input  wire btn1,
    input  wire btn2,
    output wire led
);

//Inside of the chip
wire btn1_pressed = ~(btn1);
wire btn2_pressed = ~(btn2);

assign led = ~(btn1_pressed & btn2_pressed);

endmodule