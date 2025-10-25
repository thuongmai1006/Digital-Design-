`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2024 10:54:43 AM
// Design Name: 
// Module Name: D_flipflop_onebit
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

// asychronous reset is active low reset 
module D_flipflop_onebitmodule #(parameter delay = 1 )
(
input d,
input   clk,
input  rst,enable,
output   Y,Z
);

wire q_top,qbar_top, q, qbar, q_bot, qbar_bot ;



nand #delay(q_top, qbar_top, qbar_bot);
nand #delay(qbar_top, q_top, clk);

nand #delay(q_bot, qbar_top, clk, qbar_bot);
nand #delay(qbar_bot, q_bot, d);

nand #delay(q, qbar_top, qbar);
nand #delay(qbar, q, q_bot);

assign Y= (enable) ? q : 1'bz; 
assign Z= (enable)? qbar : 1'bz;
endmodule

module onebit_reg(input  sel,clk,rst,
                    output out2);
wire q, qbar ;
 mux_2x1 mux1(.sel(sel),.A(q), .B(qbar), .out3(out2));
 D_flipflop_onebit dff(.D(d),.clk(clk),.rst(rst),.Y(q),.Z(qbar));
 
endmodule

module mux_2x1( input wire  A,
input wire  B, 
input wire sel, 
 output out3);
wire out1, out2;
not(seln,sel);
and (out1,A, seln);
and (out2,B, sel);
or (out3,out1, out2);

endmodule
