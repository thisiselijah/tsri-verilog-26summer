/*********************************************************************
 * Stimulus for the ALU design - Verilog Training Course
 *********************************************************************/
`timescale 1ns / 1ns
`define CYCLE 20.0
`define H_CYCLE 10.0

module alu_test;
  wire [7:0] alu_out;
  wire zero;
  reg  [7:0] data, accum;
  reg  [2:0] opcode;
  reg clk, rst;



//***********************************************************************************
// Combinational Logic  
//***********************************************************************************
initial 
  begin
    accum = 8'h0B; 
    data = 8'h05;
  end



//***********************************************************************************
// clock generate
//***********************************************************************************

always #(`H_CYCLE) begin
  clk = ~clk;
end

initial begin
  clk = 1'bx;
  rst = 1'b1;
  #(`CYCLE * 2) rst = 1'b0;
end

//***********************************************************************************
// Instantiate the ALU.  
//***********************************************************************************
// Named mapping allows the designer to have freedom with the order of port declarations
  alu   alu1 
  (.alu_out(alu_out), .accum(accum), .data(data), .opcode(opcode), .zero(zero), .clk(clk), .reset(rst)); //inputs to ALU, outputs of ALU

//***********************************************************************************
// pattern generate
//***********************************************************************************
initial
  begin
    // Modeling your stimulus here !!!
    @(negedge rst);
    for (integer i = 0; i <= 7; i = i + 1) 
      begin
        opcode = i[2:0];
        @(negedge clk);

        casez (opcode) 
          3'b000: begin
            if (alu_out !== accum) begin
              $display("TEST FAIL at %t", $time);
            end
          end
          3'b001: begin
            if (alu_out !== (accum+data)) begin
              $display("TEST FAIL at %t", $time);
            end
          end
          3'b010: begin
            if (alu_out != (accum-data)) begin
              $display("TEST FAIL at %t", $time);
            end
          end
          3'b011: begin
            if (alu_out != (accum&data)) begin
              $display("TEST FAIL at %t", $time);
            end
          end
          3'b100: begin
            if (alu_out != (accum^data)) begin
              $display("TEST FAIL at %t", $time);
            end
          end
          3'b101: begin
            if (alu_out != ((accum[7] == 1) ? ~accum + 8'b1 : accum)) begin
              $display("TEST FAIL at %t", $time);
            end
          end
          3'b110: begin
            if (alu_out != (~accum + 8'b1)) begin
              $display("TEST FAIL at %t", $time);
            end
          end
          3'b111: begin
            if (alu_out != data) begin
              $display("TEST FAIL at %t", $time);
            end
          end
        endcase

      end
      $finish;

  end

initial
  begin
    $monitor($time, " OPCODE: %b \t accum: %d \t data: %d \t alu_out: %d \t zero: %b", opcode, accum, data, alu_out, zero);
  end
   
   
//***********************************************************************************
// Waveform Display
//***********************************************************************************
initial
  begin
    // SET UP THE GRAPHICAL WAVEFORM DISPLAY
    $dumpfile("alu.vcd");   // The VCD Database
    $dumpvars;
  end


endmodule
