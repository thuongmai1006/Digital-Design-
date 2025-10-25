`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/10/2025 08:16:46 PM
// Design Name: 
// Module Name: testvector_testbench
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


module testvector_testbench();
reg clk, reset;
reg [3:0] A,B;
reg expectedCout;
wire [3:0] Sum;

reg Cin;
wire GG,PG;
wire Cout;
reg [31:0] vectornum, errors;
reg [8:0] testvectors[10000:0];

lab5_test1 dut(.A(A),.B(B),.Cin(Cin),.GG(GG),.PG(PG),.Sum(Sum),.Cout(Cout));

always begin
clk = 1; #5; clk = 0; #5;
end

initial begin
$readmemb("C:\Users\thuon\CMPE125_projects\Lab5_testbench1\TESTvector.txt", testvectors);
vectornum = 0; errors = 0;
reset = 1; #27; reset = 0;
end

always @(posedge clk)
begin
#1
{A,B,Cin,expectedCout} = testvectors[vectornum];
end

always @(negedge clk)
if (~reset) begin 
if (Cout !== expectedCout) begin 
$display("Error in Test %d: inputs = %b", vectornum, {A, B, Cin});
$display("   outputs = %b, expected = %b", Cout, expectedCout);
errors = errors + 1;
end
vectornum = vectornum + 1;
if (testvectors[vectornum] === 4'bx) begin
$display("%d tests completed with %d errors",
vectornum, errors);
$finish;
end
end
endmodule
