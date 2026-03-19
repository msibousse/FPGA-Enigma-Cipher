
module cond_invert(
    input [3:0] in,
    input en,
    output reg [3:0] out
);
//Do not modify above this line
 always @ (*) begin
    if (en) begin
        if (in[1] == in[3]) begin
            out = {in[3], ~in[2], in[1], ~in[0]};
        end else begin
            out = in;
        end
    end else begin
        out = in;
    end
end

endmodule