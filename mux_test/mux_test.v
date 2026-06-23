module mux_test;

// Signal declaration
	reg a, b, sel;

// MUX instance
	mux mux (out, a, b, sel);

// Apply Stimulus
initial
begin
    // ** Add stimulus here **
	a = 0; b = 0; sel = 0;
	#5 a = 0; b = 0; sel = 1;
	#5 a = 0; b = 1; sel = 0;
	#5 a = 0; b = 1; sel = 1;
	#5 a = 1; b = 0; sel = 0;
	#5 a = 1; b = 0; sel = 1;
	#5 a = 1; b = 1; sel = 0;
	#5 a = 1; b = 1; sel = 1;	
	#5 $finish;
    // ** Add stimulus here **
end


//  Display Results  
initial  // print all changes to all signal values
	$monitor($time,, "a = %b \t b = %b \t sel = %b \t out = %b", a, b, sel, out);



//  Waveform Record  
initial begin
	$dumpfile("mux.vcd");
	$dumpvars;
	end




endmodule
