`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/18/2025 11:07:14 PM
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
reg clk=1'b0, rst,d;
wire J,K;
wire q, qbar;
question2 JK(.clk(clk), .rst(rst),.d(d),.q(q), .qbar(qbar),.J(J),.K(K));

always begin  
 #5 clk=~clk;
 end

initial begin
clk=1; rst=1; d=0;
#5 rst=0; d=0;
#5 d=1;
#5 d=0;
#5 d=1;
#5 $finish();
end
endmodule
