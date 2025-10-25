`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/16/2025 11:29:08 PM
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
reg a,b,cin;
wire carry, sum;
lab2_fulladder fa(.a(a),.b(b),.cin(cin),.carry(carry),.sum(sum),.carry(carry));

initial begin 
a=0;b=0;cin=0;
#10
a=1;b=0;cin=0;
#10
a=0;b=1;cin=0;
#10
a=1;b=1;cin=0;
#10
a=0;b=0;cin=1;
#10
a=1;b=0;cin=1;
#10
a=0;b=1;cin=1;
#10
a=1;b=1;cin=1;
#10
$finish;
end
endmodule

