module negate(
    input signed [3:0] in,
    input en,
    output reg [3:0] out
);
//Do not modify above this line
always @(*) begin
   if (en == 1)
      out = -in;
   else
   out = in;
end

endmodule