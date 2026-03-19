module plusminus3(
    input [3:0] in,
    input en, plus,
    output reg [3:0] out
);
//Do not modify above this line
    always @(*) begin
        if (en) begin
          if (plus)
             out = in + 4'd3;   // add 3 if plus =1
          else
             out = in - 4'd3;   // subtract 3 if plus = 0
        end else begin
          out = in;

        end
    end

endmodule