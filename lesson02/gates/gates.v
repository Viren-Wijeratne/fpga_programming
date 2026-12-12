//Chapter 1: second circuit; six gates at one, one per LED
module top(
    input  wire       btn1,
    input  wire       btn2,
    output wire [5:0] led      //Group of wires like this is called a vector or bus, can be called with led[0]=ONE WIRE or with led=ALL SIX  
);
    
    wire [5:0] gate;    //Outside of the top module as this does not represent the physical circuit but used for internals

    assign gate[0] =   btn1 & btn2;     //AND
    assign gate[1] =   btn1 | btn2;     //OR
    assign gate[2] =   btn1 ^ btn2;     //XOR
    assign gate[3] = ~(btn1 & btn2);    //NAND
    assign gate[4] = ~(btn1 | btn2);    //NOR
    assign gate[5] = ~(btn1 ^ btn2);    //XNOR

    //LEDs are active-LOW
    assign led = ~gate;
    
endmodule