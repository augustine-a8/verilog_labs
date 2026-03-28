`timescale 1ns/1ps

module decoder(y, a);

input   wire    [1:0] y;
output  reg     [3:0] a;

always @(*) begin
    case (y)
        2'b00:      a = 4'b0001;
        2'b01:      a = 4'b0010;
        2'b10:      a = 4'b0100;
        2'b11:      a = 4'b1000;
        default:    a = 4'b0000;
    endcase
end

endmodule
