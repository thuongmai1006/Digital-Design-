`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/29/2025 06:37:27 PM
// Design Name: 
// Module Name: testbench_2clk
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


module testbench_2clk();
    wire [7:0] q_a, q_b;
    reg [7:0] data_A, data_B;
    reg [6:0] add_A, add_B;
    reg we_en_A, we_en_B, clk1, clk2;
    reg [7:0] mem [127:0];
    
    RAM_2clocks dualport(
    .clk1(clk1),.clk2(clk2),
    .we_en_A(we_en_A),.we_en_B(we_en_B),
    .add_A(add_A),.add_B(add_B),
    .data_A(data_A),.data_B(data_B),
    .q_a(q_a),.q_b(q_b));
    
  initial begin
    clk1 = 1;
    forever #5 clk1 = ~clk1;
    
  end
    
      initial begin
    clk2 =1;
    forever #6  clk2 = ~clk2;
    
  end
    initial begin 
            data_A = 8'h00;  add_A = 7'h00;
            data_B = 8'h00; add_B = 7'h00;
            we_en_A=1'b1; we_en_B=1'b1; // 1 means write, enable port A to write
 
            #10
            add_A = 7'h00; add_B = 7'h00;
            we_en_A=1'b0; we_en_B=1'b0;

            #10
            data_A = 8'h55; add_A = 7'h01;
            data_B = 8'h77; add_B = 7'h02;
            we_en_A=1'b1; we_en_B=1'b1;  // 1 means write, enable port A,B to write

            #10
            data_A = 8'h55; add_A = 7'h02;
            data_B = 8'h77;  add_B = 7'h01;
            	we_en_A=1'b0; we_en_B=1'b0; // 0 means read, enable port A to read

           		 #10
            data_A = 8'h99; add_A=7'h01;
            data_B = 8'h88; add_B=7'h02;
            we_en_A=1'b0; we_en_B=1'b0; // 0 means read, enable port A , B to read

            #10 
            data_A = 8'hAA; add_A = 7'h05;
            data_B = 8'hBB; add_B = 7'h06;
            we_en_A=1'b1; we_en_B=1'b1; // 1 means write, enable port A, B to write
            #10
            data_A = 8'h11; add_A=7'h06;
            data_B = 8'h22; add_B=7'h05;
            we_en_A=1'b0; // 0 means read, enable port A to read address 7'h06, where => data_A = data_B = 8'hBB
            we_en_B=1'b0; // 0 means read, enable port B to read address 7'h01, where => data_B = data_A = 8'h55;

           #10 
            data_A = 8'h33; add_A=7'h05;
            data_B = 8'h44; add_B=7'h06;
            we_en_A=1'b0; // 0 means read, enable port A to read address 7'h06, where => data_A = data_B = 8'hBB
            we_en_B=1'b0; // 0 means read, enable port B to read address 7'h01, where => data_B = data_A = 8'h55;

            #10 
            data_A = 8'h31; add_A=7'h00;
            data_B = 8'h41; add_B=7'h00;
            we_en_A=1'b0; // 0 means read, enable port A to read address 7'h06, where =>data_A = data_B = 8'hBB
            we_en_B=1'b0; // 0 means read, enable port B to read address 7'h01, where => data_B = data_A = 8'h55;

           #10
            $stop;
    end 
    
endmodule
