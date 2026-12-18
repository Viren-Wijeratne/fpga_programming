// Basic flipflop implementation
module flipflop(
    input wire clk,
    input wire d,
    output reg q = 0    //Output is a reg as it has store a value
);

always @(posedge clk)begin      // At every rising edge of the clock do the following 
    q <= d;
end

endmodule