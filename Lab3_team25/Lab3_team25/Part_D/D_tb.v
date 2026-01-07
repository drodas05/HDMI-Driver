`include "hdmi_controller.v"
`timescale 1ns / 1ps

module tb;

    reg clk;
    reg rst;

    wire hdmi_clk_p, hdmi_clk_n;
    wire [2:0] hdmi_tx_p, hdmi_tx_n;

    hdmi_controller dut(clk, rst, hdmi_tx_p, hdmi_tx_n, hdmi_clk_p, hdmi_clk_n);

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        rst = 0;
        #1000;
        rst = 1;
        #500
        rst = 0;
        
        // 1 Frame = 800 * 525 clocks * 40ns = 16.8 ms
        $display("Simulating 1 Full Frame (approx 17ms)");
        #17000000; 
        
        $display("Simulation Finished");
        $finish;
    end

endmodule