`timescale 1ns/1ps

module check_tb;
    reg [3:0] a, b;
    reg [2:0] sel;
    wire [3:0] y;
    wire carry, zero;
    reg [3:0] expected_y;
    reg expected_carry;
    integer i, j, op;

    alu dut (.A(a), .B(b), .SEL(sel), .Y(y), .Carry(carry), .Zero(zero));

    initial begin
        for (i = 0; i < 16; i = i + 1)
            for (j = 0; j < 16; j = j + 1)
                for (op = 0; op < 8; op = op + 1) begin
                    a = i; b = j; sel = op;
                    expected_carry = 0;
                    case (op)
                        0: begin expected_y = i + j; expected_carry = (i + j > 15); end
                        1: begin expected_y = i - j; expected_carry = (i < j); end
                        2: expected_y = i & j;
                        3: expected_y = i | j;
                        4: expected_y = i ^ j;
                        5: expected_y = ~i;
                        6: expected_y = i * 2;
                        7: expected_y = i / 2;
                    endcase
                    #1;
                    if ({y, carry, zero} !== {expected_y, expected_carry, (expected_y == 0)})
                        $fatal(1, "alu A=%0d B=%0d SEL=%0d", i, j, op);
                end
        $display("PASS alu: 2048 binary input/opcode combinations");
        $finish;
    end
endmodule
