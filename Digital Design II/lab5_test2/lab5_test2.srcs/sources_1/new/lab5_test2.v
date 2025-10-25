`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/10/2025 10:24:53 PM
// Design Name: 
// Module Name: lab5_test2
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


module lab5_test2(A,B,Cin,Sum,GG,PG, Cout);

input Cin;
input [3:0]A,B;
 wire [3:0]P,G;
 output wire [3:0] Sum;
 wire [3:0] Carry;
output PG, GG, Cout;
 
GP_Full_Adder Adder1( A[0],B[0],Cin,G[0],P[0],Sum[0],Carry[0]);
GP_Full_Adder Adder2( A[1],B[1],Carry[0],G[1],P[1],Sum[1],Carry[1]);
GP_Full_Adder Adder3( A[2],B[2],Carry[1],G[2],P[2],Sum[2],Carry[2]);
GP_Full_Adder Adder4( A[3],B[3],Carry[2],G[3],P[3],Sum[3],Carry[3]);

CLA_logic adder(G[3:0],P[3:0],Cin,PG, GG,Cout);
endmodule

module GP_Full_Adder( A,B,Cin,G,P,Sum, Carry);
input A,B,Cin;
output  G,P,Sum, Carry;
assign P = A ^ B;
assign G = A & B;
assign Carry = (P & Cin)| G; 
assign Sum = P ^ Cin ;

endmodule
module CLA_logic(G,P,Cin,PG,GG,Cout);
input [3:0]G,P;
input Cin;
output PG,GG,Cout;
assign GG= ((((((P[1]&G[0])|G[1])&P[2])|G[2])&P[3])|G[3]);
assign PG = P[0]&P[1]&P[2]&P[3];
assign Cout= (PG&Cin)| GG;

endmodule
