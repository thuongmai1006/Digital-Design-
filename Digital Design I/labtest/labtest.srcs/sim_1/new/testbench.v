`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/31/2024 10:21:10 PM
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


module testbench;
    reg R;
    reg S;
    wire Q;
    wire Qn;

    nand_sr_latch uut (
        .R(R),
        .S(S),
        .Q(Q),
        .Qn(Qn)
    );

    initial begin
        // Clock generation and testing
        R = 0; S = 0; #5;
        R = 0; S = 1; #5;
        R = 1; S = 0; #5;
        R = 1; S = 1; #5;

    $finish();
       end
endmodule
