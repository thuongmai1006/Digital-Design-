`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/02/2024 03:28:33 PM
// Design Name: 
// Module Name: lab4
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

// reg is for testbench input
// wire is for the output 
module lab4(out, A,B, sel);
input A,B,sel;
output out;
wire out1, out2; // outputt
not (seln, sel);
and (out1, A, sel);
and (out2, B, sel);
or (out, out1, out2);

endmodule
