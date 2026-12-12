    //Blink program - Blink 6LEDS in 1second, 1 LED per 1/6th second, Speed chnages when btn1 or btn2 is pressed

    module top(
        input wire clk,     //the boards 27MHz clock
        input wire btn1,
        input wire btn2,
        output wire led1,
        output wire led2,
        output wire led3,
        output wire led4,
        output wire led5,
        output wire led6
    );
    //localpram and parameter are like constants that cannot be changed during execution 
    localparam [24:0] TICKS_PER_STEP_FAST = 25'd4_500_000;
    localparam [24:0] TICKS_PER_STEP_SLOW = 25'd27_000_000;

    reg [24:0] ticks     = 0;
    reg [5:0] led_state  = 6'b000001;
    reg       speed      = 0;
    wire [24:0] ticks_per_step;

    wire btn1_pressed = ~(btn1);
    wire btn2_pressed = ~(btn2);

    always @(posedge clk) begin
        if(btn1_pressed) begin
            speed <= 1'b0;      //sequential register assignment
            ticks <= 25'd0;
        end
        else if(btn2_pressed) begin
            speed <= 1'b1;
            ticks <= 25'd0;
        end
        else if(ticks >= ticks_per_step - 1'b1) begin
            ticks <= 25'd0;
            led_state <= {led_state[4:0], led_state[5]};
        end
        else begin
            ticks <= ticks + 1'b1;
        end
    end
       
    assign ticks_per_step = speed ? TICKS_PER_STEP_SLOW : TICKS_PER_STEP_FAST;  //Defines the MUX
    assign led1 = ~led_state[0];    //continuous assignment
    assign led2 = ~led_state[1];
    assign led3 = ~led_state[2];
    assign led4 = ~led_state[3];
    assign led5 = ~led_state[4];
    assign led6 = ~led_state[5];

    endmodule