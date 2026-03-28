`timescale 1ns/1ps

module d_flip_flop_w_sync_rst(
    input       d,
    input       rst,
    input       clk,
    output reg  q
);

    always @(posedge clk) begin
        if (rst) begin
            q <= 1;
        end
        else begin
            q <= d;
        end
    end

endmodule
