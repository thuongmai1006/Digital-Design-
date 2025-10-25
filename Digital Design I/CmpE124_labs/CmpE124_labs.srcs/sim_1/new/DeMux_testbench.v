//timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/09/2024 03:34:59 PM
// Design Name: 
// Module Name: DeMux_testbench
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

//This is for 3x1 demux
module DeMux_testbench();
reg in, s1,s2;
wire a,b,c;
Demux2x1 DeMux (.In(in), .sel1(s1),.sel2(s2),.A(a),.B(b),.C(c));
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
$finish();
end
endmodule
