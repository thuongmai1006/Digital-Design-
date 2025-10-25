`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/29/2025 06:35:36 PM
// Design Name: 
// Module Name: RAM_2clocks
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




  module RAM_2clocks(clk1,clk2, we_en_A,we_en_B, add_A, add_B, data_A, data_B, q_a,q_b);
    output reg [7:0] q_a,q_b;
    input [7:0] data_A, data_B;
    input [6:0] add_A, add_B;
    input we_en_A,we_en_B, clk1,clk2;
    reg [7:0] mem [127:0];
    

    //Port A
    always @ (posedge clk1) begin 
        if (we_en_A) 
            begin 
            mem[add_A] <= data_A;
            end 
        else
            begin
            q_a <= mem[add_A];
            end 
    end 
    //Port B
     always @ (posedge clk2) begin 
        if (we_en_B) 
            begin 
            mem[add_B] <= data_B;
            end 
        else
            begin
            q_b <= mem[add_B];
            end 
    end 
endmodule

