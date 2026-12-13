`timescale 1ns/1ps

module barrel_shifter (
    input [3:0] A,
    input [1:0] SEL,
    output reg [3:0] Y
);

always @(*) begin
    case (SEL)
        2'b00: Y = A;
        2'b01: Y = {A[0], A[3:1]};
        2'b10: Y = {A[1:0], A[3:2]};
        2'b11: Y = {A[2:0], A[3]};
        default: Y = 4'b0000;
    endcase
end

endmodule