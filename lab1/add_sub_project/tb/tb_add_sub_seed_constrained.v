`timescale 1ns/1ps

// SEED-BASED CONSTRAINED RANDOM TESTCASE
// - Uses local 'seed' variable with $random(seed) for reproducibility
// - Seed can be overridden from command line: vsim ... +SEED=<value>
module tb_add_sub_seed_constrained;

    reg  [3:0] a, b;
    reg        mode;
    wire [4:0] y;

    integer    seed;
    integer    count, i;
    integer    errors;

    reg  [4:0] expected;

    add_sub_4 dut (.a(a), .b(b), .mode(mode), .y(y));

    initial begin
        $display("============================================================");
        $display("TB: tb_add_sub_seed_constrained  --  SEED-BASED CONSTRAINED RANDOM TESTCASE");
        $display("============================================================");

        // Default seed; can override with +SEED=<value>
        if (!$value$plusargs("SEED=%d", seed)) begin
            seed = 32'h1234_5678;
        end
        $display("[TB tb_add_sub_seed_constrained] Using seed = %0d (0x%08h)", seed, seed);

        count  = 0;
        errors = 0;

        // Generate 30 valid constrained random tests
        while (count < 30) begin
            // Seed-based randomization
            a    = $random(seed);
            b    = $random(seed);
            mode = $random(seed);

            // Truncate to valid widths
            a    = a & 4'hF;
            b    = b & 4'hF;
            mode = mode & 1'b1;

            // Constraints:
            //  - ADD: keep a+b in range 0..31 (always true for 4-bit, but kept for style)
            //  - SUB: prefer a >= b so result not too negative
            if ( (mode == 1'b0 && (a + b) <= 5'd31) ||
                 (mode == 1'b1 && (a >= b)) ) begin

                #5; // allow combinational settle

                // Compute expected result
                if (mode == 1'b0)
                    expected = a + b;
                else
                    expected = a - b;

                if (y !== expected) begin
                    $display("RAND ERROR #%0d: a=%b b=%b mode=%b -> y=%b expected=%b",
                             count, a, b, mode, y, expected);
                    errors = errors + 1;
                end else begin
                    $display("RAND OK    #%0d: a=%b b=%b mode=%b -> y=%b",
                             count, a, b, mode, y);
                end

                count = count + 1;
            end
            // else: discard this sample, try again
        end

        if (errors == 0)
            $display("[TB tb_add_sub_seed_constrained] ALL %0d TESTS PASSED (seed=%0d)", count, seed);
        else
            $display("[TB tb_add_sub_seed_constrained] %0d / %0d TESTS FAILED (seed=%0d)",
                     errors, count, seed);

        $display("[TB tb_add_sub_seed_constrained] TESTCASE COMPLETED at time %0t", $time);
        $finish;
    end

endmodule
