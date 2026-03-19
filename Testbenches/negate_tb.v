`timescale 1ns/100ps
module negate_tb();
    reg [3:0] in;
    reg en;
    wire [3:0] out;
    integer outfile;

    negate uut(in, en, out);

    initial begin
        $dumpvars(0, negate_tb);
        outfile = $fopen("negate_out.txt", "w");
        $fmonitor(outfile, "%d,%d,%d", en, in, out);
        in = 0;
        en = 0;
        #16.1
        in = 0;
        en = 1;
        #16
        $finish;
    end

    always begin
        #1
        if(in < 15) in = in + 1;
    end

endmodule