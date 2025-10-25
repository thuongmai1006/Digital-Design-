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
// 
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
    input wire in,
    output reg [2:0]out,
    output reg [1:0] present, next  
);  
parameter a=2'b00,b=2'b01,c=2'b10,d=2'b11;
    always @(posedge clk or negedge rst) begin
        if (~rst) begin 
            present<= 0; next<=0; 
        end else begin
            present <= next;  
        end
end
    always @(in,rst,present) begin
        case (present)
            a: next = (in) ? b : a;  
            b: next = (in) ? c : b;
            c: next = (in) ? d : c;
            d: next = (in) ? b : d;
            default: next = a;      
        endcase
    end
    always @(present) begin
        case (present)
            a: out= 3'b001;
            b: out=3'b010;
            c: out=3'b011;
            d: out=3'b100;
            default: out = 3'b001;  
        endcase
    end

endmodule
