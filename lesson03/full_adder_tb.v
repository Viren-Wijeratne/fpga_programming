/* 
* This file is a module called the test bench where the performance of the original program can be simulator using the extra information from this file
* We are using icarusverilog to simulate the program and GTKwave/synth to show the results
* This test bench file specifies what goes in and what we are expecting as a result (output)
* A test bench is a closed world. It holds the circuit and everything asssociated with it
* The test bench will be adding as the buttons for the program, automatically buttons will be pressed in several specified configurations and the output will be saved and presented
*/

`timescale 1ns/1ns
module full_adder_tb;
    reg a;      //Notice: No ports
    reg b;
    reg carry_in;
    wire sum;
    wire carry_out;

//Connecting full_adder from full_adder.v to dut
full_adder dut(     // Placing a module inside another module, This is called an instance, dut = device under test
    .a     (a),     //a of the half added is connected to the a in the test bench
    .b     (b),     // What we are doing here is wiring up half_adder and dut together
    .carry_in (carry_in),
    .sum   (sum),
    .carry_out (carry_out)
);

integer i;
reg [1:0] expected;     // the answer, as a two-bit number
integer errors = 0;

//What we want the simuation to perform
initial begin   //initial = do this at the beginning of the simulation 
    $dumpfile("full_adder_tb.vcd");
    $dumpvars(0, full_adder_tb);
    $display("a + b + carry_in = carry_out sum");

// i counts from 0 to 7. Its three bits give us the eight possible inputs.
    for (i=0; i<8; i=i+1)begin      //Verilog has no i++
        a = i[2];
        b = i[1];
        carry_in = i[0];
        //The expected values are calculated by verilog and is compared against the circuits output values
        expected = a + b + carry_in;
        #10;
        $display("%b + %b + %b = %b%b", a, b, carry_in, carry_out, sum);
        if({carry_out, sum} !== expected)begin
            $display("            ^ wrong, expected %b", expected);
            errors = errors + 1;
        end
    end

    if(errors == 0)begin
        $display("PASS: full_adder, 8 additions checked");
        $finish;
    end 
    else begin
        $display("FAIL: full_adder, %0d wrong addition(s) out of 8", errors);
        $fatal;
    end
end
endmodule

// Compile testbench and circuit together: 
//    iverilog -o full_adder_tb.vvp full_adder_tb.v full_adder.v
// Run Simulation:
//  vvp full_adder_tb.vvp
// Show the result in GTKwave: Remember to insert the necessary inputs and outputs from the right-hand tab
//  gtkwave full_adder_tb.vcd