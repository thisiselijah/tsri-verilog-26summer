/********************************************************************
 * Model of RAM Memory - Verilog Training Course.
 *********************************************************************/

`timescale 1ns / 1ns

module mem(data,addr,read,write);
  inout [7:0] data;
  input [4:0] addr;
  input       read, write;
  reg [7:0] shadow_data;
  reg [7:0] mem [0:31];
  // reg [7:0] data;
  /*always @(*) begin
    if (read) begin 
      data <= mem[addr];
    end
  end*/

  assign data = (read) ? mem[addr] : 8'bzzzzzzzz;  
  
  always @(posedge write) begin
    shadow_data = data;
    mem[addr] = shadow_data;
  end

endmodule
