//Blink program - 1/3 sec

module top(
    input wire clk,     //the boards 27MHz clock
    output wire led
);

//The clock ticks 27,000,000 times a second
//So 1 second = 27,000,000 ticks

    parameter ONE_THIRD_SECOND = 9_000_000;

reg [23:0] ticks = 0;
reg        on    = 0;

always @(posedge clk) begin
    if (ticks == ONE_THIRD_SECOND - 1)begin   //When counter reaches (27,000,000 - 1)
        ticks <= 0;     //Reset ticks to 0, "<=" can be read as becomes at the next tick
        on    <= ~on;   //Flip the bit at on
    end else begin
        ticks <= ticks + 1;     //If the above condition is not met add +1 to ticks every positive clock edge
    end
end

assign led = ~on;

endmodule