`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/04/2024 02:02:56 PM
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


module TestBench();
reg in, clk=1'b0, rst;
wire [2:0]out;
wire [1:0] present, next;
MooreMachine transition (.clk(clk),.rst(rst),.in(in),.out(out),.present(present),.next(next));
always begin 
#2 clk=~clk;
end
initial begin
clk=1; in=0; rst=0;
#10 rst=1;in =1;
#20
#10 in=0;rst=0;
#10 in=1;rst=1;
#10 in=0;rst =1;
#10 rst=0;

#10 rst=0;
#10 $finish();
end 

endmodule
