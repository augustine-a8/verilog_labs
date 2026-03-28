`timescale 1ns/1ps

module tb_twin_reg_set();

    reg [7:0]   tb_d;
    reg         tb_clk, tb_rst, tb_sel;
    wire [7:0]  tb_q;

    // Connect to your module
    twin_reg_set dut(
        .d(tb_d), .clk(tb_clk), .rst(tb_rst), .sel(tb_sel), .q(tb_q)
    );

    // Your Task (Simplified)
    task drive_inputs(input [7:0] in_d, input in_rst, input in_sel);
        begin
            @(negedge tb_clk); // Drive on negedge to avoid race conditions
            tb_d   = in_d;
            tb_rst = in_rst;
            tb_sel = in_sel;
        end
    endtask

    // Clock Generation
    always #5 tb_clk = ~tb_clk;

    initial begin
        // Initialize
        tb_clk = 0;
        drive_inputs(8'h00, 1, 0); // Start with Reset
        drive_inputs(8'h00, 0, 0); // Release Reset

        // --- Step 1: Write 'AA' into f0 ---
        drive_inputs(8'hAA, 0, 0); 
        
        // --- Step 2: Swap to f1 and write 'BB' ---
        // While we do this, f0 should "freeze" at 'AA'
        drive_inputs(8'hBB, 0, 1);

        // --- Step 3: Change data to 'FF' while still on f1 ---
        // This overwrites f1, but f0 should STILL be 'AA'
        drive_inputs(8'hFF, 0, 1);

        // --- Step 4: Swap back to f0 ---
        drive_inputs(8'h00, 0, 0); 
        // Logic: q should instantly show 'AA' because we never touched f0 
        // while sel was 1.

        #20 $finish;
    end

    // Instead of $monitor, do this:
    always @(posedge tb_clk) begin
        $display("Time=%0t | sel=%b | d=%h | q=%h", $time, tb_sel, tb_d, tb_q);
    end

endmodule
