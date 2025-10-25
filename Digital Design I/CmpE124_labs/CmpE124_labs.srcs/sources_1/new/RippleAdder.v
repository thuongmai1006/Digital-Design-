module RippleAdder(out, A, B,C, sel1,sel2);
input A, B,C,sel1, sel2;
output out;
//reg out;

wire out1, out2, out3, out4, out5, out;
not (nsel1, sel1);
not(nsel2,sel2);

and (out1, A, nsel1);
and (out2,B,nsel2);
and (out3,C,sel1);
and (out4,out1,nsel2);
and (out5, out2, sel2);
or(out,out3,out4,out5);
//wire out1, out2, out3, out4, out5, out;
/*always @(sel1 or sel2 or A or B or C)

if (sel1==0 && sel2==0)
 assign out=A&B&nC;
else if( sel1==0 && sel2==1)
 assign out=A&nB&C;
else
 assign out=A^B^C;

*/

endmodule

/*
module Lab_4(out, A, B,C, sel1,sel2);
input A, B,C,sel1, sel2;
output out;
wire out1, out2, out3, out4, out5, out;
not (nsel1, sel1);
not(nsel2,sel2);

and (out1, A, nsel1);
and (out2,B,nsel2);
and (out3,C,sel1);
and (out4,out1,nsel2);
and (out5, out2, sel2);
or(out,out3,out4,out5);
Endmodule
*/

