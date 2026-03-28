`timescale 1ns/1ps

module full_adder(
    input   [3:0]   a,
    input   [3:0]   b,
    input           c_in,
    output  [3:0]   s,
    output          c_out
);

    wire n1 ,n2, n3;

    adder add0(.a(a[0]), .b(b[0]), .c_in(c_in), .s(s[0]),   .c_out(n1));
    adder add1(.a(a[1]), .b(b[1]), .c_in(n1),   .s(s[1]),   .c_out(n2));
    adder add2(.a(a[2]), .b(b[2]), .c_in(n2),   .s(s[2]),   .c_out(n3));
    adder add3(.a(a[3]), .b(b[3]), .c_in(n3),   .s(s[3]),   .c_out(c_out));

endmodule
