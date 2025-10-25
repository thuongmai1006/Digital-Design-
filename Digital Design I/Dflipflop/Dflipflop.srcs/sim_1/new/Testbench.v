`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2024 03:14:20 PM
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

reg d=1'b0, clk=1'b0, e;
wire   q;
wire  qbar ;
wire Y,Z;

localparam delay = 1;
D_flip_flop #(.delay(delay))dff(.d(d),.clk(clk),.enable(e),
 .q(q),
.qbar(qbar),.Y(Y),.Z(Z));

initial begin
d=0;e=0;
#10 e=1;
#10 d=1;e=0;
#10 e=1;
#10 d=0;e=0;
#10 e=1;
#10 d=1; e=0;
#10 e=1;
#10 $finish();
end

always begin 
#5 clk=~clk;
end

endmodule
