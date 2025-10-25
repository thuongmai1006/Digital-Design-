`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/04/2025 01:53:07 PM
// Design Name: 
// Module Name: testbench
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


module testbench;
reg a, b, f;
Lab1_XOR gate (.a(a),.b(b),.f(f));

initial begin 
a=0;b=0;
a=0;b=1;
a=1;b=0;
a=1;b=1;
$finish;
end
endmodule
