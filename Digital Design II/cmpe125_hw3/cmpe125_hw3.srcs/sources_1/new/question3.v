`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/17/2025 12:11:33 PM
// Design Name: 
// Module Name: question3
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


module question3(input clk, rst,input[1:0] AB,  output reg Z, output reg [1:0] state, nextstate);
parameter S0= 2'b00, S1=2'b01,S2= 2'b10, S3=2'b11;

    
   
   
 always @(posedge clk, posedge rst)begin 
        if (rst)
        state<=S0;
        else 
        state<=nextstate;
        end
 
   
    always @ (posedge clk)begin 
      
        case (state)
            S0: if (AB==2'b00 | AB==2'b01) nextstate = S0;
                else if (AB==2'b10) nextstate = S3;
                else if (AB==2'b11) nextstate = S1;
                
            S1: if (AB==2'b00 ) nextstate = S0;
                else if ( AB==2'b01) nextstate = S2;
                else if (AB==2'b10) nextstate = S3;
                else if (AB==2'b11) nextstate = S1;
            
            S2:if (AB==2'b00 | AB==2'b10) nextstate = S0;
                else if (AB==2'b01) nextstate = S2;
                else if (AB==2'b11) nextstate = S1;
                
            S3: if (AB==2'b00 ) nextstate = S0;
                else if ( AB==2'b01) nextstate = S2;
                else if (AB==2'b10) nextstate = S3;
                else if (AB==2'b01) nextstate = S1;
            default: nextstate=S0;
            endcase 
    end 
    
     
         always @(nextstate) begin
          assign Z= (nextstate[0])? (state[1]| nextstate[1]):(state[1] & nextstate[1]);
        end 

  
    
endmodule
