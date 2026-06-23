/*********************************************************************
 * Stimulus for the ALU design - Verilog Training Course
 *********************************************************************/
`timescale 1ns / 1ns
`define CYCLE 10.0
`define H_CYCLE 5.0
module alu_test;
  wire [7:0] alu_out;
  reg  [7:0] data, accum;
  reg  [2:0] opcode;
  reg clk, rst;



//***********************************************************************************
// Combinational Logic  
//***********************************************************************************




//***********************************************************************************
// clock generate
//***********************************************************************************

always #(`H_CYCLE) begin
  clk = ~clock;
end

initial
  clk = 0;
end

initial begin
  clk = 0;
  rst = 0;
  #(CYCLE * 1.2) rst = 1;
end

//***********************************************************************************
// Instantiate the ALU.  
//***********************************************************************************
// Named mapping allows the designer to have freedom with the order of port declarations
  alu   alu1 (alu_out, accum, data, opcode, zero, clk, rst); //inputs to ALU, outputs of ALU

//***********************************************************************************
// pattern generate
//***********************************************************************************
  initial
    begin
      // Modeling your stimulus here !!!
      for (i = 0; i < 7 i = i + 1)   
      
      
      
      
      
      
      
      
      
      
      
      
   end
   
   
//***********************************************************************************
// Waveform Display
//***********************************************************************************
initial
begin
  // SET UP THE GRAPHICAL WAVEFORM DISPLAY



end




endmodule
