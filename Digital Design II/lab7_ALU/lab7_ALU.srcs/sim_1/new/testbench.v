`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/22/2025 12:22:21 PM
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


module testbench();
reg [31:0] A, B; 
reg [2:0] F;
wire [31:0] Y;
wire [31:0] sum, BB;
wire OV, zero;


ALUdesign test(.A(A), .B(B), .F(F), .Y(Y), .sum(sum), .BB(BB), .OV(OV), .zero(zero));
initial begin
$display ("Time\t A\t\t b\t\t f\t\t sum\t\t cout");
$display ("--------------------------------------");
$monitor("%0dns\t%h\t%h\t%b\t%h", $time, A, B, F, Y);
// Test AND
        A = 32'hFFFF0000; B = 32'h0F0F0F0F; F = 3'b000; #10;

        // Test OR
        F = 3'b001; #10;

        // Test ADD (no overflow)
        A = 32'd100; B = 32'd27; F = 3'b010; #10;

        // Test ADD (overflow)
        A = 32'h7FFFFFFF; B = 32'd1; F = 3'b010; #10;

        // Test SUB (no overflow)
        A = 32'd100; B = 32'd27; F = 3'b110; #10;

        // Test SUB (overflow)
        A = 32'h80000000; B = 32'd1; F = 3'b110; #10;

        // Test SLT
        A = 32'hFFFFFFFF; B = 32'd0; F = 3'b011; #10;

        // Test Zero
        A = 32'd50; B = 32'd50; F = 3'b110; #10;
        A = 32'h00000032; B = 32'h00000014; F = 3'b110; #10;
         A = 32'h00000032; B = 32'h00000014; F = 3'b101; #10;
         // SLT-like (check MSB of sum)
        A = 32'd5; B = 32'd10; F = 3'b111; #10;

        // SLT-like (opposite condition)
        A = 32'd20; B = 32'd10; F = 3'b111; #10;
    
    // Finish simulation
     $finish();
  end
endmodule
