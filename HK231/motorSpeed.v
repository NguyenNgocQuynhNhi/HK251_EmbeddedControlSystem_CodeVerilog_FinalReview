module motorSpeed (ENCA, ENCB, clk, D, temp, countT);
    input ENCA, ENCB, clk;
    output reg [15:0] D = 16'h00;
    
    reg preENCA = 0;
    output reg [14:0] temp = 15'h00; // B? d?m th?i gian
    output reg [2:0] countT = 0;     // B? d?m s? c?nh ENCA
    
    wire rising_edge = (preENCA == 0 && ENCA == 1);

    always @(posedge clk) begin
        preENCA <= ENCA;

        // B? d?m th?i gian luôn ch?y
        if (temp < 15'h7FFF) 
            temp <= temp + 1'b1;

        if (rising_edge) begin
            if (countT == 0) begin
                // C?nh th? 1: B?t d?u do
                temp <= 0;
                countT <= 1;
            end
            else if (countT < 4) begin
                // C?nh th? 2, 3, 4: Ti?p t?c d?m
                countT <= countT + 1'b1;
            end
            else begin
                // C?nh th? 5: Ðã d? 4 chu k?
                D[14:0] <= temp;
                D[15]   <= ENCB; // Xác d?nh chi?u quay
                
                // Reset d? chu?n b? cho 4 chu k? ti?p theo
                temp <= 0;
                countT <= 1; 
            end
        end
    end
endmodule