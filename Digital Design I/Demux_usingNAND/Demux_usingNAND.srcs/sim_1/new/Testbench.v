`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/18/2024 09:13:15 PM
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


module Testbench(

    );
    
reg in, SEL;
wire a,b;
Demux2x1 DeMux (.In(in), .sel(SEL),.out1(a),.out2(b));
initial begin
in=0; SEL=0;
#10
in=0; SEL=1;
#10
in=1; SEL=0;
#10
in=1; SEL=1;
#10
$finish();
end

endmodule
