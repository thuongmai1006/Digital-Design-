`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/18/2025 11:30:37 PM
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


module Testbench;
reg w,x,y,z;
wire a,b,c,d,e,f;
lab3_decoder decoding(.w(w),.x(x),.y(y),.z(z),.g(g),.f(f),.e(e),.d(d),.c(c),.b(b),.a(a));
initial begin 
w=0;x=0;y=0;z=0;
#10
w=0;x=0;y=0;z=1;
#10
w=0;x=0;y=1;z=0;
#10
w=0;x=0;y=1;z=1;
#10
w=0;x=1;y=0;z=0;
#10
w=0;x=1;y=0;z=1;
#10
w=0;x=1;y=1;z=0;
#10
w=0;x=1;y=1;z=1;
#10
w=1;x=0;y=0;z=0;
#10
w=1;x=0;y=0;z=1;
#10
w=1;x=0;y=1;z=0;
#10
w=1;x=0;y=1;z=1;
#10
w=1;x=1;y=0;z=0;
#10
w=1;x=1;y=0;z=1;
#10
w=1;x=1;y=1;z=0;
#10
w=1;x=1;y=1;z=1;
#10
$finish;
end 
endmodule
