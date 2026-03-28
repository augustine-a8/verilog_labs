`timescale 1ns/1ps

module tb_full_adder();

    reg     [3:0]   tb_a;
    reg     [3:0]   tb_b;
    reg             tb_c_in;
    wire    [3:0]   tb_s;
    wire            tb_c_out;

    full_adder dut(.a(tb_a), .b(tb_b), .c_in(tb_c_in), .s(tb_s), .c_out(tb_c_out));

    task drive_inputs(input reg [3:0] in_a, input reg [3:0] in_b, input reg in_c_in);
        begin
            tb_a    = in_a;
            tb_b    = in_b;
            tb_c_in = in_c_in;
            #10;
        end
    endtask

    initial begin
        drive_inputs(4'b1010, 4'b1111, 0);

        $display("Full Adder Tests Complete");
        $finish;
    end

    initial begin
        $monitor("At time %t: a=%b, b=%b, c_in=%b, sum=%b, c_out=%b", $time, tb_a, tb_b, tb_c_in, tb_s, tb_c_out);
    end

endmodule
