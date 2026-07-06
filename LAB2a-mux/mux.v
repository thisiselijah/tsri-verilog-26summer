
module mux (out,a,b,sel);

// Port declarations
output out;
input a, b, sel;

  // The netlist
  assign out = (sel == 0) ? a : b;

endmodule
