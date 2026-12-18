// This is a register with an extra load input that acts as the enable pin
module register(
    input wire clk,
    input wire load,
    input wire [7:0] d,
    output reg [7:0] q = 0
);

always @(posedge clk)begin
    if(load)begin
        q <= d;
    end
end

endmodule