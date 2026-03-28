`timescale 1ns/1ps

module tb_half_adder();

    reg tb_a, tb_b;
    wire tb_c, tb_s;

    half_adder dut(.s(tb_s), .c(tb_c), .a(tb_a), .b(tb_b));

    task drive_inputs(input reg a_in, input reg b_in);
        begin
            tb_a = a_in;
            tb_b = b_in;
            #10;
        end
    endtask

    initial begin
        drive_inputs(0, 0);
        drive_inputs(0, 1);
        drive_inputs(1, 0);
        drive_inputs(1, 1);

        #10;                     // extra delay so last values are captured
        $display("Half Adder Tests Complete");
        $finish;
    end

    initial begin
        $monitor("At time %t: a=%b, b=%b, s=%b, c=%b", $time, tb_a, tb_b, tb_s, tb_c);
    end

endmodule
