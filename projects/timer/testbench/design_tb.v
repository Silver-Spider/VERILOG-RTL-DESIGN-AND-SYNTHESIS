`timescale 1ns/1ps

module timer_tb;

reg clk, rst, en;
wire [3:0] count;
wire done;

timer dut (
    .clk(clk),
    .rst(rst),
    .en(en),
    .count(count),
    .done(done)
);

initial clk = 0;
always #5 clk = ~clk;

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, timer_tb);

    rst = 1; en = 0;

    #10 rst = 0; en = 1;
    #50 en = 0;
    #30 en = 1;
    #120 rst = 1;
    #10 rst = 0;
    #50 $finish;
end

endmodule