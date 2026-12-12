// This file is a module called the test bench where the performance of the original program can be simulator using the extra information from this file
// We are using icarusverilog to simulate the program and GTKwave/synth to show the results
// This test bench file specifies what goes in and what we are expecting as a result (output)
// A test bench is a closed world. It holds the circuit and everything asssociated with it
// The test bench will be adding as the buttons for the program, automatically buttons will be pressed in several specified configurations and the output will be saved and presented
`timescale 1ns/1ns
module half_adder_tb;
    reg a;      //Notice: No ports
    reg b;
    wire sum;
    wire carry;

//Connecting half_adder from half_adder.v to dut
half_adder dut(     // Placing a module inside another module, This is called an instance, dut = device under test
    .a     (a),     //a of the half added is connected to the a in the test bench
    .b     (b),     // What we are doing here is wiring up half_adder and dut together
    .sum   (sum),
    .carry (carry)
);

integer errors = 0;

//Add two bits, print the addition, and compare with the answer we expect

task check;     //In most languages this will be called a procedure
    input   in_a;
    input   in_b;
    input [1:0] expected;
    begin
       a = in_a;
       b = in_b;
       #10;     //Wait 10 units - Unit = 1ns 
       $display("%b + %b = %b%b", a, b, carry, sum);
       if({carry, sum} !== expected) begin  //concatnate carry with sum and check with expected
          $display("        ^wrong, expected %b", expected);
          errors = errors + 1;
       end
    end
endtask

//What we want the simuation to perform
initial begin   //initial = do this at the beginning of the simulation 
    $dumpfile("half_adder_tb.vcd");
    $dumpvars(0, half_adder_tb);

    check(0, 0, 2'b00);
    check(0, 1, 2'b01);
    check(1, 0, 2'b01);
    check(1, 1, 2'b10);

    if(errors == 0)begin
        $display("PASS: half_adder, 4 additions checked");
        $finish;
    end 
    else begin
        $display("FAIL: half_adder, %0d wrong addition(s) out of 4", errors);
        $fatal;
    end
end
endmodule

// Compile testbench and circuit together: 
//    iverilog -o half_adder_tb.vvp half_adder_tb.v half_adder.v
// Run Simulation:
//  vvp half_adder_tb.vvp
// Show the result in GTKwave: Remember to insert the necessary inputs and outputs from the right-hand tab
//  gtkwave half_adder_tb.vcd