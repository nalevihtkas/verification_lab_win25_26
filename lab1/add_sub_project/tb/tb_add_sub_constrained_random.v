`timescale 1ns/1ps

// CONSTRAINED RANDOM TESTCASE
module tb_add_sub_constrained_random;

    reg  [3:0] a, b;
    reg        mode;
    wire [4:0] y;
    integer    count;

    add_sub_4 dut (.a(a), .b(b), .mode(mode), .y(y));

    initial begin
        $display("============================================================");
        $display("TB: tb_add_sub_constrained_random  --  CONSTRAINED RANDOM TESTCASE");
        $display("============================================================");
        $display("Constraint: ADD only if a+b<=15, SUB only if a>=b");
        $display("time  a    b    mode |  y");

        count = 0;
        while (count < 20) begin
            a    = $random & 4'hF;
            b    = $random & 4'hF;
            mode = $random & 1'b1;

            if ( (mode == 1'b0 && (a + b) <= 5'd15) ||
                 (mode == 1'b1 && (a >= b)) ) begin
                #10;
                $display("%4t  %b  %b   %b   |  %b",
                         $time, a, b, mode, y);
                count = count + 1;
            end
        end

        $display("[TB tb_add_sub_constrained_random] TESTCASE COMPLETED at time %0t", $time);
        $finish;
    end

endmodule
