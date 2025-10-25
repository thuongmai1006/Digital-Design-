`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/25/2024 09:30:33 AM
// Design Name: 
// Module Name: TestBench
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

`timescale 1ns / 1ps

//////////////////////////////////////////////////////////////////////////////////
// Testbench for D_flipflop_RCA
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
 
        $finish;
end

endmodule
