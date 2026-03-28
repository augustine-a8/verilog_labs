`timescale 1ns/1ps

module tb_decoder();

reg     [1:0] tb_y;
wire    [3:0] tb_a;

decoder dut(.y(tb_y), .a(tb_a));

task drive_inputs(input reg [1:0] y_in);
    begin
        tb_y = y_in;
        #10;
    end
endtask

initial begin
    drive_inputs(2'b00);
    drive_inputs(2'b01);
    drive_inputs(2'b10);
    drive_inputs(2'b11);

    #10;
    $display("Decoder Tests Complete");
    $finish;
end

initial begin
    $monitor("At time %t: y=%b, a=%b", $time, tb_y, tb_a);
end

endmodule
