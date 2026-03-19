
module main(
    input [7:0] sw,
    input [3:0] btn,
    output [3:0] led
);
//Do not modify above this line
// naming wires
wire [3:0] condinvert1_sbox1;
wire [3:0] sbox1_plus3;
wire [3:0] plus3_negation1;
wire [3:0] negation_xor;
wire [3:0] xor_negation2;
wire [3:0] negation2_minus3;
wire [3:0] minus3_sbox2;
wire [3:0] sbox2_condinvert2;


// 1. Conditional Invert
cond_invert ci1(
     .in(sw[3:0]),
     .en(btn[3]),
     .out(condinvert1_sbox1)
);

// 2. SBox
sbox s1(
     .in(condinvert1_sbox1),
     .en(btn[2]),
     .out(sbox1_plus3)
);

// 3. +3 (before XOR)
plusminus3 p1(
     .in(sbox1_plus3),
     .en(btn[1]),
     .plus(1'b1),
     .out(plus3_negation1)
);

// 4. First Negation
negate n1(
     .in(plus3_negation1),
     .en(btn[0]),
     .out(negation_xor)
);

// 5. XOR (center of cipher)
xor_cipher xc1(
     .in(negation_xor),
     .key(sw[7:4]),
     .out(xor_negation2)
);

// 6. Second Negation (mirror)
negate n2(
     .in(xor_negation2),
     .en(btn[0]),
     .out(negation2_minus3)
);

// 7. -3 (after XOR)
plusminus3 p2(
     .in(negation2_minus3),
     .en(btn[1]),
     .plus(1'b0),
     .out(minus3_sbox2)
);

// 8. Second SBox (mirror)
sbox s2(
     .in(minus3_sbox2),
     .en(btn[2]),
     .out(sbox2_condinvert2)
);

// 9. Second Conditional Invert (mirror)
cond_invert ci2(
     .in(sbox2_condinvert2),
     .en(btn[3]),
     .out(led)
);
endmodule