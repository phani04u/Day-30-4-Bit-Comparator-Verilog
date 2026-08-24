`timescale 1ns / 1ps
module COMP(
    input [3:0] A,
    input [3:0] B,
    output reg  EQ_OUT,
    output  reg GT_OUT,
    output  reg LT_OUT
    );
always @(A,B) begin
  if (A==B) begin
     EQ_OUT = 1'b1;
  end
  else begin
     EQ_OUT = 1'b0;
  end
  if (A>B) begin
        GT_OUT = 1'b1;
  end
  else begin
        GT_OUT = 1'b0;
   end
  if (A<B) begin
      LT_OUT = 1'b1;
  end
  else begin
        LT_OUT = 1'b0;
  end
end
endmodule


