`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/10/2025 07:20:54 PM
// Design Name: 
// Module Name: seft_test_Testbench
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


module seft_test_Testbench( );
reg [3:0] A,B;
reg Cin;
wire GG,PG;
wire [3:0] Sum; 
wire Cout;
//A,B,Cin,Sum,GG,PG, Cout
// instantiate device under test
lab5_test1 dut(.A(A),.B(B),.Cin(Cin),.GG(GG),.PG(PG),.Sum(Sum),.Cout(Cout));
// apply inputs one at a time and check results
initial begin
A=0;B=0;Cin=0;
#10
if (Cout !== 0) $display("Case 1: FAIL.");
else $display ("Case 1: PASSED. Sum: ", Sum, " Carry: ", Cout); 
A= 4'b1111; B=4'b0000; Cin=1;
#10 if (Cout !== 0) $display("Case 2: FAIL.");
else $display ("Case 2: PASSED. Sum: ", Sum, " Carry: ", Cout); 
A= 4'b1000; B=4'b0101; Cin=0;
#10 if (Cout !== 0) $display("Case 3: FAIL.");
else $display ("Case 3: PASSED. Sum: ", Sum, " Carry: ", Cout); 
A= 4'b1011; B=4'b0100;
#10 if (Cout !== 0) $display("Case 5: FAIL.");
else $display ("Case 5: PASSED. Sum: ", Sum, " Carry: ", Cout); 
A= 4'b1111; B=4'b1101;
#10 if (Cout !== 1) $display(" Case 6: FAIL.");
else $display ("Case 6: PASSED. Sum: ", Sum, " Carry: ", Cout); 
$finish();

end
endmodule


