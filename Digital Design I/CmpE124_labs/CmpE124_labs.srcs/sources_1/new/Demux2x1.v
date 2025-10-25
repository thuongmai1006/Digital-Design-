//`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/09/2024 03:35:44 PM
// Design Name: 
// Module Name: Demux2x1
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

//This is for the 3x1 demux
module Demux2x1(In, sel1, sel2,A,B,C);
input In, sel1, sel2;
output A, B,C;
wire w1,w2,w4;

not(nsel_2, sel2);
not(nsel_1,sel1);
and (w1, In, nsel_1);
and (w2, In, sel1);
and(w3,In, sel2);
and(A, w1, nsel_2);
and(B,w2, nsel_2);

and(C, sel1, sel2);


endmodule




