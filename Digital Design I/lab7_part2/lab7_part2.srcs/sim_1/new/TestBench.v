`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2024 03:47:24 AM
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
reg  clk=1'b0, stop;
wire out;
wire [2:0] present, next;
counterdecoder transition (.clk(clk),.stop(stop),.out(out),.present(present),.next(next));
always begin 
#5 clk=~clk;
end
initial begin
clk=0; stop=0;
#10 stop=0;
#10 
#10 stop =1;
#10
#10 stop=0;
#20
#10 stop=1;
#10
#10 stop =0;
#10
#10 stop=1;
#10 $finish();
end 
endmodule
