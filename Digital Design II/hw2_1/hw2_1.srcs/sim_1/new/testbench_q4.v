`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/22/2025 08:37:18 PM
// Design Name: 
// Module Name: testbench_q4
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


module testbench_q4();
reg [1:0]a;
wire [3:0]y;
decoder_2_4 q4(.a(a),.y(y));

initial begin

a=2'b00;
#10a=2'b01;
#10 a=2'b10;
#10 a=2'b11;
#10
$finish();
end
endmodule
