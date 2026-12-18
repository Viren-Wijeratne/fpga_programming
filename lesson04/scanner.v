// Move the LED from left to right and then bounce back and go in a loop likewise
// A state machine is implemented here
module scanner(
    input wire clk,
    input wire step,
    output reg [5:0] light = 6'b000001
);

localparam GOING_UP   = 0;
localparam GOING_DOWN = 1;

reg state = GOING_UP;

always @(posedge clk)begin
    if(step)begin
        case(state)         //Equivalent of a switch statement in C
            GOING_UP:begin
                if(light[5])begin           // If the light reached the last LED
                    state <= GOING_DOWN;    // Change the valued stored in the state register
                    light <= light >> 1;    // Chnage the direction of the bitshift
                end
                else begin
                    light <= light << 1;
                end
            end
            GOING_DOWN:begin
                if(light[0])begin           // If the light reached the first LED
                    state <= GOING_UP;      // Change the valued stored in the state register
                    light <= light << 1;    // Change the direction of the bitshift
                end
                else begin
                    light <= light >> 1;
                end
            end
        endcase
    end
end

endmodule

/*
- The problem arrives when the LED at a position other than the two terminals does really know to what side it should move
- So we need to have an idea about the previous state or direction where the bit shifting was happening
- Example:
        Lxxxxx  - (1)
        xxxLxx  - (2)
        xxxLxx  - (3)
- Here we can assume in the 2nd and the 3rd incident that the light went to the right and bounced back
- But we have to show that this is the case for the lights to move correctly, for this we use a something like a flag, which is called a state
- The state of the previous actions will then determine the current action of the circuit
- This is called a State Machine 

*/