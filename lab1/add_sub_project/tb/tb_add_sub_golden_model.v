`timescale 1ns/1ps

// GOLDEN REFERENCE MODEL–BASED SELF-CHECKING TESTCASE
module tb_add_sub_golden_model;

    reg  [3:0] a, b;
    reg        mode;
    wire [4:0] y_dut;
    wire [4:0] y_ref;

    integer i, j;
    integer errors;

    add_sub_4     dut (.a(a), .b(b), .mode(mode), .y(y_dut));
    add_sub_4_ref ref (.a(a), .b(b), .mode(mode), .y(y_ref));

    initial begin
        $display("============================================================");
        $display("TB: tb_add_sub_golden_model  --  GOLDEN REFERENCE MODEL TESTCASE");
        $display("============================================================");
        errors = 0;

        // Exhaustive over a, b for both modes
        for (mode = 0; mode <= 1; mode = mode + 1) begin
            for (i = 0; i < 16; i = i + 1) begin
                for (j = 0; j < 16; j = j + 1) begin
                    a = i[3:0];
                    b = j[3:0];
                    #5;

                    if (y_dut !== y_ref) begin
                        $display("MISMATCH: a=%b b=%b mode=%b | dut=%b ref=%b",
                                 a, b, mode, y_dut, y_ref);
                        errors = errors + 1;
                    end
                end
            end
        end

        if (errors == 0)
            $display("[TB tb_add_sub_golden_model] GOLDEN MODEL CHECK PASSED");
        else
            $display("[TB tb_add_sub_golden_model] GOLDEN MODEL CHECK FAILED: %0d mismatches", errors);

        $display("[TB tb_add_sub_golden_model] TESTCASE COMPLETED at time %0t", $time);
        $finish;
    end

endmodule
