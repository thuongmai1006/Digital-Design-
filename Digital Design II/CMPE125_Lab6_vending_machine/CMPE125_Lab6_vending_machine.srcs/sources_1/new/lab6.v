`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/02/2025 02:57:20 AM
// Design Name: 
// Module Name: lab6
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


module lab6(input clk, rst, C,B,A, output reg [9:0] state, nextstate, output  D, Rn, Rd, R2d);
parameter S0=10'b0000000001, S1=10'b0000000010, S2=10'b0000000100,S3=10'b0000001000,S4=10'b0000010000,
          S5=10'b0000100000, S6=10'b0001000000, S7=10'b0010000000,S8=10'b0100000000,S9=10'b1000000000;
          
         always @(posedge clk ) begin 
         if (rst) begin
         state<=S0;
         end 
         else begin 
         state<= nextstate;
         end
         end
         always @(state, C,B,A) begin 
         case (state)
           S0: if (~C & ~B & ~A) nextstate=S0; 
                else if (A) nextstate= S1;
                else if (B) nextstate= S2;
                else if (C) nextstate= S5;
          
           S1: if (~C & ~B & ~A) nextstate=S1;
                else if (A) nextstate= S2;     
                else if (B) nextstate= S3;     
                else if (C) nextstate= S6;     
       
           S2: if (~C & ~B & ~A) nextstate=S2;
                else if (A) nextstate= S3;     
                else if (B) nextstate= S4;     
                else if (C) nextstate= S7;
           
           S3: if (~C & ~B & ~A) nextstate=S3;
                else if (A) nextstate= S4;     
                else if (B) nextstate= S5;     
                else if (C) nextstate= S8;
           
           S4: if (~C & ~B & ~A) nextstate=S4;
                else if (A) nextstate= S5;     
                else if (B) nextstate= S6;     
                else if (C) nextstate= S9;
          
          S5: nextstate =S0;
          S6: nextstate =S0;
          S7: nextstate =S0;
          S8: nextstate =S0;
          S9: nextstate =S0;
                default nextstate=S0;
            endcase
         end 
        
         assign D = ((state== S5) | (state== S6) | (state== S7) | (state== S8) | (state== S9))&(~rst);
         assign Rn = (A & rst)|(A& B & rst)|(state== S6)|  (state== S8) ;
         assign  Rd = (state== S7)| (state== S8) | ( B & rst )|(A& B & rst) ;
         assign R2d =  (state== S9)| ((state==S4)& B & rst );
         
endmodule
