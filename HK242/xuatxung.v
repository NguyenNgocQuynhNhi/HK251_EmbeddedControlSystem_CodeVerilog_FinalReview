module xuatxung (clk, T1, T2, PulseIn, PulseOut, countT1, countT2);
	input clk, 	PulseIn;
	input [7:0]	T1, T2;
	
	output reg PulseOut = 0;
	output reg [7:0] countT1 = 8'h00;
	output reg [7:0] countT2 = 8'h00;
	
	reg prePulseIn = 0;
	
	always @(posedge clk)
	begin
		prePulseIn <= PulseIn;
		if ({prePulseIn, PulseIn} == 2'b01)
			begin
				if (countT1 < 8'hFF)
					begin
						countT1 = countT1 + 1;
					end
				else 
					begin
						countT1 = 8'hFF;
					end
					
				if (countT2 < 8'hFF)
					begin
						countT2 = countT2 + 1;
					end
				else
					begin
						countT2 = 8'hFF;
					end
			end

		if (countT1 == T1)
			begin
				PulseOut = 1;
				countT1 = 0;
			end
			
		if (countT2 == T2)
			begin
				PulseOut = 0;
				countT2 = 0;
			end
	end
	
endmodule