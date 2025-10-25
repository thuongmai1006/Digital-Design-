`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/16/2024 11:11:57 PM
// Design Name: 
// Module Name: TestBench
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


module TestBench();
reg a,b,SEL;
wire Out;
mux2to1 mux(.A(a),.B(b),.sel(SEL),.out(Out));
initial begin
a=0;b=0; SEL=0;
#10
a=0;b=0; SEL=1;
#10
a=0;b=1; SEL=0;
#10
a=0;b=1; SEL=1;
#10
a=1;b=0; SEL=0;
#10
a=1;b=0; SEL=1;
#10
a=1;b=1; SEL=0;
#10
a=1;b=1; SEL=1;
#10
$finish();
end
endmodule
