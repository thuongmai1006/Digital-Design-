`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/28/2025 10:01:23 PM
// Design Name: 
// Module Name: RAM_testbench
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


module RAM_testbench();
    wire [7:0] q_a, q_b;
    reg [7:0] data_A, data_B;
    reg [6:0] add_A, add_B;
    reg we_en_A, we_en_B, clk=1'b1;
    reg [7:0] mem [127:0];
    
    RAM_dualport dualport(
    .clk(clk),.we_en_A(we_en_A),.we_en_B(we_en_B),
    .add_A(add_A),.add_B(add_B),
    .data_A(data_A),.data_B(data_B),
    .q_a(q_a),.q_b(q_b));
    
  initial begin
    clk = 1;
    forever #5 clk = ~clk;
  end
    
    initial begin 
   
            data_A = 8'h00;
            add_A = 7'h00;
            
            data_B = 8'h00;
            add_B = 7'h00;
            
            we_en_A=1'b1; // 1 means write, enable port A to write
            we_en_B=1'b1; // 1 means write, enable port B to write
            #10
            add_A = 7'h00;
            add_B = 7'h00;
            we_en_A=1'b0; 
            we_en_B=1'b0;
            #10
            data_A = 8'h55;
            add_A = 7'h01;
            
            data_B = 8'h77;
            add_B = 7'h02;
            
            we_en_A=1'b1; // 1 means write, enable port A to write
            we_en_B=1'b1; // 1 means write, enable port B to write
           
            #10
            data_A = 8'h55;
            add_A = 7'h02;
            
            data_B = 8'h77;
            add_B = 7'h01;
            
            we_en_A=1'b0; // 0 means read, enable port A to read
            we_en_B=1'b0; // 0 means read, enable port B to read
            
            #10
            data_A = 8'h99;
            add_A=7'h01;
            data_B = 8'h88;
            add_B=7'h02;
            we_en_A=1'b0; // 0 means read, enable port A to read
            we_en_B=1'b0; // 0 means read, enable port B to read
            
           
            #10 
            data_A = 8'hAA;
            add_A = 7'h05;
            
            data_B = 8'hBB;
            add_B = 7'h06;
            
            we_en_A=1'b1; // 1 means write, enable port A to write
            we_en_B=1'b1; // 1 means write, enable port B to write
            
            #10
            data_A = 8'h11;
            add_A=7'h06;
            data_B = 8'h22;
            add_B=7'h05;
            we_en_A=1'b0; // 0 means read, enable port A to read address 7'h06, where => data_A = data_B = 8'hBB
            we_en_B=1'b0; // 0 means read, enable port B to read address 7'h01, where => data_B = data_A = 8'h55;
           #10 
            data_A = 8'h33;
            add_A=7'h05;
            data_B = 8'h44;
            add_B=7'h06;
            we_en_A=1'b0; // 0 means read, enable port A to read address 7'h06, where => data_A = data_B = 8'hBB
            we_en_B=1'b0; // 0 means read, enable port B to read address 7'h01, where => data_B = data_A = 8'h55;
            #10 
            data_A = 8'h31;
            add_A=7'h00;
            data_B = 8'h41;
            add_B=7'h00;
            we_en_A=1'b0; // 0 means read, enable port A to read address 7'h06, where => data_A = data_B = 8'hBB
            we_en_B=1'b0; // 0 means read, enable port B to read address 7'h01, where => data_B = data_A = 8'h55;
           #10
            $stop;
    end 
    
endmodule
