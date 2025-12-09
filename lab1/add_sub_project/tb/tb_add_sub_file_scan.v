`timescale 1ns/1ps

    // FILE I/O–BASED TESTCASE USING $fopen/$fscanf (CSV-style)
    // Reads: a,b,mode,expected_y from vectors/test_inputs.txt
    module tb_add_sub_file_scan;

        reg  [3:0] a, b;
        reg        mode;
        wire [4:0] y;

        reg  [4:0] expected_y;
        integer    file_handle;
        integer    r, line_no, errors;

        // For header tokens
        reg [80*8:1] h1, h2, h3, h4;

        add_sub_4 dut (.a(a), .b(b), .mode(mode), .y(y));

        initial begin
            $display("============================================================");
            $display("TB: tb_add_sub_file_scan  --  FILE I/O TESTCASE ($fscanf CSV)");
            $display("============================================================");

            errors  = 0;
            line_no = 0;

            file_handle = $fopen("vectors/test_inputs.txt", "r");
            if (file_handle == 0) begin
                $display("ERROR: Could not open vectors/test_inputs.txt");
                $finish;
            end

            // Read and discard header line: a,b,mode,exp_y
            r = $fscanf(file_handle, "%s,%s,%s,%s
", h1, h2, h3, h4);
            $display("[TB tb_add_sub_file_scan] Header: %0s,%0s,%0s,%0s", h1, h2, h3, h4);

            // Read each test vector line: binary a,b,mode,expected_y
            while (!$feof(file_handle)) begin
                r = $fscanf(file_handle, "%b,%b,%b,%b
", a, b, mode, expected_y);
                if (r == 4) begin
                    line_no = line_no + 1;
                    #5; // allow y to settle (combinational)
                    if (y !== expected_y) begin
                        $display("LINE %0d: TEST FAILED: a=%b b=%b mode=%b expected=%b got=%b",
                                 line_no, a, b, mode, expected_y, y);
                        errors = errors + 1;
                    end else begin
                        $display("LINE %0d: TEST PASSED: a=%b b=%b mode=%b y=%b",
                                 line_no, a, b, mode, y);
                    end
                end
                else if (r != -1) begin
                    // r == -1 means EOF reached cleanly; any other partial read warn
                    $display("WARNING: Partial/invalid line encountered (return=%0d)", r);
                end
            end

            $fclose(file_handle);

            if (errors == 0)
                $display("[TB tb_add_sub_file_scan] ALL FILE-BASED TESTS PASSED");
            else
                $display("[TB tb_add_sub_file_scan] FILE-BASED TESTS FAILED: %0d errors", errors);

            $display("[TB tb_add_sub_file_scan] TESTCASE COMPLETED at time %0t", $time);
            $finish;
        end

    endmodule
