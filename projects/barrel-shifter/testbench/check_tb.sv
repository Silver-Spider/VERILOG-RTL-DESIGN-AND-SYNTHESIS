`timescale 1ns/1ps

module check_tb;
    reg [3:0] a;
    reg [1:0] sel;
    wire [3:0] y;
    reg [3:0] expected;
    integer value, shift, bit_index;

    barrel_shifter dut (.A(a), .SEL(sel), .Y(y));

    initial begin
        for (value = 0; value < 16; value = value + 1)
            for (shift = 0; shift < 4; shift = shift + 1) begin
                a = value; sel = shift;
                for (bit_index = 0; bit_index < 4; bit_index = bit_index + 1)
                    expected[bit_index] = a[(bit_index + shift) % 4];
                #1;
                if (y !== expected)
                    $fatal(1, "barrel_shifter A=%0d SEL=%0d", value, shift);
            end
        $display("PASS barrel_shifter: 64 binary input/rotation combinations");
        $finish;
    end
endmodule
