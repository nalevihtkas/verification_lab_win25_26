`timescale 1ns/1ps

// FILE I/O–BASED TESTCASE USING $readmemb
module tb_add_sub_file_io;

    reg  [3:0] a, b;
    reg        mode;
    wire [4:0] y;

    // Memory for test vectors: width = 9 (4+4+1), depth = 32
    reg [8:0] vectors [0:31];
    integer i, num_vectors;
    integer log_f;

    add_sub_4 dut (.a(a), .b(b), .mode(mode), .y(y));

    initial begin
        $display("============================================================");
        $display("TB: tb_add_sub_file_io  --  FILE I/O–BASED TESTCASE ($readmemb)");
        $display("============================================================");

        // Open log file
        log_f = $fopen("add_sub_results.log", "w");
        if (log_f == 0) begin
            $display("ERROR: Could not open add_sub_results.log");
            $finish;
        end

        // Read vectors from file
        $readmemb("vectors/add_sub_vectors.txt", vectors);

        // Number of vectors (set to actual number of lines used)
        num_vectors = 6; // update if you add more lines

        for (i = 0; i < num_vectors; i = i + 1) begin
            {a, b, mode} = vectors[i];
            #10;

            $display("Vector %0d: a=%b b=%b mode=%b -> y=%b",
                     i, a, b, mode, y);
            $fdisplay(log_f,
                      "Vector %0d: a=%b b=%b mode=%b -> y=%b",
                      i, a, b, mode, y);
        end

        $fclose(log_f);
        $display("[TB tb_add_sub_file_io] Results written to add_sub_results.log");
        $display("[TB tb_add_sub_file_io] TESTCASE COMPLETED at time %0t", $time);
        $finish;
    end

endmodule
