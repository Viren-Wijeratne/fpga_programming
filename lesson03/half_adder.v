//Chapter 2: half adder, two gates that add two bits
//The module does not map to any pins on the chip. Therefore no .cst file therefore it is a building block this module will be used within other modules
//  where you would have a chip on the board with physical pin usage
module half_adder(
    input wire a,
    input wire b,
    output wire sum,
    output wire carry
);

//  a + b | carry sum
//  0 + 0 |   0    0
//  0 + 1 |   0    1
//  1 + 0 |   0    1
//  1 + 1 |   1    0

assign sum   = a ^ b;
assign carry = a & b;


endmodule