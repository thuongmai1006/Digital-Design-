`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/21/2024 02:19:30 AM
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
reg d=1'b0, clk=1'b0, sel;
wire onebit_out, qbar, q;
onebit_reg unittest(.sel(sel),.d(d), .clk(clk),.Y(q), .Z(qbar), .out1(onebit_out));
always begin  
 #5 clk=~clk;
 end 
 
initial begin 
clk=0; d=0;sel=0;
#10 sel=1;
//test1
#10 d=1;sel=0; 
#10 sel=1; 
//test 2
#10 d=0;sel=0;
#10 sel=1;
//test3
#10 d=1;sel=0;
#10 sel=1;

#10 $finish();
end
endmodule

