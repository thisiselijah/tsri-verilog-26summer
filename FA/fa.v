module fa(a, b, ci, sum, cout);
// input and output declaration
input  a, b, ci;
output sum, cout;

// wire and reg declaration
wire net1, net2, net3;

  // SOLUTION 1
/*
  xor u0 (sum, a, b, ci);
  and u1 (net1, a , b);
  and u2 (net2, b, ci);
  and u3 (net3, ci, a);
  or u4 (cout, net1, net2, nwt3);
*/

  // SOLUTION 2
  ha u1 (.sum(net1), .cout(net2), .a(b), .b(ci));
  ha u2 (.a(a), .b(net1), .cout(net3), .sum(sum));
  or u3 (cout, net3, net2);
// module instance


endmodule
