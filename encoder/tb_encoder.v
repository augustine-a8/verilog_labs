`timescale 1ns/1ps

module tb_encoder();

    reg     [3:0]   tb_i;
    wire    [1:0]   tb_q;

    encoder dut(.i(tb_i), .q(tb_q));

    task drive_inputs(input reg [3:0] i_in);
        begin
            tb_i = i_in;
            #10;
        end
    endtask

    initial begin
        drive_inputs(4'b0001);
        drive_inputs(4'b0100);
        drive_inputs(4'b0010);
        drive_inputs(4'b1000);

        #10;
        $display("Encoder Tests Complete");
        $finish;
    end

    initial begin
        $monitor("At time %t: i=%b, q=%b", $time, tb_i, tb_q);
    end

endmodule
