`timescale 1s/1s
module adder(a,b,cin,s,cout);
input [4:0]a;
input [4:0]b;
input cin;
output [4:0]s;
output cout;
//Full adder 1
wire t1,t2,t3;
xor #5 x1(t1,a[0],b[0]);
xor #5 x2(s[0],t1,cin);
and #5 a1(t3,a[0],b[0]);
and #5 a2(t2,t1,cin);
wire c1,c2,c3;
or #5 o1(c1,t2,t3);

//Full adder 2
wire t4,t5,t6;
xor #5 x3(t4,a[1],b[1]);
xor #5 x4(s[1],t4,c1);
and #5 a3(t6,a[1],b[1]);
and #5 a4(t5,t4,c1);
or #5 o2(c2,t5,t6);

//Full adder 3
wire t7,t8,t9;
xor #5 x5(t7,a[2],b[2]);
xor #5 x6(s[2],t7,c2);
and #5 a5(t9,a[2],b[2]);
and #5 a6(t8,t7,c2);
or #5 o3(c3,t8,t9);

//Full adder 4
wire t10,t11,t12;
xor #5 x7(t10,a[3],b[3]);
xor #5 x8(s[3],t10,c3);
and #5 a7(t12,a[3],b[3]);
and #5 a8(t11,t10,c3);
or #5 o4(c4,t11,t12);

//Full Adder 5
wire t13,t14,t15;
xor #5 x9(t13,a[4],b[4]);
xor #5 x10(s[4],t13,c4);
and #5 a9(t15,a[4],b[4]);
and #5 a10(t14,t13,c4);
or #5 o5(cout,t14,t15);
endmodule