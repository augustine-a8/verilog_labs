`timescale 1ns/1ps

module d_flip_flop_w_async_rst(
    input       d,
    input       rst,
    input       clk,
    output  reg q
);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            q <= 0;
        end
        else begin
            q <= d;
        end
    end

endmodule
