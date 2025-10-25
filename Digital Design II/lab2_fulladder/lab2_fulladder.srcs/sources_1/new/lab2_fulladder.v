`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/16/2025 11:28:32 PM
// Design Name: 
// Module Name: lab2_fulladder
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


module lab2_fulladder(input a, b, cin,
output wire  sum,carry
 );

 assign sum=(a^b)^cin;
 assign carry=((a^b)&cin)|(a&b);
 
endmodule

