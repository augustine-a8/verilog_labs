`timescale 1ns/1ps

module twin_reg_set(
    input   [7:0]   d,
    input           sel,
    input           clk,
    input           rst,
    output  [7:0]   q
);

    reg [7:0] f0;
    reg [7:0] f1;

    assign q = (sel) ? f1 : f0;

    always @(posedge clk) begin
        if (rst) begin
            f0 <= 8'b0;
            f1 <= 8'b0;
        end
        else begin
            if (sel)
                f1 <= d;
            else 
                f0 <= d;
        end
    end

endmodule
