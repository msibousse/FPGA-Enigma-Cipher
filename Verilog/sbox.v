
module sbox(
    input [3:0] in,
    input en,
    output reg [3:0] out
);
//Do not modify above this line
always @ (*) begin
    if (en) begin
        case (in)
            0:    out = 10;  // 0 -> 10
            1:    out = 14;  // 1 -> 14
            2:    out = 13;  // 2 -> 13
            3:    out = 7;   // 3 -> 7
            4:    out = 15;  // 4 -> 15
            5:    out = 9;   // 5 -> 9
            6:    out = 8;   // 6 -> 8
            7:    out = 3;   // 7 -> 3
            8:    out = 6;   // 8 -> 6
            9:    out = 5;   // 9 -> 5
            10:   out = 0;  // 10 -> 10
            11:   out = 12;  // 11 -> 12
            12:   out = 11;   // 12 -> 1
            13:   out = 2;   // 13 -> 4
            14:   out = 1;   // 14 -> 2
            15:   out = 4;  // 15 -> 11
            default: out = 0;
        endcase
    end else begin
        out = in; // If 'en' is low, pass input directly to output
    end
end

endmodule