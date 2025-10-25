`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2024 11:13:10 AM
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

//reg d, clk, rst;
//wire q_tb;
reg d=1'b0, clk=1'b0,rst, e;
wire  q_top, q, q_bot;
wire qbar_top, qbar, qbar_bot;
wire Y,Z;
wire onebit_out;


onebit_reg unittest(.sel(d), .clk(clk), .rst(rst), .out2(onebit_out));

always begin  
 #10 clk=~clk;
 end 
 initial begin 
/*c=0;
rst=1; d=0;
#10 d=1;
#10 d=0;
#10 d=1;
// continuous trial
#10 rst=0; d=0;
#10 d=1;
#10 d=0;
#10 d=1;*/
//alternative test case
clk=0;
rst=1; d=0;

//$monitor ("At time %t, reset=%b, d=%b, q=%b", $time, rst,d,q);
//test 1
#10
rst=0;d=1; // q=0 reset state
//test 2
#10 rst =1; d=0; //expect q=1 reset =1, follow d state on clk
#10 d=1; // q=0, follow d on clk edge
//test 3
#10 rst=0;d=0;
#10 d=1; // reset to q=0
//test 4
#10 rst=1;d=0; // deactivate reset and set d=1, q=1 follow d on clock edge
#10 d=1; // q=0

#10$finish;
end 
endmodule


