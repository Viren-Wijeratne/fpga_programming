
module top(
    input wire clk,
    input wire btn1,
    input wire btn2,
    output wire [5:0] led
);

    wire step;
    wire [5:0] count;

    //Import the timer module
    //As 27_000_000 ticks = 1sec; then 27_000_000/4 ticks = 1/4sec 

    timer#(.PERIOD (27_000_000/4)) step_timer(
        .clk    (clk),
        .pulse  (step) 
    ); 

    //Import the counter module
    // Counter moves when the timer says so, unless S2 is pressed
    counter step_counter(
        .clk    (clk),
        .reset  (~btn1),
        .enable (step & btn2),
        .count  (count)
    );

    assign led = ~count;
endmodule