`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/10/2025 10:25:32 PM
// Design Name: 
// Module Name: Testbench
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


module Testbench();
reg clk=1'b0, reset;
reg [3:0] A,B, expectedSum;
reg expectedCout;
wire [3:0] Sum;

reg Cin;
wire GG,PG;
wire Cout;
reg [31:0] vectornum, errors;
reg [13:0] testvectors[10000:0];

lab5_test2 dut(.A(A),.B(B),.Cin(Cin),.GG(GG),.PG(PG),.Sum(Sum),.Cout(Cout));

always begin
#5 clk=~clk;
end

initial begin
$readmemb("testVec.txt", testvectors);
vectornum = 0; errors = 0;
reset = 1; #10; reset = 0;
end

always @(posedge clk)
begin
#5
{A,B,Cin,expectedCout, expectedSum} = testvectors[vectornum];
end

always @(negedge clk)
if (~reset) begin 
if (Cout !== expectedCout) begin 
$display("Error in Test %d: inputs = %b", vectornum, {A, B, Cin});
$display("   outputs = %b, expected = %b", Cout, expectedCout, Sum, expectedSum);

errors = errors + 1;
end
vectornum = vectornum + 1;
 if (testvectors[vectornum] === 14'bx) begin
$display("%d TESTS COMPLETED %d ERRORS",
vectornum, errors);
#10
$finish;
end
end
endmodule

