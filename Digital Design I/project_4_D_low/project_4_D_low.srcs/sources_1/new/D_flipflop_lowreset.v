`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2024 10:06:34 AM
// Design Name: 
// Module Name: D_flipflop_lowreset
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


module D_flipflop_lowreset( input d,
                            input clock, reset,
                            output reg Q);



 always @(posedge clock or negedge reset) begin 
 if (~reset) Q<=0;
 else Q<= d; 
 end
 endmodule


