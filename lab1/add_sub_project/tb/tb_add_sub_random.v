`timescale 1ns/1ps

// PURE RANDOM TESTCASE
module tb_add_sub_random;

    reg  [3:0] a, b;
    reg        mode;
    wire [4:0] y;
    integer    i;

    add_sub_4 dut (.a(a), .b(b), .mode(mode), .y(y));

    initial begin
        $display("============================================================");
        $display("TB: tb_add_sub_random  --  PURE RANDOM TESTCASE");
        $display("============================================================");
        $display("time  a    b    mode |  y");

        for (i = 0; i < 20; i = i + 1) begin
            a    = $random;     // truncates to 4 bits
            b    = $random;
            mode = $random;     // truncates to 1 bit

            #10;
            $display("%4t  %b  %b   %b   |  %b",
                     $time, a, b, mode, y);
        end

        $display("[TB tb_add_sub_random] TESTCASE COMPLETED at time %0t", $time);
        $finish;
    end

endmodule
