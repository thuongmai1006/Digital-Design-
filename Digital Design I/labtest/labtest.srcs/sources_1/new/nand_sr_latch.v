`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/31/2024 10:20:26 PM
// Design Name: 
// Module Name: nand_sr_latch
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

module nand_sr_latch (
    input wire R,
    input wire S,
    output reg Q,
    output reg Qn
);
    reg Q_internal;
    always @(*) begin
        Q_internal = ~(R & Qn);
        Qn = ~(S & Q_internal);
        Q = Q_internal;
    end
endmodule
