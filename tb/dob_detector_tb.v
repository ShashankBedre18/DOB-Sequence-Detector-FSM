`timescale 1ns/1ps
module dob_detector_tb;
    reg clk, rst, din;
    wire dout;
    dob_detector DUT(
        .clk(clk),
        .rst(rst),
        .din(din),
        .dout(dout)
    );
    always #5 clk = ~clk;
    initial begin
        clk = 0;
        rst = 1;
        din = 0;
        #10 rst = 0;
        din = 1; #10;
        din = 0; #10;
        din = 1; #10;
        din = 0; #10;
        din = 1; #10;
        din = 0; #10;
        din = 1; #10;
        din = 1; #10;
        din = 1; #10;
        din = 0; #20;
        $finish;
    end
endmodule
