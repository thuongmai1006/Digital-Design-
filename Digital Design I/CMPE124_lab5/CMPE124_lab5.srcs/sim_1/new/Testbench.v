`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/30/2024 01:59:01 PM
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


module Testbench( );
reg s,r;
wire q,qbar;
integer clock =1 ;
lab5_latch latch(.S(s),.R(r),.Q(q),.Qbar(qbar));

initial begin
s=0;r=0;
#clock 
s=0;r=1;
#clock 
s=1;r=0;
#clock 
s=1;r=1;
#clock 
$finish();
end
endmodule
