// File: tb_seq_detector_var.v
`timescale 1ns/1ps

module tb_seq_detector_var;

    parameter MAX_LEN = 16;

    reg clk, rst_n, din;
    reg [$clog2(MAX_LEN):0] seq_len;
    reg [MAX_LEN-1:0]       seq_bits;
    wire detected;

    // DUT
    seq_detector_var #(
        .MAX_LEN(MAX_LEN)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .seq_len(seq_len),
        .seq_bits(seq_bits),
        .din(din),
        .detected(detected)
    );

    // Clock
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_seq_detector_var);

        rst_n   = 0;
        seq_len = 4;
        seq_bits = 16'b0000_0000_0000_1011;  // "1011"
        din = 0;

        #20 rst_n = 1;

        // Input stream "1011011"
        repeat (2) @(posedge clk);
        din <= 1;
        @(posedge clk);
        din <= 0;
        @(posedge clk);
        din <= 1;
        @(posedge clk);
        din <= 1;
        @(posedge clk);
        din <= 0;
        @(posedge clk);
        din <= 1;
        @(posedge clk);
        din <= 1;

        repeat (5) @(posedge clk);

        $finish;
    end

endmodule
