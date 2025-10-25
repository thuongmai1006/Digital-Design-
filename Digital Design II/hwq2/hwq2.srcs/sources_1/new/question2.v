`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/18/2025 10:56:00 PM
// Design Name: 
// Module Name: question2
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


module question2(
input clk, rst,d, output reg q, qbar, J,K);
parameter S0= 1'b0, S1=1'b1;
always @(posedge clk) begin

assign J=d;
assign K=d;
end 

always @(posedge clk or posedge rst)begin 
    if (rst) begin 
    q=0; qbar=1;
    end 
    else begin
        if (J==0 && K==1)begin
        q <= q; 
        qbar <= qbar;
        end 
        else if (J == 0 && K == 1) begin
        q <= 0; 
        qbar <= 1;
        end 
        else if (J == 1 && K == 0) begin
        q <= 1; 
        qbar <= 0;
        end 
        else if (J == 1 && K == 1) begin
        q <= ~q; 
        qbar <= ~qbar;
        end
        
        end
        end

endmodule
