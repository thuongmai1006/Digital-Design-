`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2024 09:55:15 AM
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


module Testbench();
reg d,e;
wire out;
Tri_state_buffer buffer(.D(d), .E(e),.out(out));

initial begin 
d=0;e=0;
#10 d=0;e=1;
#10 d=1;e=0;
#10 d=1;e=1;

/*d=1;e=1;
#10 d=0; e=0;
#10 d=1;e=1;*/
#10 $finish();
end 

   
endmodule
