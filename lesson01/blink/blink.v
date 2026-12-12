//Blink program - 1 sec

module top(
    input wire clk,     //the boards 27MHz clock
    output wire led
);

//The clock ticks 27,000,000 times a second
//So 1 second = 27,000,000 ticks

    parameter ONE_SECOND = 27_000_000;

//24 bits only count up to 16,777,215 (2^24), there we need 25 registers to express the value 27,000,000
reg [24:0] ticks = 0;
reg        on    = 0;

always @(posedge clk) begin
    if (ticks == ONE_SECOND - 1)begin   //When counter reaches (27,000,000 - 1)
        ticks <= 0;     //Reset ticks to 0, "<=" can be read as becomes at the next tick
        on    <= ~on;   //Flip the bit at on
    end else begin
        ticks <= ticks + 1;     //If the above condition is not met add +1 to ticks every positive clock edge
    end
end

assign led = ~on;

endmodule