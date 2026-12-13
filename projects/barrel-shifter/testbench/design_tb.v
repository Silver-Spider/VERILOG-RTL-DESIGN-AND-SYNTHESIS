`timescale 1ns/1ps

module barrel_shifter_tb;
reg [3:0] A;
reg [1:0] SEL;
wire [3:0] Y;

barrel_shifter dut(
    .A(A),
    .SEL(SEL),
    .Y(Y)
);

initial begin

    $shm_open("waves.shm");
    $shm_probe("AS");

    $monitor("Time=%0t A=%b SEL=%b Y=%b",
              $time, A, SEL, Y);

    A = 4'b1011;
    SEL = 2'b00; #10;
    SEL = 2'b01; #10;
    SEL = 2'b10; #10;
    SEL = 2'b11; #10;

    A= 4'b1100;
    SEL = 2'b00; #10;
    SEL = 2'b01; #10;
    SEL = 2'b10; #10;   
    SEL = 2'b11; #10;

    $finish;
end
endmodule