`include "TCD.v"
`timescale 1ns / 1ps

module tb;

    reg clk;
    reg rst;

    wire hsync;
    wire vsync;
    wire activedraw;
    wire [2:0] rgb;

    timing_and_color_driver dut(clk, rst, activedraw, hsync, vsync, rgb);

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        rst = 0;
        #1000;
        rst = 1;
        #100
        rst = 0;
        
        // 1 Frame = 800 * 525 clocks * 40ns = 16.8 ms
        $display("Simulating 1 Full Frame (approx 17ms)");
        #17000000; 
        
        $display("Simulation Finished");
        $finish;
    end

endmodule