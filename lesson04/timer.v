module timer(
    input wire clk,
    output wire pulse
);

parameter PERIOD = 27_000_000;

reg [24:0] ticks = 0;

// Counter, goes upto PERIOD - 1     
always @(posedge clk)begin
    if(ticks == PERIOD -1)begin
        ticks <= 0;
    end
    else begin
        ticks <= ticks + 1;
    end
end

// The pulse is triggered when comparison (ticks == PERIOD -1) is true
assign pulse = (ticks == PERIOD -1);

endmodule

/*
assign pulse = (ticks == PERIOD -1);
- When 
    ticks == PERIOD -1  --> pulse = 1
    ticks != PERIOD -1  --> pulse = 0

*/