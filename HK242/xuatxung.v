module xuatxung (
    input clk, 
    input PulseIn,
    input [7:0] T1, T2,
    output reg PulseOut = 0,
    output reg [7:0] count = 0 // Ch? c?n 1 b? d?m dùng chung cho ti?t ki?m tài nguyên
);

    reg prePulseIn = 0;
    reg [1:0] state = 0; // 0: IDLE, 1: WAIT_T1, 2: PULSE_T2

    always @(posedge clk) begin
        prePulseIn <= PulseIn; // Luu tr?ng thái cu d? b?t c?nh lên

        case (state)
            0: begin // Tr?ng thái ch? c?nh lên
                PulseOut <= 0;
                count <= 1; // Kh?i t?o b? d?m t? 1
                if (prePulseIn == 0 && PulseIn == 1) 
                    state <= 1;
            end

            1: begin // Ð?m th?i gian tr? T1
                if (count < T1) begin
                    count <= count + 1;
                end else begin
                    count <= 1; // Reset d? d?m cho T2
                    state <= 2;
                end
            end

            2: begin // Xu?t xung T2
                PulseOut <= 1;
                if (count < T2) begin
                    count <= count + 1;
                end else begin
                    PulseOut <= 0;
                    state <= 0; // Quay v? ch? xung ti?p theo
                end
            end
        endcase
    end
endmodule