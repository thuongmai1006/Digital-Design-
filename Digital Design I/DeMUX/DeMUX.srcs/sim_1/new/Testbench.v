`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/18/2024 07:57:37 PM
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

reg in, s1,s2;
wire a,b,c;
Demux_2x1 DeMux3to1(.In(in), .sel1(s1),.sel2(s2),.A(a),.B(b),.C(c));
initial begin
in=0; s1=0; s2=0;
#10
in=0; s1=0;s2=1;
#10
in=0; s1=1;s2=0;
#10
in=0; s1=1;s2=1;
#10
in=1; s1=0;s2=0;
#10
in=1; s1=0;s2=1;
#10
in=1; s1=1;s2=0;
#10
in=1; s1=1;s2=1;
#10
$finish();
end
endmodule

/*reg in, SEL;
wire a,b;
Demux_2x1 DeMux(.In(in), .sel(SEL),.out1(a),.out2(b));
initial begin
in=0; SEL=0;
#10
in=0; SEL=1;
#10
in=1; SEL=0;
#10
in=1; SEL=1;
#10
$finish();
end
endmodule*/


