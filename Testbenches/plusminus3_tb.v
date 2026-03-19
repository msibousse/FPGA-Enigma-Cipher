`timescale 1ns/100ps
module plusminus3_tb();
    reg [3:0] in;
    reg en, plus;
    wire [3:0] out;
    integer outfile;

    plusminus3 uut(in, en, plus, out);

    initial begin
        $dumpvars(0, plusminus3_tb);
        outfile = $fopen("plusminus3_out.txt", "w");
        $fmonitor(outfile, "%d,%d,%d", en, in, out);
        in = 0;
        plus = 0;
        en = 0;
        #16.1
        in = 0;
        en = 1;
        #16
        in = 0;
        plus = 1;
        en = 0;
        #16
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

