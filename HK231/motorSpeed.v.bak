module motorSpeed (ENCA, ENCB, clk, D, temp, countT);
	input ENCA, ENCB, clk;
	output reg [15:0] D = 16'h00;
	
	reg dir = 0;
	reg preENCA = 0;
	reg preENCB = 0;
	
	output reg [14:0] temp = 15'h00;
	output reg [2:0] countT = 0;
	
	always @(posedge clk)
	begin
		preENCA <= ENCA;
		
		if ({preENCA, ENCA} == 2'b01)
			begin
				dir <= ENCB; 	// ENCB = 0 -> thuan, ENCB = 1 -> nghich
				countT <= countT + 1;
			end
			
		if (temp < 16'hFF)
			begin
				temp <= temp + 1;
			end
		else 
			begin
				temp <= 16'hFF;
			end
			
		if (countT == 4) 
			begin
				D[14:0] <= temp;
				D[15] <= dir;
				temp <= 0;
				countT <= 0;
			end
	end
endmodule