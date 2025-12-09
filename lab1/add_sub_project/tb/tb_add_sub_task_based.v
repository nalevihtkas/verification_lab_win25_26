`timescale 1ns/1ps

// TASK-BASED TESTCASE
module tb_add_sub_task_based;

    reg  [3:0] a, b;
    reg        mode;
    wire [4:0] y;

    add_sub_4 dut (.a(a), .b(b), .mode(mode), .y(y));

    task apply_add_sub_vec(
        input [3:0] ta,
        input [3:0] tb,
        input       tmode
    );
    begin
        a    = ta;
        b    = tb;
        mode = tmode;
        #10;
        $display("time=%4t a=%b b=%b mode=%b -> y=%b",
                 $time, a, b, mode, y);
    end
    endtask

    initial begin
        $display("============================================================");
        $display("TB: tb_add_sub_task_based  --  TASK-BASED TESTCASE");
        $display("============================================================");

        apply_add_sub_vec(4'd1,  4'd2,  1'b0); // 1 + 2
        apply_add_sub_vec(4'd7,  4'd8,  1'b0); // overflow
        apply_add_sub_vec(4'd9,  4'd4,  1'b1); // 9 - 4
        apply_add_sub_vec(4'd5,  4'd9,  1'b1); // negative result
        apply_add_sub_vec(4'd0,  4'd0,  1'b0); // 0 + 0

        $display("[TB tb_add_sub_task_based] TESTCASE COMPLETED at time %0t", $time);
        $finish;
    end

endmodule
