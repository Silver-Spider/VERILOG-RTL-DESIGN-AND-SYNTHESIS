`timescale 1ns/1ps

module timer (
    input clk,
    input rst,
    input en,
    output reg [3:0] count,
    output reg done
);

always @(posedge clk or posedge rst) begin
    if (rst) begin
        count <= 4'b0000;
        done <= 1'b0;
    end
    else if (en && !done) begin
        count <= count + 1'b1;

        if (count == 4'd14)
            done <= 1'b1;
    end
end

endmodule