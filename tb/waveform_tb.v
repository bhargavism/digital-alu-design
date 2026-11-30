`timescale 1ns/1ps
module waveform_tb;
    reg [7:0] a, b;
    reg [2:0] op;
    wire [7:0] result;
    wire zero, negative, carry, overflow;
    alu dut (.a(a),.b(b),.op(op),.result(result),.zero(zero),
             .negative(negative),.carry(carry),.overflow(overflow));
    initial begin
        $dumpfile("alu.vcd");
        $dumpvars(0, waveform_tb);
        a=8'd15; b=8'd10; op=0; #10;
        a=8'd255; b=8'd1; op=0; #10;
        a=8'd127; b=8'd1; op=0; #10;
        a=8'd5; b=8'd10; op=1; #10;
        a=8'hA5; b=8'h3C; op=2; #10;
        op=3; #10;
        op=4; #10;
        op=5; #10;
        op=6; #10;
        op=7; #10;
        $finish;
    end
endmodule
