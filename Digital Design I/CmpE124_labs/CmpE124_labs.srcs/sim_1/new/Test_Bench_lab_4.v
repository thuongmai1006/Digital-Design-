`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/09/2024 02:06:30 PM
// Design Name: 
// Module Name: Test_Bench_lab_4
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


module Test_Bench_lab_4();
reg SEL_1, SEL_2, a,b,c ;
wire outw;
Lab_4 MUX2_1(.sel1(SEL_1),.sel2(SEL_2),.A(a),.B(b),.C(c), .out(outw));
initial begin
SEL_1=0; SEL_2=0;a=0; b=0; c=0; //0
#10
SEL_1=0; SEL_2=0; a=0; b=0; c=1;
#10
SEL_1=0; SEL_2=0; a=0; b=1; c=0;
#10
SEL_1=0; SEL_2=0; a=0; b=1; c=1;
#10
SEL_1=0; SEL_2=0;a=0; b=0; c=0;
#10
SEL_1=0; SEL_2=0;a=0; b=0; c=1;
#10
SEL_1=0; SEL_2=0;a=0; b=1; c=0;
#10
SEL_1=0; SEL_2=0;a=0; b=1; c=1; //7
#10
SEL_1=0; SEL_2=1;a=0; b=0; c=0;
#10
SEL_1=0; SEL_2=1;a=0; b=0; c=1;
#10
SEL_1=0; SEL_2=1;a=0; b=1; c=0;
#10
SEL_1=0; SEL_2=1;a=0; b=1; c=1;
#10
SEL_1=0; SEL_2=1;a=0; b=0; c=0;
#10
SEL_1=0; SEL_2=1;a=0; b=0; c=1;
#10
SEL_1=0; SEL_2=1;a=0; b=1; c=0;
#10
SEL_1=0; SEL_2=1;a=0; b=1; c=1; //15
#10
SEL_1=1; SEL_2=0;a=0; b=0; c=0;
#10
SEL_1=1; SEL_2=0;a=0; b=0; c=1;
#10
SEL_1=1; SEL_2=0;a=0; b=1; c=0;
#10
SEL_1=1; SEL_2=0;a=0; b=1; c=1;
#10
SEL_1=1; SEL_2=0;a=0; b=0; c=0;
#10
SEL_1=1; SEL_2=0;a=0; b=0; c=1; //21
#10
SEL_1=1; SEL_2=0;a=0; b=1; c=0; 
#10
SEL_1=1; SEL_2=0;a=0; b=1; c=1;
#10
SEL_1=1; SEL_2=1;a=0; b=0; c=0;
#10
SEL_1=1; SEL_2=1;a=0; b=0; c=1;
#10
SEL_1=1; SEL_2=1;a=0; b=1; c=0;
#10
SEL_1=1; SEL_2=1;a=0; b=1; c=1;
#10
SEL_1=1; SEL_2=1;a=0; b=0; c=0; //28
#10
SEL_1=1; SEL_2=1;a=0; b=0; c=1; 
#10
SEL_1=1; SEL_2=1;a=0; b=1; c=0;
#10
SEL_1=1; SEL_2=1;a=0; b=1; c=1;



$finish();
end
endmodule
