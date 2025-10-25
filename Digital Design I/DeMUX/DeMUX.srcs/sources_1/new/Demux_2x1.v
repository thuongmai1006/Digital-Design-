`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/18/2024 07:55:12 PM
// Design Name: 
// Module Name: Demux_2x1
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


module Demux_2x1(In, sel1, sel2,A,B,C);
input In, sel1, sel2;
output A, B,C;
wire w1,w2,w3;

not(nsel_2, sel2);
not(nsel_1,sel1);
and (w1, In, nsel_1);
and (w2, In, sel1);
and(w3,In, sel2);
and(A, w1, nsel_2);
and(B,w2, nsel_2);

and(C,In,nsel_1, sel2);
//and(C,w5,In);


endmodule
/*module Demux_2x1(In, sel, out1, out2);
input In, sel;
output out1, out2;
not (nsel,sel);
and(out1, In,sel);
and(out2, In,nsel);

endmodule*/

