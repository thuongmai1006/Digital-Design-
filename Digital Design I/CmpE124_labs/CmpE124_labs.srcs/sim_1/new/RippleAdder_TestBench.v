module RippleAdder_TestBench();
reg SEL_1, SEL_2, a,b,c ;
wire outw;
RippleAdder MUX3_1(.sel1(SEL_1),.sel2(SEL_2),.A(a),.B(b),.C(c), .out(outw));
initial begin
SEL_1=0; SEL_2=0;a=0; b=0; c=0; //0
#1
SEL_1=0; SEL_2=0; a=0; b=0; c=1;
#1
SEL_1=0; SEL_2=0; a=0; b=1; c=0;
#1
SEL_1=0; SEL_2=0; a=0; b=1; c=1;
#1
SEL_1=0; SEL_2=0;a=1; b=0; c=0;
#1
SEL_1=0; SEL_2=0;a=1; b=0; c=1;
#1
SEL_1=0; SEL_2=0;a=1; b=1; c=0;
#1
SEL_1=0; SEL_2=0;a=1; b=1; c=1; //7
#1
SEL_1=0; SEL_2=1;a=0; b=0; c=0;
#1
SEL_1=0; SEL_2=1;a=0; b=0; c=1;
#1
SEL_1=0; SEL_2=1;a=0; b=1; c=0;
#1
SEL_1=0; SEL_2=1;a=0; b=1; c=1;
#1
SEL_1=0; SEL_2=1;a=1; b=0; c=0;
#1
SEL_1=0; SEL_2=1;a=1; b=0; c=1;
#1
SEL_1=0; SEL_2=1;a=1; b=1; c=0;
#1
SEL_1=0; SEL_2=1;a=1; b=1; c=1; //15
#1
SEL_1=1; SEL_2=0;a=0; b=0; c=0;
#1
SEL_1=1; SEL_2=0;a=0; b=0; c=1;
#1
SEL_1=1; SEL_2=0;a=0; b=1; c=0;
#1
SEL_1=1; SEL_2=0;a=0; b=1; c=1;
#1
SEL_1=1; SEL_2=0;a=1; b=0; c=0;
#1
SEL_1=1; SEL_2=0;a=1; b=0; c=1; //21
#1
SEL_1=1; SEL_2=0;a=1; b=1; c=0; 
#1
SEL_1=1; SEL_2=0;a=1; b=1; c=1;
#1
SEL_1=1; SEL_2=1;a=0; b=0; c=0;
#1
SEL_1=1; SEL_2=1;a=0; b=0; c=1;
#1
SEL_1=1; SEL_2=1;a=0; b=1; c=0;
#1
SEL_1=1; SEL_2=1;a=0; b=1; c=1;
#1
SEL_1=1; SEL_2=1;a=1; b=0; c=0; //28
#1
SEL_1=1; SEL_2=1;a=1; b=0; c=1; 
#1
SEL_1=1; SEL_2=1;a=1; b=1; c=0;
#1
SEL_1=1; SEL_2=1;a=1; b=1; c=1;
#1


$finish();
end
endmodule
