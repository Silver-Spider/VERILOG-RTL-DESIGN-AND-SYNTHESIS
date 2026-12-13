`timescale 1ns/1ps

module alu_tb;

reg [3:0] A,B ;
reg [2:0] SEL;
wire [3:0] Y;
wire Carry;
wire Zero;

alu dut (
    .A(A),
    .B(B),
    .SEL(SEL),
    .Y(Y),
    .Carry(Carry),
    .Zero(Zero)
);

initial begin
    $shm_open("waves.shm");
    $shm_probe("AS");

    $monitor("Time=%0t A=%b B=%b SEL=%b Y=%b Carry=%b Zero=%b",
              $time, A, B, SEL, Y, Carry, Zero);
    
    A = 4'b1010;
    B = 4'b0011;

    SEL = 3'b000; #10; // Addition
    SEL = 3'b001; #10; // Subtraction
    SEL = 3'b010; #10; // AND
    SEL = 3'b011; #10; // OR
    SEL = 3'b100; #10; // XOR
    SEL = 3'b101; #10; // NOT
    SEL = 3'b110; #10; // Left shift
    SEL = 3'b111; #10; // Right shift

    A = 15; B = 1;
    SEL = 3'b000; #10; // Carry and Zero test

    A = 3; B = 5;
    SEL = 3'b001; #10; // Borrow test

    A = 5; B = 5;
    SEL = 3'b001; #10; // Zero test

    $finish;
end

endmodule