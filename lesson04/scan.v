// Scanning LEDs
module top(
    input wire clk,
    output wire [5:0] led
);

wire step;
wire [5:0] light;

timer #(.PERIOD(27_000_000/10)) step_timer(     // Pulse every 1/10sec
    .clk    (clk),
    .pulse   (step),
);

scanner light_scanner(
    .clk    (clk),
    .step   (step),
    .light  (light)
);

assign led = ~light;

endmodule