module fa(a, b, ci, sum, cout);
// input and output declaration
input  a, b, ci;
output sum, cout;



wire NET1, NET2, NET3;

assign sum = a^b^ci;
assign net1 = a&b;
assign net2 = b&ci;
assign net3 = ci&a;
assign cout = net1|net2|net3;

endmodule




