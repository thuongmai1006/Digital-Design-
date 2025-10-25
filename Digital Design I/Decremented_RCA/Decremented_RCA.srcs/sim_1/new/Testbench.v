`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/01/2024 08:48:13 AM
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


module TestBench( );
reg clk,count, rst;
wire [3:0]out;


D_flipflop_RCA unittest(.clk(clk), .rst(rst),.count(count),.out(out));
always begin  
 #5 clk=~clk;
 end 
initial begin
        clk = 0;rst = 0;count = 0;
        // Test 1: reset and disable reset. Enable counting 
        #10 rst = 0; 
        #10 rst = 1; 
        #10 count = 1;
        #140 
        //Test 2: Stall the counter 
        #10 count = 0; 
        #30; 
        #10 count =1;
        #40;
        #10 rst=0;
        #20
        #10 rst=1; count=1;
        #50
        #10 rst =1;count=0;
        #20
        #10 rst=0;
 
        $finish;
end



endmodule
