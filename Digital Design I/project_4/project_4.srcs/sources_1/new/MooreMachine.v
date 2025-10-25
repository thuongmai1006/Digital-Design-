`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/04/2024 01:32:47 PM
// Design Name: 
// Module Name: MooreMachine
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// Moore machine FSM implementation
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module MooreMachine(
    input clk, 
    input rst,
    input wire A,
    input wire B, 
    input wire C,
    output reg out
);
    // Define the states of the Moore machine using an enumerated type
     reg [1:0] present, next  ;
//{SA = 2'b00, SB = 2'b01, SC = 2'b10}
    // Declare present and next state registers

    // State transition logic (sequential block)
    always @(posedge clk or negedge rst) begin
        if (~rst) begin 
            present<= 0;  // Reset state to SA when rst is low
        end else begin
            present <= next;  // Transition to next state
        end
    end

    always @(A, B, C, present) begin
        case (present)
            2'b00: next = (A) ? 2'b01 : 2'b00;  
            2'b01: next = (B) ? 2'b10 : 2'b01;
            2'b10: next = (C) ? 2'b11 : 2'b10;
            default: next = 2'b00;      
        endcase
    end

    // Output logic (Moore machine output depends on present state)
    always @(present) begin
        case (present)
            2'b00: out= 1'b0;
            2'b01: out=1'b1;
            2'b10: out=1'b0;
            default: out = 1'b0;  // Default output to avoid unknown states
        endcase
    end

endmodule
