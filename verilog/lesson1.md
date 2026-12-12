# Lessons in Verilog

- Verilog files use .v file extension
- In verilog a circuit is called a module, a module can be thought as a chip that has a name and pins
    Example: 
    ```verilog
        module top(         //This is a comment

        );
        endmodule
    ```
- The name of this module is top 
- By convention it is named as such as to indicate the outer most module one that connects to the real pins of the FPGA

## Example 01 - AND Gate representation using 2 switches and 1 LED
    ```verilog
        module top(                 //Names and starts the module
            input wire btn1,        //This is the input pin for button 1
            input wire btn2,        //This is the input pin for button 2
            output wire led         //This is the output pin for the LED
        );
        endmodule                   //Closes the module
    ```
- The term "wire" is used to indicate a plain connection with no memory
- The above module signifies the outside connections of the circuit as if we did it physically
    ```verilog
        module top(
            input wire btn1,        //This is the input pin for button 1
            input wire btn2,        //This is the input pin for button 2
            output wire led         //This is the output pin for the LED
        );

        assign led = ~(btn1 & btn2);    //This is the internal logic that runs inside the "chip" which is NAND logic

        endmodule
    ```
- The LED s active-LOW
- The buttons are also active-LOW
- The = operator is not considered to be an assignement operator like in C, Assignment assumes it is a one time job but in this context this is not a one time job
- The term "assign" describes a permanant connection as if the LED is solder to the two buttons and the LED will always follow the states of the buttons
- The current internal logic has a problem if we want to implement a AND Gate, because in the above scenario we havent consider the fact that buttons are active-LOW
- So the new corrected AND gate logic would be,
    ```verilog
        module top(
            input wire btn1,        //This is the input pin for button 1
            input wire btn2,        //This is the input pin for button 2
            output wire led         //This is the output pin for the LED
        );

        wire btn1_pressed = ~(btn1);
        wire btn2_pressed = ~(btn2);

        assign led = ~(btn1_pressed & btn2_pressed);    //This is the internal logic that runs inside the "chip" which is NAND logic

        endmodule
    ```
- Eventhough we declared btn1, btn2 and led the chip does not know where they are connected physically to the chip so we use a seperate constraints file (.cst) to define them
```
    //Tang Nano 9K: the two buttons and first LED
    IO_LOC "btn1" 4;
    IO_PORT "btn1" IO_TYPE=LVCMOS18;
    IO_LOC "btn2" 3;
    IO_PORT "btn2" IO_TYPE=LVCMOS18;
    IO_LOC "led" 10;
    IO_PORT "led" IO_TYPE=LVCMOS18 DRIVE=8; 
```
- **IO_LOC** specifies the physical pin on the chip
- **IO_TYPE** determines the electrical signaling standard.
- **DRIVE** determines the output buffer's drive strength

```
    IO_PORT "led" IO_TYPE=LVCMOS18 DRIVE=8;
```
- This configures the output to use the 1.8 V LVCMOS standard with an 8 mA drive-strength setting.

## Building
- We are using the oss-cad-suite
    1. Synthesis => yosys
    ```
        yosys -p "read_verilog gate.v; synth_gowin -top top -json gate.json"
    ``` 
    2. Place and Route => nextpnr
    ```
        nextpnr-himbaechel --json gate.json --write gate_pnr.json --device GW1NR-LV9QN88PC6/I5 --vopt family=GW1N-9C --vopt cst=gate.cst --freq 27 
    ```
    3. Pack => gowin_pack
    ```
        gowin_pack -d GW1N-9C -o gate.fs gate_pnr.json
    ```
    4. Load
    ```
        openFPGALoader -b tangnano9k gate.fs 
    ```

## Example 02 - Blink a LED every second
- Here we will have to use the clock in the FPGA to count the time passed.
- The crystal oscillator on the board can help with determining when 1 second has passed
- The crystal oscillator on the Tang Nano 9K is 27 MHz connected to pin 52
- 27MHz = 27,000,000ticks/sec

- "parameter" is a constant that does not change in the lifecycle of the program (It is similar to a const in C)
- So we do,
    ```verilog
        parameter ONE_SECOND = 27_000_000;      //TICKS = SECONDS * 27,000,000
    ```
to have a reference to 1 second, we count upto 27,000,000 using the clock pulses of a 27MHZ clock which will take 1 second
- So now we need to set up the counter using registers that count from 0 to (27,000,000 - 1) with every clock pulse.
    2^24 = 16,777,215
    2^25 = 33,554,432
