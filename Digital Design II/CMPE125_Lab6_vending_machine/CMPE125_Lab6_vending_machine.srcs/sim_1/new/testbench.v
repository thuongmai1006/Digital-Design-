`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/02/2025 03:18:10 AM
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


module testbench( );
reg clk=1'b0, rst;
reg C,B,A,R;
reg expectedDispense, expectedR1n,expectedR1d,expectedR2d;
wire D, Rn, Rd, R2d;
reg [31:0] vectornum, errors;
reg [13:0] testvectors[10000:0];
wire [9:0] state, nextstate;
lab6 vendingmachine(.clk(clk),.rst(rst),.C(C),.B(B),.A(A),.state(state),.nextstate(nextstate), .D(D),.Rn(Rn),.Rd(Rd),.R2d(R2d));
always begin 
#2.5 clk=~clk;
end

initial begin
$readmemb("test_vector.txt", testvectors);
vectornum = 0; errors = 0;
rst=1; #7.5 rst=0;
#35 rst=1; #5 rst=0;
#82.5 rst=1; #5 rst=0;
end

always @(posedge clk)
begin
#5
{R,C,B,A,expectedDispense, expectedR1n,expectedR1d,expectedR2d } = testvectors[vectornum];

end

always @(negedge clk)
if (~rst) begin 
if (D!== expectedDispense || Rn!== expectedR1n || Rd!== expectedR1d || R2d!== expectedR2d ) begin 
$display("Error in Test %d: inputs = %b", vectornum, {C,B,A});
$display("   outputs = %b, expected = %b", expectedDispense,expectedR1n, expectedR1d,expectedR2d);

errors = errors + 1;
end


vectornum = vectornum + 1;
 if (testvectors[vectornum] === 8'bx) begin
$display("%d TESTS COMPLETED %d ERRORS",
vectornum, errors);
#10
$finish;
end

end 
endmodule