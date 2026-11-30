`timescale 1ns/1ps
module alu_tb;
    reg [7:0] a, b;
    reg [2:0] op;
    wire [7:0] result;
    wire zero, negative, carry, overflow;
    integer x, y, k, arithmetic, signed_a, signed_b, signed_result;
    integer count;
    reg [7:0] expected;
    reg expected_carry, expected_overflow;
    alu dut (.a(a), .b(b), .op(op), .result(result), .zero(zero),
             .negative(negative), .carry(carry), .overflow(overflow));
    initial begin
        count = 0;
        for (k = 0; k < 8; k = k + 1) begin
            for (x = 0; x < 256; x = x + 1) begin
                for (y = 0; y < 256; y = y + 1) begin
                    a = x[7:0]; b = y[7:0]; op = k[2:0];
                    expected = 0; expected_carry = 0; expected_overflow = 0;
                    signed_a = (x >= 128) ? x - 256 : x;
                    signed_b = (y >= 128) ? y - 256 : y;
                    case (k)
                        0: begin
                            arithmetic = x + y;
                            signed_result = signed_a + signed_b;
                            expected = arithmetic[7:0];
                            expected_carry = arithmetic > 255;
                            expected_overflow = signed_result > 127 || signed_result < -128;
                        end
                        1: begin
                            arithmetic = x - y;
                            signed_result = signed_a - signed_b;
                            expected = arithmetic[7:0];
                            expected_carry = arithmetic < 0;
                            expected_overflow = signed_result > 127 || signed_result < -128;
                        end
                        2: expected = x & y;
                        3: expected = x | y;
                        4: expected = x ^ y;
                        5: expected = 255 - x;
                        6: begin expected = (2*x) % 256; expected_carry = x >= 128; end
                        7: begin expected = x / 2; expected_carry = x % 2; end
                    endcase
                    #1;
                    if (result !== expected || zero !== (expected == 0) ||
                        negative !== expected[7] || carry !== expected_carry ||
                        overflow !== expected_overflow) begin
                        $display("FAIL op=%b a=%h b=%h actual=%h expected=%h", op,a,b,result,expected);
                        $fatal(1, "ALU result or flag mismatch");
                    end
                    count = count + 1;
                end
            end
            $display("PASS opcode %03b: 65536 input pairs", k[2:0]);
        end
        $display("PASS: %0d exhaustive ALU checks", count);
        $finish;
    end
endmodule