- So we will be needing 25 bits for this, even though we will resetting the number back to 0 after (27,000,000 - 1), this will be our counter
- We also need 1 more bit to represent the state of the LED
    ```verilog
        reg [0:24] ticks = 0;
        reg           on = 0;
    ```
- Then we introduce condition statement
    ```verilog
        always @(posedge clk) begin
            if (ticks == ONE_SECOND - 1)begin   //When counter reaches (27,000,000 - 1)
                ticks <= 0;     //Reset ticks to 0, "<=" can be read as becomes at the next tick
                on    <= ~on;   //Flip the bit at on
            end else begin
                ticks <= ticks + 1;     //If the above condition is not met add +1 to ticks every positive clock edge
            end
        end
    ```
## Example 3 -Move the blinking light to another LED (LED sequence)
- Here every 1/6th second the LED changes to the next LED on the line.
- For implemnting the sequencing a register containing 6 bits was used, where a shifting bit each 1/6th of second was used to determine what LED should be turned on
- For this circular bit shifting, concatnation was the technique used
    ```verilog
        reg [5:0] led_state  = 6'b000001;   //led_state is a register with the bit pattern 000001
        led_state <= {led_state[4:0], led_state[5]};    //concatnation to create circular bit shifting to the left
    ```
- How concatnation helped with circular bit shifting to the left
    Suppose;
        led_state = 100001
        led_state[4:0] = 00001
        led_state[5]   = 1
        {00001, 1}     = 000011

        led_state[4:0] = 00011
        led_state[5]   = 0
        {00001, 1}     = 000110

- Why just left shifting (led_state << 1) doesnt work
    Suppose;
        led_state      = 100001     //Use loose the 1 on the 5th bit
        led_state << 1 = 000010
        led_state << 1 = 000100
        led_state << 1 = 001000
        led_state << 1 = 010000
        led_state << 1 = 100000
        led_state << 1 = 000000

- Then we can assign the ledN to the proper led_state[N] so that the bit at that position demostrate the specific LED to be turned on

## Example 04
- Building on example 03 now we want to chnage the speed of the LED sequence with a button press, (Using 2 buttons, 1 speed for each)
- So now our program needs to change variables at runtime
+-------------+-------------------------------------------------------+
| Declaration |                       Purpose                         |
+-------------+-------------------------------------------------------+
| localparam  | A constant determined during elaboration              |
| parameter   | A configurable constant determined during elaboration |
| reg         | A variable that can hold state (memory)               |
| wire        | A signal representing a connection between logic      |
+-------------+-------------------------------------------------------+
- Neither parameter nor localparam is something you can change while your FPGA is running.
- So we will go through a wire instead, so it can act like a varibale that can be changed during runtime
- We will also use a ternary opertor to assign the wire the correct speed continuously during runtime
    ```verilog
        localparam [24:0] TICKS_PER_STEP_FAST = 25'd4_500_000;
        localparam [24:0] TICKS_PER_STEP_SLOW = 25'd27_000_000; 
        reg speed=0;
        wire [24:0] ticks_per_step;

        assign ticks_per_step <= speed?TICKS_PER_STEP_FAST:TICKS_PER_STEP_SLOW;     //if speed=1;then TICKS_PER_STEP_SLOW, if speed!=1 TICKS_PER_STEP_FAST, basically defining a MUX
    ```
    - Technically what we are building here is a MUX
    - TICKS_PER_STEP_FAST and TICKS_PER_STEP_SLOW are the two inputs into the MUX
    - Speed is the register what decides what input to use
    - ticks_per_step is the output of the MUX

                    TICKS_PER_STEP_FAST (constant) ---|\
                                                      | |--- ticks_per_step (wire)
                    TICKS_PER_STEP_SLOW (constant) ---|/
                                                       |
                                                     speed
                    
    - So the conditonals are done within the "always" block so that each positive clock edge produces a different condition according to the pressed buttons
    - Change the bit stored in the speed register with respect which button was pressed btn1=>speed=0 and btn2=>speed=1
    ```verilog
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
            ticks <= 25'd0;     //Reset ticks if it reached the required ticks
            led_state <= {led_state[4:0], led_state[5]};
        end
        else begin
            ticks <= ticks + 1'b1;
        end
    end
    ```
