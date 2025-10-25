`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/16/2024 03:32:29 PM
// Design Name: 
// Module Name: onebit_rippleadder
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


module onebit_rippleadder(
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


module bit_adding( a1,a2,a3, a4, b1,b2,b3,b4, Cout1, Cout2, Cout3, Cout4, COUT);

input  a1, b1, a2,b2,a3,b3,a4,b4;
output  Cout1, Cout2, Cout3, Cout4, COUT;
wire W1,W2,W3;
onebit_rippleadder adder1(a1,b1,0,Cout1,W1);
onebit_rippleadder adder2(a2,b2,W1,Cout2, W2);
onebit_rippleadder adder3(a3,b3,W2,Cout3, W3);
onebit_rippleadder adder4(a4,b4,W3,Cout4,COUT);

endmodule;




