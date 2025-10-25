`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/20/2025 10:42:08 PM
// Design Name: 
// Module Name: testbench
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




module testbench();
reg [15:0] a;
reg [15:0] b;
reg cin;
wire [15:0] sum;
wire cout;

prefixadder uut (.a(a),.b(b),.cin(cin),.sum(sum),.cout(cout));
initial begin
        $display("Time\t a\t\t b\t\t cin\t|\t sum\t\t cout");
        $display("-------------------------------------------------------------");
        $monitor("%0dns\t%h\t%h\t%b\t|\t%h\t%b", $time, a, b, cin, sum, cout);
        a = 16'h0000; b = 16'h0000; cin = 0;
        #10;
        a = 16'h0001; b = 16'h0004; cin = 1;
        #10;
        a = 16'hFFFF; b = 16'h0001; cin = 0;
        #10;
        a = 16'h8000; b = 16'h8000; cin = 0;
        #10;
        a = 16'h1234; b = 16'h5678; cin = 0;
        #10;
        a = 16'hAAAA; b = 16'h5555; cin = 0;
        #10;
        a = 16'h1234; b = 16'h4321; cin = 0;
        #10;
        a = 16'hAAAA; b = 16'h5555; cin = 0;
        #10;
         a = 16'h0001; b = 16'h0004; cin = 0;
        #10;
        a = 16'hAAAA; b = 16'h5555; cin = 1;
        #10;
        a = 16'h1234; b = 16'h4321; cin = 1;
        #10;
        a = 16'hAAAA; b = 16'h5555; cin = 0;
        #10;
        $finish();
    end

endmodule