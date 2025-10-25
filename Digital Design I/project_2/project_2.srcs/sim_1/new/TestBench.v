`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2024 08:45:28 AM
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
reg d,c;
wire q, qbar;
D_flip_flop flipflop(.D(d),.C(c),. Q(q),.Qbar(qbar));
 always begin 
 #5 c=~c;
 end 
 initial begin 
d=0; c=0;
#10 d=1; 
#10 d=0;
#10 d=1;
#10 $finish();
end
initial begin 
$monitor ("At time %t, d=%b, c=%b, q=%b", $time, d, c, q);
end 
endmodule

