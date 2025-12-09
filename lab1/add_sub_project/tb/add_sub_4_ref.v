`timescale 1ns/1ps

// Golden reference module for add_sub_4
module add_sub_4_ref (
    input  [3:0] a,
    input  [3:0] b,
    input        mode,
    output [4:0] y
);
    reg [4:0] y_r;
    assign y = y_r;

    always @(*) begin
        case (mode)
            1'b0:   y_r = a + b;
            1'b1:   y_r = a - b;
            default: y_r = 5'b0;
        endcase
    end
endmodule
