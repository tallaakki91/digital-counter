`timescale 1ns/1ps

module digital_counter_tb;

    reg clk;
    reg reset;
    wire [3:0] count;

    // Instantiate the counter
    digital_counter uut (
        .clk(clk),
        .reset(reset),
        .count(count)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test sequence
    initial begin
        $dumpfile("digital_counter.vcd");
        $dumpvars(0, digital_counter_tb);

        // Apply reset
        reset = 1;
        #10;

        // Release reset
        reset = 0;

        // Allow counter to run
        #180;

        // Finish simulation
        $finish;
    end

    // Display values
    initial begin
        $monitor("Time = %0t ns | Reset = %b | Count = %d",
                 $time, reset, count);
    end

endmodule