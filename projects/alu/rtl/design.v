`timescale 1ns/1ps

module alu (
    input [3:0] A, B,
    input [2:0] SEL,
    output reg [3:0] Y,
    output reg Carry,
    output Zero
);

always @(*) begin
    Y = 4'b0000;
    Carry = 1'b0;

    case (SEL)
        3'b000: {Carry, Y} = {1'b0, A} + {1'b0, B};
        3'b001: {Carry, Y} = {1'b0, A} - {1'b0, B};
        3'b010: Y = A & B;
        3'b011: Y = A | B;
        3'b100: Y = A ^ B;
        3'b101: Y = ~A;
        3'b110: Y = A << 1;
        3'b111: Y = A >> 1;
        default: Y = 4'b0000;
    endcase
end

assign Zero = (Y == 4'b0000);

endmodule
