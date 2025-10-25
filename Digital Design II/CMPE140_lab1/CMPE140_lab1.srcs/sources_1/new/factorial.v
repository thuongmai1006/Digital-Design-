`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/27/2025 01:11:44 PM
// Design Name: 
// Module Name: factorial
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

//datapath


module factorial#(parameter [31:0] n_in = 32'd12)( input clk, en, load_cnt, output reg [31:0]n_out);
   
    always @ (posedge clk)
    begin 
    if (~en)
    n_out <= n_in;
    else
    n_out <= n_in - 1;  
    end 
endmodule