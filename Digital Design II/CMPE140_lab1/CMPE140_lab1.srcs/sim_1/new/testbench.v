`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/28/2025 02:37:47 PM
// Design Name: 
// Module Name: testbench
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


module testbench;
wire [31:0]out;
reg clk=1'b1, en, load_cnt;
factorial countdown(.clk(clk), .en(en),.load_cnt(load_cnt));
initial begin 
clk=1;
forever #5 clk =~clk;
end  
initial begin 
#10 en =0;
#10 en =1;
#50 en =0;
$finish;
end
endmodule
