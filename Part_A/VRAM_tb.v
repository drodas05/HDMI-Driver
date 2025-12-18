`include "VRAM.v"
`timescale 1ns / 1ps

module VRAM_tb;
    reg clk;
    reg [13:0] address; 
    wire red, green, blue;
    integer i; 

    vram uut (
        .red(red), 
        .green(green), 
        .blue(blue), 
        .address(address), 
        .clk(clk)
    );

    // Clock 
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        address = 0;
        #20;

        for(i = 0; i < 16384; i = i + 1) begin
            address = i;
            #20;    
        end
        
        $finish;
    end

endmodule