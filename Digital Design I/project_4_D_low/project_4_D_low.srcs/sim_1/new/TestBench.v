`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2024 10:09:08 AM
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
reg d,c,rst;
wire q;

D_flipflop_lowreset activelow(.d(d),.clock(c),.reset(rst),.Q(q));
 always begin  
 #10 c=~c;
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
c=0;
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
     




