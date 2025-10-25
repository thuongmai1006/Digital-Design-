`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/16/2024 08:23:47 PM
// Design Name: 
// Module Name: FA_TestBench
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


module FA_TestBench();
reg [3:0]a,b;

wire [3:0] s;
wire Cout;

full_adder RippleAdder(.sum(s),.carry(Cout),.A(a),.B(b),.cin(0));
integer i=0, j=0;
initial begin 
 a=0; b=0;
 for (i=0;i<16;i=i+1) begin
    for (j=0; j<16;j=j+1) begin
    #10 a=a+1;
    end
    #10 b=b+1;
    end
    $finish ();
    end 
    endmodule
    


