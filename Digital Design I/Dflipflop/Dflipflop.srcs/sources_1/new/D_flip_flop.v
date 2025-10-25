`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2024 03:08:03 PM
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


module D_flip_flop #(parameter delay = 1 )
(
input d,
input   clk,
input  enable,
output   q_top,qbar_top, q, qbar, q_bot, qbar_bot, Y,Z
);



nand #delay(q_top, qbar_top, qbar_bot);
nand #delay(qbar_top, q_top, clk);

nand #delay(q_bot, qbar_top, clk, qbar_bot);
nand #delay(qbar_bot, q_bot, d);

nand #delay(q, qbar_top, qbar);
nand #delay(qbar, q, q_bot);

assign Y= (enable) ? q : 1'bz; 
assign Z= (enable)? qbar : 1'bz;
endmodule
