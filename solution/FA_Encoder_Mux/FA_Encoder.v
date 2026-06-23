module multiplexer_2to1 (
    input  [3:0] A, B,   // 4-bit inputs for adder
    input  [1:0] X,      // 2-bit input for encoder
    input        sel,    // Select signal
    output [3:0] Y       // 4-bit output
);

    wire [3:0] sum;      // 4-bit adder output
    wire [3:0] enc_out;  // 2-to-4 encoder output

    // 4-bit Adder (Dataflow description)
    assign sum = A + B;

    // 2-to-4 Encoder (Dataflow description)
    assign enc_out = (X == 2'b00) ? 4'b0001 :
                     (X == 2'b01) ? 4'b0010 :
                     (X == 2'b10) ? 4'b0100 :
                     (X == 2'b11) ? 4'b1000 : 4'b0000;

    // 2-to-1 Multiplexer (Dataflow description)
    assign Y = (sel == 0) ? sum : enc_out;

endmodule
