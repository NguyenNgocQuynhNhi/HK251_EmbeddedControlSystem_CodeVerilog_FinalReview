module xuatxung (
    input clk, 
    input PulseIn,
    input [7:0] T1, T2,
    output reg PulseOut = 0,
    output reg [7:0] countT1 = 8'h00,
    output reg [7:0] countT2 = 8'h00
);

    reg prePulseIn = 0;
    reg [1:0] state = 2'b00; // 00: IDLE, 01: WAIT_T1, 10: PULSE_T2

    always @(posedge clk) begin
        // Cap nhat tín hieu de phát hien canh lên
        prePulseIn <= PulseIn;
        
        case (state)
            2'b00: begin // Trang thái nghi (IDLE)
                PulseOut = 0;
                countT1 = 0;
                countT2 = 0;
                // Phát hien canh lên
                if (prePulseIn == 0 && PulseIn == 1) begin
                    state = 2'b01; // Chuyen sang doi T1
                end
            end

            2'b01: begin // Ðang dem thoi gian tre T1
                if (countT1 < T1) begin
                    countT1 = countT1 + 1;
                end else begin
                    countT1 = 0;
                    PulseOut = 1;
                    state = 2'b10; // Ðã du T1, chuyen sang xuat xung T2
                end
            end

            2'b10: begin // Ðang xuat xung muc 1 (T2)
//                PulseOut <= 1;
                if (countT2 < T2) begin
                    countT2 = countT2 + 1;
                end else begin
                    countT2 = 0;
                    PulseOut = 0;
                    state = 2'b00; // Xong nhiem vu, quay ve IDLE
                end
            end
            
            default: state = 2'b00;
        endcase
    end
    
endmodule