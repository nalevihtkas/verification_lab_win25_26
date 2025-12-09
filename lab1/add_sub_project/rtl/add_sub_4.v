`timescale 1ns/1ps

// 4-bit Adder/Subtractor
// mode = 0 -> ADD, mode = 1 -> SUB
module add_sub_4 (
    input  [3:0] a,
    input  [3:0] b,
    input        mode,   // 0 = ADD, 1 = SUB
    output reg [4:0] y
);

    always @(*) begin
        case (mode)
            1'b0:  y = a + b;    // ADD
            1'b1:  y = a - b;    // SUB (2's complement subtraction)
            default: y = 5'b0;
        endcase
    end

endmodule
