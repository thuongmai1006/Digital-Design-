`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/21/2024 03:45:09 AM
// Design Name: 
// Module Name: onebit_register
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


module onebit_register( input d,
input clock, enable,
output wire Y,Z,
output reg Q, Qbar,
output wire out);

 always @(posedge clock) begin 
 Q<=d;
 Qbar<=0;
 end 

assign Y= (enable) ? Q : 1'bz; 
assign Z= (enable)? Qbar : 1'bz;
assign out=(enable)? Y:Z;
  
endmodule
