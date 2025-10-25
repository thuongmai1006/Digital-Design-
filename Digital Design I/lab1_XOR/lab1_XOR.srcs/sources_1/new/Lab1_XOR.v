`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/04/2025 01:52:34 PM
// Design Name: 
// Module Name: Lab1_XOR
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


module Lab1_XOR(input a,b, 
output f);
wire w1,w2,w3,abar,bbar;
not (abar,a);
not (bbar,b);
and (w1,a,bbar);
and (w2,b,abbar);
or(w3,w1,w2);
endmodule
