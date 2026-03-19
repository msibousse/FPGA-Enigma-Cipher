
module xor_cipher(
    input [3:0] in, key,
    output [3:0] out
);
//Do not modify above this line
    assign out = in ^ key;
//You can change "out" to be a reg if you want.


endmodule