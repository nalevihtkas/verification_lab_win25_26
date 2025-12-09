`timescale 1ns/1ps

// SEQUENTIAL PATTERN TESTCASE
module tb_add_sub_sequential;

    reg  [3:0] a, b;
    reg        mode;
    wire [4:0] y;
    integer    i;

    add_sub_4 dut (.a(a), .b(b), .mode(mode), .y(y));

    initial begin
        $display("============================================================");
        $display("TB: tb_add_sub_sequential  --  SEQUENTIAL PATTERN TESTCASE");
        $display("============================================================");
        $display("time  a    b    mode |  y");

        // 1) ADD: a = 0..15, b = constant 3
        mode = 1'b0;
        b    = 4'd3;
        for (i = 0; i < 16; i = i + 1) begin
            a = i[3:0];
            #10;
            $display("%4t  %b  %b   %b   |  %b",
                     $time, a, b, mode, y);
        end

        // 2) SUB: b = 0..15, a = constant 10
        mode = 1'b1;
        a    = 4'd10;
        for (i = 0; i < 16; i = i + 1) begin
            b = i[3:0];
            #10;
            $display("%4t  %b  %b   %b   |  %b",
                     $time, a, b, mode, y);
        end

        $display("[TB tb_add_sub_sequential] TESTCASE COMPLETED at time %0t", $time);
        $finish;
    end

endmodule
