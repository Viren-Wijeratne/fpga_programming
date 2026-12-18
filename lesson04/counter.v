
module counter(
    input wire clk,
    input wire reset,
    input wire enable,
    output reg [5:0] count = 0
);

//wire set_reset = ~(reset);  // buttons are active-LOW

always @(posedge clk)begin
    if(reset)begin
        count <= 0;     //Synchronous reset as the rising edge of the clock is needed for the reset
    end
    else if(enable)begin
        count <= count + 1;
    end
end

endmodule

/*
- When sythesized with yosys:
    13 cells
        1   GND
        3   IBUF
        2   LUT1
        6   OBUF
        1   VCC
    12 submodules
        6   ALU         //The adder (+), 1 cell for each bit
        6   DFFRE       //D-Flipflops R = Read  E = Enable

                 +-----------------+
            d--->|                 |---> q
                 |                 |
        reset----| r               | 
                 |      DFFRE      |
        enable---| e               |
                 |                 |
           clk---|>                |
                 +-----------------+


*/