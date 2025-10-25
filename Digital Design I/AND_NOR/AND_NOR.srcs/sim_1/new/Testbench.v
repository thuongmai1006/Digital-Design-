`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/30/2024 04:03:25 PM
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
reg s,r,e;
wire q,qbar;
integer clock=5;
Latch_and_nor latch(.S(s),.R(r),.E(e),.Q(q),.Qbar(qbar));

initial begin

s=0;r=0;e=1;
#clock
s=0;r=1;e=1;
#clock
s=1;r=0;e=1;
#clock
s=1;r=1;e=1;
#clock
$finish();
end

endmodule
