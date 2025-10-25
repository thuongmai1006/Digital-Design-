`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/22/2025 12:07:16 PM
// Design Name: 
// Module Name: ALUdesign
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


module ALUdesign(input [31:0] A, B, input [2:0]F, output reg [31:0]Y, output [31:0] sum, BB, output reg OV, wire zero);

assign BB = F[2]? ~B :B; //mux
assign sum = A + BB + F[2];

always @ (*) begin 
case (F[1:0])
2'b00 : Y =  A & BB;
2'b01: Y = A | BB;
2'b10: Y <= sum; 
2'b11: Y <= sum[31]; 
endcase 
end 

assign zero = (Y== 32'h00000000);

always @ (*) begin 
case (F[2])
1'b0: OV = (A[31] & B[31] & ~sum[31]) | (~A[31] & ~B[31] & sum[31]);
1'b1: OV = (~A[31] & B[31] & sum[31]) | (A[31] & ~B[31] & ~sum[31]);
default: OV =1'b0;
endcase
end 
endmodule
