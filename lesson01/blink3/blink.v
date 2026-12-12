    //Blink program - Blink 6LEDS in 1second, 1 LED per 1/6th second

    module top(
        input wire clk,     //the boards 27MHz clock
        output wire led1,
        output wire led2,
        output wire led3,
        output wire led4,
        output wire led5,
        output wire led6
    );
    //localpram can be used instead of parameter The difference is that an ordinary parameter can be overridden when the module is instantiated, whereas localparam cannot.
    parameter TICKS_PER_STEP = 4_500_000;

    reg [22:0] ticks     = 0;
    reg [5:0] led_state  = 6'b000001;
    
    always @(posedge clk) begin
        if (ticks == TICKS_PER_STEP - 1)begin
            ticks <= 0;     //Reset ticks to 0
            led_state <= {led_state[4:0], led_state[5]}; //Concatnation of the 6th bit to the 0th bit so creating a loop of 1 bit shifting left
        end else begin
            ticks <= ticks + 1;
        end
    end

    assign led1 = ~led_state[0];
    assign led2 = ~led_state[1];
    assign led3 = ~led_state[2];
    assign led4 = ~led_state[3];
    assign led5 = ~led_state[4];
    assign led6 = ~led_state[5];

    endmodule