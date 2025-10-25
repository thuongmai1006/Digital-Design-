`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/01/2024 08:20:17 AM
// Design Name: 
// Module Name: D_flipflop_RCA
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


module D_flipflop_RCA(
    input wire clk,
    input wire rst,
    input wire count,
    output reg [3:0] out
);
    wire [3:0] incremented;

    // 4-bit Ripple Carry Adder (Increment by 1)
    full_adder RCA(
        .A(out),
        .B(4'b0001), // Increment by 1
        .sum(incremented)
    );

    // MUXes for each bit: current vs incremented
    wire [3:0] mux_out;
    mux_2x1 mux1(
        .A(out[0]),
        .B(incremented[0]),
        .sel(count),
        .mux(mux_out[0])
    );
    mux_2x1 mux2(
        .A(out[1]),
        .B(incremented[1]),
        .sel(count),
        .mux(mux_out[1])
    );
    mux_2x1 mux3(
        .A(out[2]),
        .B(incremented[2]),
        .sel(count),
        .mux(mux_out[2])
    );
    mux_2x1 mux4(
        .A(out[3]),
        .B(incremented[3]),
        .sel(count),
        .mux(mux_out[3])
    );

    // D Flip-Flops for storing the counter value
    always @(posedge clk or negedge rst) begin
        if (~rst)
            out <= 4'b0000;  // Reset to 0000
        else
            out <= mux_out;  // Capture mux output at clock's rising edge
    end
endmodule

// Full Adder for 4-bit Ripple Carry Adder
module full_adder(
    input [3:0] A, B,
    output [3:0] sum
);
    wire carry;
    wire c0, c1, c2;
    
    FA adder1(.s(sum[0]), .co(c0), .a(A[0]), .b(B[0]), .cin(1'b1));
    FA adder2(.s(sum[1]), .co(c1), .a(A[1]), .b(B[1]), .cin(c0));
    FA adder3(.s(sum[2]), .co(c2), .a(A[2]), .b(B[2]), .cin(c1));
    FA adder4(.s(sum[3]), .co(carry), .a(A[3]), .b(B[3]), .cin(c2));
    
endmodule

// Full Adder Logic (Single Bit)
module FA(
    output s, co,
    input a, b, cin
);
    wire w1, w2, w3;
    xor(s, a, b, cin);
    and(w1, b, cin);
    and(w2, a, b);
    and(w3, a, cin);
    or(co, w1, w2, w3);
endmodule

// 2-to-1 MUX
module mux_2x1(
    input wire A, B, 
    input wire sel, 
    output wire mux
);
    assign mux = (sel) ? A : B; // Correct assignment of the MUX output
endmodule

