`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/16/2024 03:34:36 PM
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
reg [0:7] i;
reg ar1,br1,ar2,br2,ar3,br3,ar4,br4;
wire C1, C2, C3, C4, C;

bit_adding myadding(.a1(ar1), .a2(ar2),.a3(ar3),.a4(ar4),.b1(br1),.b2(br2),.b3(br3),.b4(br4),
.Cout1(C1), .Cout2(C2),.Cout3(C3), .Cout4(C4), .COUT(C));
initial begin
    for(i=0; i<256;i=i+1) begin
    {ar4,br4,ar3,br3,ar2,br2,ar1,br1} = i;
    #1;
end
$finish();
end
endmodule
