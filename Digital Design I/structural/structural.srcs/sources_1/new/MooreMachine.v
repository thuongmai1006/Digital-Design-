`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/09/2024 10:36:46 PM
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
    output wire out,
    output wire [1:0] present
);

// State encoding
parameter a = 2'b00, b = 2'b01, c = 2'b10, d = 2'b11;

// Internal signals for next state logic
wire next_a, next_b, next_c, next_d;
wire [1:0] next_state;

// Flip-flop for storing present state
DFF  present_ff (
    .clk(clk),
    .rst(rst),
    .d(next_state), // next state value
    .q(present)     // present state value
);

// Next state logic (combinational logic to determine next state)
assign next_a = (~present[1] & ~present[0] & ~in) | (present[1] & present[0]); // present = a
assign next_b = (~present[1] & present[0] & ~in) | (~present[1] & present[0] & in); // present = b
assign next_c = (present[1] & ~present[0] & ~in) | (present[1] & ~present[0] & in); // present = c
assign next_d = (present[1] & present[0] & ~in) | (present[1] & present[0] & in); // present = d

// Define the next state logic using the present state and input
assign next_state = (present == a) ? {next_b, next_c} :
                    (present == b) ? {next_c, next_d} :
                    (present == c) ? {next_d, next_a} :
                    (present == d) ? {next_b, next_a} :
                    2'b00;

// Output logic based on the present state
assign out = (present == a) ? 3'b001 :
             (present == b) ? 3'b010 :
             (present == c) ? 3'b011 :
             (present == d) ? 3'b100 : 3'b001;

endmodule
module DFF (
    input clk,
    input rst,
    input [1:0] d,     // 2-bit input for the next state
    output reg [1:0] q // 2-bit output for the current state
);

always @(posedge clk or negedge rst) begin
    if (~rst) begin
        q <= 2'b00;   // Reset state to 00
    end else begin
        q <= d;       // Set the state to the next state value
    end
end

endmodule
