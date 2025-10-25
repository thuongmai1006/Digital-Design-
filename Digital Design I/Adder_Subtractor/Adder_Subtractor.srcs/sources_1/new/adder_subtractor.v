`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/16/2024 09:47:19 PM
// Design Name: 
// Module Name: adder_subtractor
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


module adder_subtractor(
output [3:0]sum,
output carry,
input [3:0]A,B,
input sel);

wire c0,c1,c2;
wire x0,x1,x2,x3,cin;

mux2to1 CarryIn(0,1,sel,cin);

xor(x0, B[0], cin);
xor(x1, B[1], cin);
xor(x2, B[2], cin);
xor(x3, B[3], cin);

FA adder1 (sum[0],c0,A[0],x0,cin);
FA adder2 (sum[1],c1,A[1],x1,c0);
FA adder3 (sum[2],c2,A[2],x2,c1);
FA adder4 (sum[3],carry,A[3],x3,c2);



endmodule

module FA( output s,co,
input a,b,cin);
wire w1,w2,w3;
xor(s,a,b,cin);
and(w1,b,cin);
and(w2,a,b);
and(w3,a,cin);
or(co,w1,w2,w3);

endmodule

module mux2to1(
input A,B,sel,
output out);

wire out1, out2;
not(seln,sel);
and (out1,A, seln);
and (out2,B, sel);
or (out,out1, out2);
endmodule
