// Serial Input BitStream Pattern Detector
module fsm_bspd(clk, reset, bit_in, det_out);
input clk, reset, bit_in;
output det_out;

reg det_out;
reg [1:0] current_state, next_state;

parameter s0 = 2'b00;
parameter s1 = 2'b01;
parameter s2 = 2'b10;
parameter s3 = 2'b11;


always @(posedge clk) begin 
	if (reset) current_state <= s0;
	else current_state <= next_state;	
end

always @(current_state or bit_in) begin
	// next_state = current_state;
	// det_out = 0;
	case (current_state)
		s0: begin 
					if (bit_in) begin
						next_state = s0;
						det_out = 0; 
					end
					else begin
						next_state = s1;
						det_out = 0;
					end
				end
 
		s1: begin 
					if (bit_in) begin
						next_state = s0;
						det_out = 0;
					end
					else begin
						next_state = s2;
						det_out = 0;
					end
				end
		s2: begin 
					if (bit_in) begin
						next_state = s3;
						det_out = 0;
					end 
					else begin
						next_state = s2;
						det_out = 0;
					end
		    end
		s3: begin 
					if (bit_in) begin
        		next_state = s0;
						det_out = 0;
					end 
					else begin
						next_state = s1;
						det_out = 1;
					end
				end

	endcase
end
endmodule

