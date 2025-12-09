`timescale 1ns/1ps

// DIRECT / DIRECTED TESTCASE
module tb_add_sub_direct;

    reg  [3:0] a, b;
    reg        mode;
    wire [4:0] y;

    add_sub_4 dut (.a(a), .b(b), .mode(mode), .y(y));

    initial begin
        $display("============================================================");
        $display("TB: tb_add_sub_direct  --  DIRECT / DIRECTED TESTCASE");
        $display("============================================================");
        $display("time  a    b    mode |  y");
        $monitor("%4t  %b  %b   %b   |  %b",
                 $time, a, b, mode, y);

        // ADD cases
        a = 4'd3;  b = 4'd5;  mode = 1'b0; #10;  // 3 + 5 = 8
        a = 4'd8;  b = 4'd7;  mode = 1'b0; #10;  // 8 + 7 = 15
        a = 4'd9;  b = 4'd9;  mode = 1'b0; #10;  // overflow case

        // SUB cases
        a = 4'd10; b = 4'd2;  mode = 1'b1; #10;  // 10 - 2 = 8
        a = 4'd5;  b = 4'd9;  mode = 1'b1; #10;  // negative result (2's complement)
        a = 4'd0;  b = 4'd0;  mode = 1'b1; #10;  // 0 - 0

        $display("[TB tb_add_sub_direct] TESTCASE COMPLETED at time %0t", $time);
        $finish;
    end

endmodule
