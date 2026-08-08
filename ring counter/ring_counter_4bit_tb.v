`timescale 1ns/1ps

module ring_counter_4bit_tb;

    reg clk;
    reg reset;
    wire [3:0] q;

    ring_counter_4bit uut (
        .clk(clk),
        .reset(reset),
        .q(q)
    );

    always #5 clk = ~clk;

    initial begin
        $monitor("Time=%0t | Reset=%b | Q=%b",
                 $time, reset, q);

        clk = 0;
        reset = 1;

        #10 reset = 0;

        #50;

        reset = 1;
        #10;

        $finish;
    end

endmodule