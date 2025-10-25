`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/17/2025 12:21:22 PM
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


module testbench( );
reg clk=1'b0, rst;
reg [1:0] AB;
wire Z;
wire [1:0] state, nextstate;
question3 transistion(.clk(clk),.rst(rst),.AB(AB),.Z(Z),.state(state),.nextstate(nextstate));
always begin 
#2.5 clk=~clk;
end
initial begin
clk=1; rst=1;AB=2'b00;
#5rst=0;
#1 AB=2'b00;
#5
AB=2'b10; #10
AB=2'b00; #6
AB=2'b01; #6
 AB=2'b11;#9
 AB=2'b01;#5


 $finish();
end 
endmodule
