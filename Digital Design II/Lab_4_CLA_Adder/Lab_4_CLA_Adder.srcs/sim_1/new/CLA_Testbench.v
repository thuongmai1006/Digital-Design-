`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/03/2025 06:23:07 PM
// Design Name: 
// Module Name: CLA_Testbench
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


module CLA_Testbench();
reg [3:0] A,B;
reg Cin;
wire GG,PG;
wire [3:0] Sum; 
wire Cout;
CLA_Adder adder(.A(A),.B(B),.Cin(Cin),.GG(GG),.PG(PG),.Sum(Sum),.Cout(Cout));

//integer i=0, j=0;
initial begin 
 A=0;B=0;Cin=0;
//#10 Cin=1;
#10 A= 4'b1111; B=4'b0000;
#10 A= 4'b1000; B=4'b0101;
#10 A= 4'b0111; B=4'b0011;
 #10 Cin=0;
 #10 A= 4'b1011; B=4'b0100;
 #10 A= 4'b1111; B=4'b1101;
 #10 A= 4'b0001; B=4'b0001;
 #10 A= 4'b1001; B=4'b1001;
 #10 A= 4'b1110; B=4'b0001;
 #10 A= 4'b0101; B=4'b1000;
 #10 A= 4'b1010; B=4'b0100;
    #10
    /*
    integer i=0, j=0;
initial begin 
 A=0; B=0;Cin=0;
 for (i=0;i<16;i=i+1) begin
    for (j=0; j<16;j=j+1) begin
    #10 A=A+1;
    end
    #10 B=B+1;
    end
*/

$finish(); 
end
endmodule
