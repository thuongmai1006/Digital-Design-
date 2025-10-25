`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/22/2025 06:25:13 PM
// Design Name: 
// Module Name: priority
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


module priority(input [7:0]d,
output wire a,b,c );

assign a= d[4]+d[5]+d[6]+d[7];
assign b= d[2]+d[3]+d[6]+d[7];
assign c= d[1]+d[3]+d[5]+d[7];

endmodule
