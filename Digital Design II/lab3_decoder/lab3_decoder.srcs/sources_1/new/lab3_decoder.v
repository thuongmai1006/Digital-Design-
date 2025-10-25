`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/18/2025 10:07:09 PM
// Design Name: 
// Module Name: lab3_decoder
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


module lab3_decoder(input w,x,y,z,
output wire g,f,e,d,c,b,a
 );
assign g =((x|(~y)) & ((~x)|y)) &( (~w) & (z|(~y))) ;
assign f=(~w|~y)&(~w|x)&(~x|~y|z)&(w|~x|y)&(w|y|z);
assign e =(~w|~x)&(x|z)&(~y|z)&(~w|~y);
assign d= (w|x|z)&(x|~y|~z)&(~x|~y|z)&(~x|y|~z)&(~w|y|z);
assign c=(y)&(~(w^x))&(w|~z);
assign b= (w|y|z)&(x|z)&(~y|~z|w)&(w|x)&(~w|y|~z);
assign a = (~y|z)&(z|x)&(~x|~y)&(~x|w|~z)&(x|~y|w)&(~w|x|y);
endmodule




//assign g = ((~w)&~(x^y)&(((~y)&(~x))|z));
//assign f = (~(x^y)&z&(~w))| (w&(~y)&x) | ((~w)&y&(~x));
//assign e = (((~w)&z) | ((~w)&x&(~y)) | (z&(~x)&(~y)));
//assign d = ((~(x^y))&z) | ((~w)&x&(~y)&(~z)) | (w&(~x)&y&(~z));
//assign c = ((~w)&(~x)&y&(~z)) | (w&x&(~y)&(~z)) | ((w)&(x)&y);
//assign b = (x&y&(~z)) | (w&y&z) | (w&x&(~z))|((~w)&x&(~y)&z);
//assign a = (((~y)&(x^z)&( (x&(~z))|(~w) )) | (w&(x^y)&((x&(~y))|z)));

