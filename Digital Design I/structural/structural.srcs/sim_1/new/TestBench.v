`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/09/2024 10:37:26 PM
// Design Name: 
// Module Name: TestBench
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


module MooreMachine_tb;

// Declare the testbench signals
reg clk;        // Clock input
reg rst;        // Reset input
reg in;         // Input to the state machine
wire out;       // Output of the state machine
wire [1:0] present; // Current state of the state machine

// Instantiate the MooreMachine module
MooreMachine uut (
    .clk(clk),
    .rst(rst),
    .in(in),
    .out(out),
    .present(present)
);

// Clock generation
always begin
    #5 clk = ~clk; // Clock period of 10 units (5 units for half period)
end

// Test sequence
initial begin
    // Initialize inputs
    clk = 0;
    rst = 0;
    in = 0;

    // Apply reset
    $display("Applying Reset");
    rst = 1;  // Apply reset
    #10;      // Wait for a few clock cycles
    rst = 0;  // Deassert reset

    // Test input sequence and state transitions
    $display("Testing with input sequence: 001110");
    
    // Apply the input sequence and check the state machine output
    in = 0; #10;  // Present = a, output = 001
    in = 0; #10;  // Present = a, output = 001
    in = 1; #10;  // Present = b, output = 010
    in = 1; #10;  // Present = c, output = 011
    in = 1; #10;  // Present = d, output = 100
    in = 0; #10;  // Present = d, output = 100
    in = 1; #10;  // Present = b, output = 010
    in = 0; #10;  // Present = b, output = 010

    // Complete the test
    $finish;
end

// Monitor the output during simulation
initial begin
    $monitor("At time %t, present = %b, out = %b, in = %b", $time, present, out, in);
end

endmodule



