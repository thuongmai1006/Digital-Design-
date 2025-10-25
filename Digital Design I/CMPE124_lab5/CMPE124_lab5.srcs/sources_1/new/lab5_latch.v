
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/30/2024 01:57:36 PM
// Design Name: 
// Module Name: lab5_latch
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

`timescale 1ns / 1ps
module lab5_latch( 
           input S, R,
           output Q, Qbar);
           integer delay=3   ;
   nand  #delay nand1(Q,S,Qbar);
   nand  #delay nand2(Qbar,R,Q);
endmodule
