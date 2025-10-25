`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/16/2024 08:08:15 PM
// Design Name: 
// Module Name: full_adder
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


module full_adder( sum, carry,A,B,cin,);
input [3:0]A,B;
input cin;
output [3:0]sum;
output carry;
wire c0,c1,c2;

FA adder1 (sum[0],c0,A[0],B[0],0);
FA adder2 (sum[1],c1,A[1],B[1],c0);
FA adder3 (sum[2],c2,A[2],B[2],c1);
FA adder4 (sum[3],carry,A[3],B[3],c2);


endmodule

module FA( output s,co,
input a,b,cin);
//assign s=a^b^cin;
//assign c=(a&b)|(b&cin)|(a&cin);
wire w1,w2,w3;
xor(s,a,b,cin);
and(w1,b,cin);
and(w2,a,b);
and(w3,a,cin);
or(co,w1,w2,w3);

endmodule



