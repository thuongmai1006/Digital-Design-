`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2024 08:34:28 AM
// Design Name: 
// Module Name: D_flip_flop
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


module D_flip_flop( input D,C,
                    output Q, Qbar);
 wire  Dbar,S, R, w1,w2;

 not (Dbar, D);
 nand (S, Dbar, C);
 nand (R, D, C);
 nand (w1,S, w2);
 nand (w2, R, w1);
assign Q=w1;
assign Qbar=w2;

endmodule
