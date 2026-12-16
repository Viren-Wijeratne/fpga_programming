`timescale 1ns/1ns
module adder4_tb;
    reg [3:0] a;
    reg [3:0] b;
    reg carry_in;
    wire [3:0] sum;
    wire carry_out;

adder4 dut(
    .a          (a),
    .b          (b),
    .carry_in   (carry_in),
    .sum        (sum),
    .carry_out  (carry_out)
);

wire [4:0] result;
assign result = {carry_out, sum};

integer first;
integer second;
integer carry;
integer checked = 0;
integer errors = 0;

// Do one addition and print it in decimal
task show;
    input [3:0] in_a;
    input [3:0] in_b;
    begin
        a = in_a;
        b = in_b;
        carry_in = 0;
        #10;
        $display("%2d + %2d = %2d", a, b, result);
    end
endtask

initial begin
    $dumpfile("adder4_tb.vcd");
    $dumpvars(0, adder4_tb);

    //As the adding the total of 131,072 and showing all the results of them is tedious to check errors for we choose some random numbers (less than 256) additions 
    show (1, 1);
    show (2, 9);
    show (5, 5);
    show(10, 6);   // Answer needs a 9th bit (carry_out)

    //the waveform stops here (shows reults of the above calculations) but the tests go on
    $dumpoff;

    // Now all of them: 256 values for a, 256 for b, and carry_in at 0 or 1.
    // We compare each answer with what Verilog's own + gives.
    for(first=0; first<16; first=first+1)begin
        for(second=0; second<16; second=second+1)begin
            for(carry=0; carry<2; carry=carry+1)begin
                a = first;
                b = second;
                carry_in = carry;
                #10;
                checked = checked + 1;
                if(result !== first + second + carry)begin
                    errors = errors + 1;
                    if(errors <= 10)begin
                        $display("wrong; %0d + %0d + %0d gave %0d", first, second, carry, result);
                    end
                end
            end
        end
    end

    if(errors==0)begin
        $display("PASS: adder4, %0d additions checked", checked);
        $finish;
    end
    else begin
        $display("FAIL: adder4, %0d wrong addition(s) out of %0d", errors, checked);
        $fatal;
    end
end

endmodule