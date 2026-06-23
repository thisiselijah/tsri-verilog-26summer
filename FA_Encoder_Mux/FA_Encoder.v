module multiplexer_2to1 (
    input  [3:0] A, B,   // 4-bit inputs for adder
    input  [1:0] X,      // 2-bit input for encoder
    input        sel,    // Select signal
    output [3:0] Y       // 4-bit output
);

  wire [3:0] sum, encoder;
  
  assign sum = A+B;
             

  assign encoder = (X == 2'b00)  ? 4'b0001:
                   (X == 2'b01)  ? 4'b0010:
                   (X == 2'b10)  ? 4'b0100:
                   (X == 2'b11)  ? 4'b1000: 4'b0000;
  
  assign Y = (sel == 0) ? sum : encoder;





endmodule
