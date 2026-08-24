`timescale 1ns / 1ps
module COM_TB;
reg [3:0] A;
reg [3:0] B;
wire EQ_OUT;
wire GT_OUT;
wire LT_OUT;
COMP DUT (
    .A(A),
    .B(B),
    .EQ_OUT(EQ_OUT),
    .GT_OUT(GT_OUT),
    .LT_OUT(LT_OUT)
);
initial begin
    // A = B
    A = 4'b0101; B = 4'b0101; #10;
    // A > B
    A = 4'b1001; B = 4'b0011; #10;
    // A < B
    A = 4'b0010; B = 4'b0111; #10;
    // A > B
    A = 4'b1111; B = 4'b1000; #10;
    // A < B
    A = 4'b0011; B = 4'b1100; #10;
    // A = B
    A = 4'b1010; B = 4'b1010; #10;
    $finish;
end
endmodule
