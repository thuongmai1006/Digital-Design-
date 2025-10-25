`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/16/2024 05:16:30 PM
// Design Name: 
// Module Name: lab4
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


module lab4(
input A,B,Cin,
output S,Cout
);

wire w1, w2,w3;

xor(w1, A,B);
xor (S,w1, Cin);
and(w2, A,B);
and(w3,w1,Cin);
or(Cout, w2, w3);

endmodule;


module addersecondcomplement( a1,a2,a3, a4, b1,b2,b3,b4,sel, Cout1, Cout2, Cout3, Cout4, COUT);

input  a1, b1, a2,b2,a3,b3,a4,b4,sel;
output  Cout1, Cout2, Cout3, Cout4, COUT;
wire W1,W2,W3,cin,b1in,b2in,b3in,b4in;

mux2x1 CarryIn(0,1,sel,cin);

xor(b1in,b1,cin);
xor(b2in,b2,cin);
xor(b3in,b3,cin);
xor(b4in,b4,cin);

lab4 adder1(a1,b1in,cin,Cout1,W1);
lab4 adder2(a2,b2in,W1,Cout2, W2);
lab4 adder3(a3,b3in,W2,Cout3, W3);
lab4 adder4(a4,b4in,W3,Cout4,COUT);

endmodule;

module mux2x1 ( 
input A,B,sel,
output out);

wire out1,out2,seln;
not(seln,sel);
and (out1,A,sel);
and(out2,B,seln);
or (out,out1,out2);
endmodule;
