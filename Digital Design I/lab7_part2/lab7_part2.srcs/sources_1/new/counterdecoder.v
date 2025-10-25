`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2024 02:09:53 AM
// Design Name: 
// Module Name: counterdecoder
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


module counterdecoder( input clk, 
input stop,
output reg out,
output reg [2:0] present, next
);
parameter a=3'b000, b=3'b001, c=3'b010, d=3'b011,e=3'b100, f=3'b101,g=3'b110,h=3'b111;
 
always @(posedge clk) begin 
if (~stop) 
present =next;
else 
present = present ;
end
always @(present, stop) begin
case(present)
 a: next =(stop)? a:b;
 b: next =(stop)? b:c;
 c: next =(stop)? c:d;
 d: next =(stop)? d:e;
 e: next =(stop)? e:f;
 f: next =(stop)? f:g;
 g: next =(stop)? g:h;
 h: next =(stop)? h:a;
 default: next=a;
 endcase
 end
 always @(present) begin
  
 case (present)
 a: out= 1'b0;
 b: out= 1'b0;
 c: out= 1'b1;
 d: out= 1'b0;
 e: out= 1'b0;
 f: out= 1'b0;
 g: out= 1'b0;
 h: out= 1'b0;
default: out= 1'b0;
 endcase
 end
endmodule
