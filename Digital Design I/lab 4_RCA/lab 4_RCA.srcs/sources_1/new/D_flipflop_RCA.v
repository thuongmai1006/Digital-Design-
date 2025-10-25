`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2024 01:32:58 PM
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

module D_flipflop_RCA(input wire clk,
input wire rst,
input wire count,
output wire [3:0] out);
wire [3:0] current;
wire [3:0] incremented;
// 4 bit RCA
full_adder RCA( current,4'b0001, incremented); 
// mux 
wire [3:0] mux_out;
mux_2x1 mux1(incremented[0],current[0],count,mux_out[0]);
mux_2x1 mux2(incremented[1],current[1],count,mux_out[1]);
mux_2x1 mux3(incremented[2],current[2],count,mux_out[2]);
mux_2x1 mux4(incremented[3],current[3],count,mux_out[3]);
//D flip flop
D_flip_flop flipflop1(mux_out[0],clk, rst,out[0]);
D_flip_flop flipflop2(mux_out[1],clk, rst,out[1]);
D_flip_flop flipflop3(mux_out[2],clk, rst,out[2]);
D_flip_flop flipflop4(mux_out[3],clk, rst,out[3]);

assign current =out;
endmodule 

//Full-adder
module full_adder(A,B,sum);
input [3:0]A,B;
output [3:0]sum;
wire carry;
wire c0,c1,c2;
FA adder1 (sum[0],c0,A[0],B[0],1'b0);
FA adder2 (sum[1],c1,A[1],B[1],c0);
FA adder3 (sum[2],c2,A[2],B[2],c1);
FA adder4 (sum[3],carry,A[3],B[3],c2);
endmodule
//Sub full adder_structure
module FA( output s,co,
input a,b,cin);
wire w1,w2,w3;
xor(s,a,b,cin);
and(w1,b,cin);
and(w2,a,b);
and(w3,a,cin);
or(co,w1,w2,w3);

endmodule

//Mux 2to1 module
module mux_2x1( input wire  A,
input wire  B, 
input wire sel, 
 output mux);
assign mux=(sel)? A: B;
endmodule

//D-flip-flop module
module D_flip_flop 
( input d,
input clk, rst,
output reg Q);
 always @(posedge clk or negedge rst) begin 
 if (~rst) Q<=0;
 else Q<= d; 
 end
endmodule


