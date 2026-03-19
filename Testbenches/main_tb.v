`timescale 1ns/100ps

module main_tb();
    integer outfile;
    reg [7:0] sw;
    reg [3:0] in;
    reg [3:0] key;
    reg [3:0] btn;
    reg negate_en;
    reg cond_en;
    reg plusminus_en;
    reg sbox_en;
    wire [3:0] out;

    main uut(sw, btn, out);

    always begin
        #1
        if(in < 15) in = in + 1;
    end

    always @ (*) begin
        sw[3:0] = in;
        sw[7:4] = key;
        btn[3] = cond_en;
        btn[1] = plusminus_en;
        btn[0] = negate_en;
        btn[2] = sbox_en;
    end

    initial begin
        $dumpvars(0, main_tb);
        outfile = $fopen("main_out.txt", "w");
        $fmonitor(outfile, "%h,%h", in, out);
        $monitor("\t%h,%h", in, out);
        $display("\nNo ciphers enabled");
        in = 0;
        key = 0;
        cond_en = 0;
        plusminus_en = 0;
        negate_en = 0;
        sbox_en = 0;
        #16.1
        $display("\nKey = b1010");
        in = 0;
        key = 4'b1010;
        #16
        $display("\n+-3, Key = 1100");
        in = 0;
        key = 4'b1100;
        plusminus_en = 1;
        #16
        $display("\nCond. Invert, +-3, Key = 0011");
        in = 0;
        cond_en = 1;
        key = 4'b0011;
        #16
        $display("\nNegate, Cond. Inv., +-3, Key = 1001");
        in = 0;
        negate_en = 1;
        key = 4'b1001;
        #16
        $display("\nSbox, Negate, Cond.Inv., +-3, Key = 0110");
        in = 0;
        sbox_en = 1;
        key = 4'b0110;
        #16

        $finish;
    end

endmodule
