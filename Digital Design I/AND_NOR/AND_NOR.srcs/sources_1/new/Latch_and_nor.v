
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/30/2024 03:59:36 PM
// Design Name: 
// Module Name: Latch_and_nor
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
module Latch_and_nor(
input S,R,E,
output Q, Qbar);
integer delay=0;
wire S2, R2;
and #delay(R2,R,E);
and #delay(S2,S,E);
nor #delay(Q,R2,Qbar);
nor #delay(Qbar,S2,Q);
endmodule
