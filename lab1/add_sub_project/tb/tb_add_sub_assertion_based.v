`timescale 1ns/1ps

// ASSERTION-BASED TESTCASE (pure Verilog style with task)
module tb_add_sub_assertion_based;

    reg  [3:0] a, b;
    reg        mode;
    wire [4:0] y;

    integer errors;

    add_sub_4 dut (.a(a), .b(b), .mode(mode), .y(y));

    // Custom assertion task
    task assert_result;
        input [4:0] expected;
        input [3:0] ta, tb;
        input       tmode;
    begin
        if (y !== expected) begin
            $display("ASSERTION FAILED: a=%0d b=%0d mode=%0d expected=%0d got=%0d",
                     ta, tb, tmode, expected, y);
            errors = errors + 1;
        end else begin
            $display("ASSERTION PASSED: a=%0d b=%0d mode=%0d result=%0d",
                     ta, tb, tmode, y);
        end
    end
    endtask

    initial begin
        $display("============================================================");
        $display("TB: tb_add_sub_assertion_based  --  ASSERTION-BASED TESTCASE");
        $display("============================================================");

        errors = 0;

        // Testcase 1: ADD 3 + 2 = 5
        a = 4'd3; b = 4'd2; mode = 1'b0;
        #10;
        assert_result(a + b, a, b, mode);

        // Testcase 2: SUB 7 - 4 = 3
        a = 4'd7; b = 4'd4; mode = 1'b1;
        #10;
        assert_result(a - b, a, b, mode);

        // Testcase 3: ADD with zero
        a = 4'd0; b = 4'd9; mode = 1'b0;
        #10;
        assert_result(a + b, a, b, mode);

        // Testcase 4: SUB with zero
        a = 4'd9; b = 4'd0; mode = 1'b1;
        #10;
        assert_result(a - b, a, b, mode);

        // Testcase 5: Overflow ADD
        a = 4'd15; b = 4'd15; mode = 1'b0;
        #10;
        assert_result(a + b, a, b, mode);

        // Summary
        if (errors == 0)
            $display("[TB tb_add_sub_assertion_based] ALL ASSERTIONS PASSED");
        else
            $display("[TB tb_add_sub_assertion_based] ASSERTIONS FAILED: %0d errors", errors);

        $display("[TB tb_add_sub_assertion_based] TESTCASE COMPLETED at time %0t", $time);
        $finish;
    end

endmodule
