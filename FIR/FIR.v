module FIR(Dout, Din, clk, reset);
input [7:0]Din, clk, reset;
output [17:0]Dout;
reg [7:0]SR1, SR2, SR3, SR4, SR5, SR6, SR7, SR8; 

parameter h0 = 7;
parameter h1 = 17;
parameter h2 = 32;
parameter h3 = 46;
parameter h4 = 52;
parameter h5 = 46;
parameter h6 = 32;
parameter h7 = 17;
parameter h8 = 7;

always @(posedge clk) 
  begin
    
    if (reset) 
      begin 
        SR1 <= 0; SR2 <=0; SR3 <= 0; SR4 <= 0; SR5 <= 0; SR6 <= 0; SR7 <= 0; SR8 <= 0;
      end
    else 
      begin
        SR1 <= Din;
        SR2 <= SR1;
        SR3 <= SR2;
        SR4 <= SR3;
        SR5 <= SR4;
        SR6 <= SR5;
        SR7 <= SR6;
        SR8 <= SR7;
      end
  end
  assign Dout = (Din * h0) + (SR1 * h1) + (SR2 * h2) + (SR3 * h3) + (SR4 * h4) + (SR5 * h5) + (SR6 * h6) + (SR7 * h7) + (SR8 * h8);
endmodule
