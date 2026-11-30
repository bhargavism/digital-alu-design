`timescale 1ns/1ps
// 8-bit combinational ALU. For subtraction, carry means borrow.
module alu (
    input wire [7:0] a, b,
    input wire [2:0] op,
    output reg [7:0] result,
    output wire zero, negative,
    output reg carry, overflow
);
    reg [8:0] extended;
    always @* begin
        result = 8'h00;
        extended = 9'h000;
        carry = 1'b0;
        overflow = 1'b0;
        case (op)
            3'b000: begin
                extended = {1'b0, a} + {1'b0, b};
                result = extended[7:0];
                carry = extended[8];
                overflow = (a[7] == b[7]) && (result[7] != a[7]);
            end
            3'b001: begin
                result = a - b;
                carry = (a < b);
                overflow = (a[7] != b[7]) && (result[7] != a[7]);
            end
            3'b010: result = a & b;
            3'b011: result = a | b;
            3'b100: result = a ^ b;
            3'b101: result = ~a;
            3'b110: begin result = a << 1; carry = a[7]; end
            3'b111: begin result = a >> 1; carry = a[0]; end
            default: result = 8'h00;
        endcase
    end
    assign zero = (result == 8'h00);
    assign negative = result[7];
endmodule
