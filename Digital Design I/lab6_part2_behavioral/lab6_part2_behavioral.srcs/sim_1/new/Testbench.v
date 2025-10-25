`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/21/2024 04:03:55 AM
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
reg d=1'b0, clk=1'b0, en;
wire onebit_out, q, qbar;
onebit_register unittest(.d(d), .clock(clk),.enable(en),.Y(q), .Z(qbar), .out(onebit_out));
always begin  
 #5 clk=~clk;
 end
initial begin 
clk=0; d=0;en=0;
#10 en=1;

#10 d=1;en=0; 
#10 en=1; 

#10 d=0;en=0;
#10 en=1;

#10 d=1;en=0;
#10 en=1;

#10 $finish();
end
endmodule
