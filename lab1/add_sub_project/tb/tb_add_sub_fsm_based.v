`timescale 1ns/1ps

// FSM-BASED TESTCASE (drives DUT via simple state machine)
module tb_add_sub_fsm_based;

    reg  [3:0] a, b;
    reg        mode;
    wire [4:0] y;

    reg        clk, reset;
    reg  [2:0] state;
    integer    errors;

    add_sub_4 dut (.a(a), .b(b), .mode(mode), .y(y));

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // FSM to generate scenarios
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= 3'd0;
            a     <= 4'd0;
            b     <= 4'd0;
            mode  <= 1'b0;
        end else begin
            case (state)
                3'd0: begin
                    // Initialize
                    a    <= 4'd0;
                    b    <= 4'd0;
                    mode <= 1'b0;
                    state <= 3'd1;
                end
                3'd1: begin
                    // Scenario 1: ADD 2 + 3 = 5
                    a    <= 4'd2;
                    b    <= 4'd3;
                    mode <= 1'b0;
                    state <= 3'd2;
                end
                3'd2: begin
                    // Scenario 2: SUB 9 - 6 = 3
                    a    <= 4'd9;
                    b    <= 4'd6;
                    mode <= 1'b1;
                    state <= 3'd3;
                end
                3'd3: begin
                    // Scenario 3: SUB 10 - 5 = 5
                    a    <= 4'd10;
                    b    <= 4'd5;
                    mode <= 1'b1;
                    state <= 3'd4;
                end
                3'd4: begin
                    // Scenario 4: ADD 0 + 0 = 0
                    a    <= 4'd0;
                    b    <= 4'd0;
                    mode <= 1'b0;
                    state <= 3'd5;
                end
                3'd5: begin
                    // Done state
                    state <= 3'd5;
                end
                default: state <= 3'd5;
            endcase
        end
    end

    // Checker logic on each clock edge
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            errors <= 0;
        end else begin
            case (state)
                3'd2: begin
                    // Check result of scenario 1 (2 + 3 = 5)
                    if (y !== (4'd2 + 4'd3)) begin
                        $display("FSM CHECK FAILED (state 2): expected %0d, got %0d", (4'd2 + 4'd3), y);
                        errors = errors + 1;
                    end else begin
                        $display("FSM CHECK PASSED (state 2): 2 + 3 = %0d", y);
                    end
                end
                3'd3: begin
                    // Check result of scenario 2 (9 - 6 = 3)
                    if (y !== (4'd9 - 4'd6)) begin
                        $display("FSM CHECK FAILED (state 3): expected %0d, got %0d", (4'd9 - 4'd6), y);
                        errors = errors + 1;
                    end else begin
                        $display("FSM CHECK PASSED (state 3): 9 - 6 = %0d", y);
                    end
                end
                3'd4: begin
                    // Check result of scenario 3 (10 - 5 = 5)
                    if (y !== (4'd10 - 4'd5)) begin
                        $display("FSM CHECK FAILED (state 4): expected %0d, got %0d", (4'd10 - 4'd5), y);
                        errors = errors + 1;
                    end else begin
                        $display("FSM CHECK PASSED (state 4): 10 - 5 = %0d", y);
                    end
                end
                3'd5: begin
                    // Check result of scenario 4 (0 + 0 = 0)
                    if (y !== (4'd0 + 4'd0)) begin
                        $display("FSM CHECK FAILED (state 5): expected %0d, got %0d", (4'd0 + 4'd0), y);
                        errors = errors + 1;
                    end else begin
                        $display("FSM CHECK PASSED (state 5): 0 + 0 = %0d", y);
                    end

                    if (errors == 0)
                        $display("[TB tb_add_sub_fsm_based] ALL FSM CHECKS PASSED");
                    else
                        $display("[TB tb_add_sub_fsm_based] FSM CHECKS FAILED: %0d errors", errors);

                    $display("[TB tb_add_sub_fsm_based] TESTCASE COMPLETED at time %0t", $time);
                    $finish;
                end
            endcase
        end
    end

    // Testbench initialization
    initial begin
        $display("============================================================");
        $display("TB: tb_add_sub_fsm_based  --  FSM-BASED TESTCASE");
        $display("============================================================");

        reset = 1'b1;
        #12;
        reset = 1'b0;
    end

endmodule
