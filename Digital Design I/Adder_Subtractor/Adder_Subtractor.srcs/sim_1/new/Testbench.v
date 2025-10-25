`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/16/2024 10:22:44 PM
// Design Name: 
// Module Name: Testbench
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


module Testbench();
reg [3:0]a,b;
reg Sel;
wire [3:0] s;
wire Cout;

adder_subtractor sub(.sum(s),.carry(Cout),.A(a),.B(b),.sel(Sel)); //cin=1 for subtraction function and cin=0 for addition
integer i=0, j=0;
initial begin 
 a=0; b=0;Sel=1;
 for (i=0;i<16;i=i+1) begin
    for (j=0; j<16;j=j+1) begin
    #1 a=a+1;
    end
    #1 b=b+1;
    end
    $finish ();
    end 
    endmodule
    


