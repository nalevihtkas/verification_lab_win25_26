`timescale 1ns/1ps

// SELF-CHECKING TESTCASE (internal reference function)
module tb_add_sub_self_check;

    reg  [3:0] a, b;
    reg        mode;
    wire [4:0] y;
    reg  [4:0] expected;

    integer i, j;
    integer errors;

    add_sub_4 dut (.a(a), .b(b), .mode(mode), .y(y));

    // Reference model as a function
    function [4:0] add_sub_model;
        input [3:0] fa, fb;
        input       fmode;
        begin
            if (fmode == 1'b0)
                add_sub_model = fa + fb;
            else
                add_sub_model = fa - fb;
        end
    endfunction

    initial begin
        $display("============================================================");
        $display("TB: tb_add_sub_self_check  --  SELF-CHECKING TESTCASE");
        $display("============================================================");
        errors = 0;

        // Exhaustive over a and b for both modes
        for (mode = 0; mode <= 1; mode = mode + 1) begin
            for (i = 0; i < 16; i = i + 1) begin
                for (j = 0; j < 16; j = j + 1) begin
                    a = i[3:0];
                    b = j[3:0];

                    #5; // allow y to settle

                    expected = add_sub_model(a, b, mode);
                    if (y !== expected) begin
                        $display("ERROR: a=%b b=%b mode=%b -> y=%b expected=%b",
                                 a, b, mode, y, expected);
                        errors = errors + 1;
                    end
                end
            end
        end

        if (errors == 0)
            $display("[TB tb_add_sub_self_check] SELF-CHECK PASSED: no mismatches");
        else
            $display("[TB tb_add_sub_self_check] SELF-CHECK FAILED: %0d mismatches", errors);

        $display("[TB tb_add_sub_self_check] TESTCASE COMPLETED at time %0t", $time);
        $finish;
    end

endmodule
