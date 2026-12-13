`timescale 1ns/1ps

module check_tb;
    reg clk = 0;
    reg rst = 0;
    wire [3:0] q;
    localparam [31:0] SEQUENCE = 32'h137FEC80;
    integer step;

    johnson_counter dut (.clk(clk), .rst(rst), .Q(q));
    always #5 clk = ~clk;

    initial begin
        #1 rst = 1;
        #1;
        if (q !== 4'b0000) $fatal(1, "initial asynchronous reset");
        rst = 0;
        for (step = 0; step < 17; step = step + 1) begin
            @(posedge clk);
            #1;
            if (q !== SEQUENCE[4*(7-(step%8)) +: 4])
                $fatal(1, "johnson_counter step=%0d state=%b", step+1, q);
        end
        #1 rst = 1;
        #1;
        if (q !== 4'b0000) $fatal(1, "asynchronous reset from nonzero state");
        $display("PASS johnson_counter: asynchronous reset and two full state cycles");
        $finish;
    end
endmodule
