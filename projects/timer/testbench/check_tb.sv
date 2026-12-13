`timescale 1ns/1ps

module check_tb;
    reg clk = 0;
    reg rst = 0;
    reg en = 0;
    wire [3:0] count;
    wire done;
    integer next_count;

    timer dut (.clk(clk), .rst(rst), .en(en), .count(count), .done(done));
    always #5 clk = ~clk;

    task check_now(input [3:0] expected_count, input expected_done);
        if (count !== expected_count || done !== expected_done)
            $fatal(1, "timer expected count=%0d done=%b, got %0d %b",
                expected_count, expected_done, count, done);
    endtask

    task tick(input [3:0] expected_count, input expected_done);
        @(posedge clk);
        #1 check_now(expected_count, expected_done);
    endtask

    initial begin
        #1 rst = 1;
        #1 check_now(0, 0);
        rst = 0;
        tick(0, 0);
        en = 1;
        for (next_count = 1; next_count <= 5; next_count = next_count + 1)
            tick(next_count, 0);
        en = 0;
        repeat (3) tick(5, 0);
        en = 1;
        for (next_count = 6; next_count <= 15; next_count = next_count + 1)
            tick(next_count, next_count == 15);
        repeat (3) tick(15, 1);
        en = 0;
        tick(15, 1);
        rst = 1;
        #1 check_now(0, 0);
        rst = 0;
        en = 1;
        tick(1, 0);
        $display("PASS timer: reset, pause/resume, terminal count, sticky done, restart");
        $finish;
    end
endmodule
