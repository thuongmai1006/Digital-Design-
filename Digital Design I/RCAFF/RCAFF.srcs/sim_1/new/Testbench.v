`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/01/2024 08:20:54 AM
// Design Name: 
// Module Name: Testbench
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Testbench();
    reg clk;
    reg rst;
    reg count;
    wire [3:0] out;

    // Instantiate the counter module
    D_flipflop_RCA uut (
        .clk(clk),
        .rst(rst),
        .count(count),
        .out(out)
    );

    // Generate clock signal
    always #5 clk = ~clk;

    initial begin
        // Initialize signals
        clk = 0;
        rst = 0;
        count = 0;

        // Test case 1: Reset the counter
        #10 rst = 0; // Apply reset
        #10 rst = 1; // Release reset
        #10 count = 1; // Enable counting
        #50; // Wait to see counter increments

        // Test case 2: Stall the counter
        #10 count = 0; // Stall counting
        #20; // Wait for counter to stall
        
        // End simulation
        $finish;
    end
endmodule

