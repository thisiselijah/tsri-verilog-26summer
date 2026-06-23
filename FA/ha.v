module  ha(a, b, sum, cout);
// input and output interface
input a, b;
output sum, cout;

// structural modeling
  xor xor2 (sum, a, b);
  and and2 (cout, a, b);


endmodule
