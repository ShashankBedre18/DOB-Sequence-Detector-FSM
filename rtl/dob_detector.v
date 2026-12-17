module dob_detector(
    input clk,
    input rst,
    input din,
    output reg dout
);
    reg [3:0] current_state, next_state;
    parameter S0 = 4'd0,
              S1 = 4'd1,
              S2 = 4'd2,
              S3 = 4'd3,
              S4 = 4'd4,
              S5 = 4'd5,
              S6 = 4'd6,
              S7 = 4'd7,
              S8 = 4'd8;
    always @(posedge clk) begin
        if (rst)
            current_state <= S0;
        else
            current_state <= next_state;
    end
    always @(*) begin
        case (current_state)
            S0: next_state = din ? S1 : S0;
            S1: next_state = din ? S1 : S2;
            S2: next_state = din ? S3 : S0;
            S3: next_state = din ? S1 : S4;
            S4: next_state = din ? S5 : S0;
            S5: next_state = din ? S1 : S6;
            S6: next_state = din ? S7 : S0;
            S7: next_state = din ? S8 : S6;
            S8: next_state = din ? S1 : S2;
            default: next_state = S0;
        endcase
    end
    always @(*) begin
        if (current_state == S8 && din == 1'b1)
            dout = 1'b1;
        else
            dout = 1'b0;
    end
endmodule
