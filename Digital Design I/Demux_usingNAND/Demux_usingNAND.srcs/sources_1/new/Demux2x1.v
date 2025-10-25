`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/18/2024 09:10:35 PM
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


module Demux2x1(In, sel, out1, out2);
input In, sel;
output out1, out2;
wire w1,w2;
not (nsel,sel);


nand(w1, In,sel);
not(out1, w1);

nand(w2, In,nsel);
not(out2,w2);


endmodule


