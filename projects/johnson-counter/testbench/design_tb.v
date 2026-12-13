`timescale 1ns/1ps

module johnson_counter_tb;

reg clk, rst;
wire [3:0] Q;

johnson_counter dut (
    .clk(clk),
    .rst(rst),
    .Q(Q)
);

initial clk = 0;
always #5 clk = ~clk;

initial begin
    rst = 1;
    #10 rst = 0;
    #100;
    $finish;
end

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, johnson_counter_tb);
end

endmodule