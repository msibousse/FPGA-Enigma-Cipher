
`timescale 1ns/100ps
module xor_cipher_tb();
    reg [7:0] in;
    wire [3:0] out;
    integer outfile;

    xor_cipher uut(in[3:0], in[7:4], out);

    initial begin
        $dumpvars(0, xor_cipher_tb);
        outfile = $fopen("xor_out.txt", "w");
        $fmonitor(outfile, "%b,%b,%b", in[7:4], in[3:0], out);
        in = 0;
        #256
        $finish;
    end

    always begin
        #1
        if(in < 256) in = in + 1;
    end

endmodule