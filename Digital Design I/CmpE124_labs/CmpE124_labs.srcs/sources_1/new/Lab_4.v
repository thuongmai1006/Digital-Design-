`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/09/2024 02:05:18 PM
// Design Name: 
// Module Name: Lab_4
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 3x1 MUX
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Lab_4(out, A, B,C, sel1,sel2);
input A, B,C,sel1, sel2;
output out;
wire out1, out2, out3, out4, out5, out;
not (nsel1, sel1);
not(nsel2,sel2);

and (out1, A, nsel1);
and (out2,B,nsel2);
and (out3,C,sel1);
and (out4,out1,nsel2);
and (out5, out2, sel2);
or(out,out3,out4,out5);
endmodule

    

