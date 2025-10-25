`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/20/2025 09:49:28 PM
// Design Name: 
// Module Name: prefixadder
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


module prefixadder( input [15:0] a,b, input cin, output  [15:0] sum, output  cout);
wire [14:0] p,g;
wire [7:0] pij0, gij0, pij1, gij1, pij2, gij2, pij3, gij3;
wire [15:0] gen;

 
digitalblock block(.a(a[14:0]),.b( b[14:0]), .p(p[14:0]) ,.g(g[14:0]) );
    wire [7:0] pik0 = {p[14], p[12], p[10], p[8], p[6], p[4], p[2], p[0]};
    wire [7:0] gik0 = {g[14], g[12], g[10], g[8], g[6], g[4], g[2], g[0]};
    wire [7:0] pkj0 = {p[13], p[11], p[9], p[7], p[5], p[3], p[1], 1'b0};
    wire [7:0] gkj0 = {g[13], g[11], g[9], g[7], g[5], g[3], g[1], cin};
blackbox blackbox_K0(.pik(pik0),.gik(gik0),.pkj(pkj0),.gkj(gkj0),.pij(pij0),.gij(gij0));
    wire [7:0] pik1 = {pij0[7], p[13], pij0[5], p[9], pij0[3], p[5], pij0[1], p[1]};
    wire [7:0] gik1 = {gij0[7], g[13], gij0[5], g[9], gij0[3], g[5], gij0[1], g[1]};
    wire [7:0] pkj1 = {pij0[6], pij0[6], pij0[4], pij0[4], pij0[2], pij0[2], pij0[0], pij0[0]};
    wire [7:0] gkj1 = {gij0[6], gij0[6], gij0[4], gij0[4], gij0[2], gij0[2], gij0[0], gij0[0]};
blackbox blackbox_K1(.pik(pik1),.gik(gik1),.pkj(pkj1),.gkj(gkj1),.pij(pij1),.gij(gij1));
    wire [7:0] pik2 = {pij1[7], pij1[6], pij0[6], p[11], pij1[3], pij1[2], pij0[2], p[3]};
    wire [7:0] gik2 = {gij1[7], gij1[6], gij0[6], g[11], gij1[3], gij1[2], gij0[2], g[3]};
    wire [7:0] pkj2 = {pij1[5], pij1[5], pij1[5], pij1[5], pij1[1], pij1[1], pij1[1], pij1[1]};
    wire [7:0] gkj2 = {gij1[5], gij1[5], gij1[5], gij1[5], gij1[1], gij1[1], gij1[1], gij1[1]};
blackbox blackbox_K2(.pik(pik2),.gik(gik2),.pkj(pkj2),.gkj(gkj2),.pij(pij2),.gij(gij2));
    wire [7:0] pik3 = {pij2[7], pij2[6], pij2[5], pij2[4], pij1[5], pij1[4], pij0[4], p[7]};
    wire [7:0] gik3 = {gij2[7], gij2[6], gij2[5], gij2[4], gij1[5], gij1[4], gij0[4], g[7]};
    wire [7:0] pkj3 = {pij2[3], pij2[3], pij2[3], pij2[3],pij2[3], pij2[3], pij2[3], pij2[3]};
    wire [7:0] gkj3 = {gij2[3], gij2[3], gij2[3], gij2[3],gij2[3], gij2[3], gij2[3], gij2[3]};
blackbox blackbox_K3(.pik(pik3),.gik(gik3),.pkj(pkj3),.gkj(gkj3),.pij(pij3),.gij(gij3));
    assign gen = {gij3, gij2[3:0],gij1[1:0],gij0[0],cin};
    sumblock summing(a,b,gen,sum);
    assign cout= (a[15] & b[15]) | (gen[15]& (a[15] | b[15])) ;
    //assign {cout, sum} = a + b + cin;
    endmodule


module digitalblock(input [14:0] a, b, output [14:0] p,g); 
assign p =a | b; // progpagate signal bitwise OR
assign g =a & b;
endmodule

module blackbox( input  [7:0] pik, gik, pkj, gkj,
output  [7:0] pij, gij);
assign pij=pik & pkj;
assign gij =gik | (pik & gkj);
endmodule

module sumblock (input  [15:0] a,b,gen, output [15:0] sum);
assign sum = a^b^gen;
endmodule