`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/21/2024 02:18:46 AM
// Design Name: 
// Module Name: onebit_reg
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

module onebit_reg(input sel,d,clk,
                    output out1, 
                    output wire Y,Z);
wire  q_top, q, q_bot;
wire qbar_top, qbar, qbar_bot;


localparam delay = 1;

D_flipflop_onebit #(.delay(delay)) flipflop(.d(d),.clk(clk),.enable(sel),
.q_top(q_top),.q_bot(q_bot), .q(q),.qbar_top(qbar_top),.qbar_bot(qbar_bot),
.qbar(qbar),.Y(Y),.Z(Z));

mux_2x1 mux1(.A(Y),.B(Z),.sel(sel), .out(out1));
 
endmodule

module D_flipflop_onebit #(parameter delay = 1 )
(input d,
input   clk,
input  enable,
output  q_top,qbar_top, q, qbar, q_bot, qbar_bot,Y,Z);

nand #delay(q_top, qbar_top, qbar_bot);
nand #delay(qbar_top, q_top, clk);

nand #delay(q_bot, qbar_top, clk, qbar_bot);
nand #delay(qbar_bot, q_bot, d);

nand #delay(q, qbar_top, qbar);
nand #delay(qbar, q, q_bot);

assign Y= (enable) ? q : 1'bz; 
assign Z= (enable)? qbar : 1'bz;
endmodule


module mux_2x1( input wire  A,
input wire  B, 
input wire sel, 
 output out);
assign out=(sel)? A: B;
endmodule
