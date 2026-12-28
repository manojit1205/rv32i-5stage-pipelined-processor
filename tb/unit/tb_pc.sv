module tb_pc;

    logic clk;
    logic rst_n;
    logic pc_en;
    logic [31:0] pc_next;
    logic [31:0] pc_current;

    pc dut (
        .clk(clk),
        .rst_n(rst_n),
        .pc_en(pc_en),
        .pc_next(pc_next),
        .pc_current(pc_current)
    );

    always #5 clk = ~clk;

    initial begin

        clk = 0;
        rst_n = 0;
        pc_en = 0;
        pc_next = 0;

        // Reset test
        #12;
        assert (pc_current == 0) else $fatal("Reset failed");

        // PC update test
        rst_n = 1;
        pc_en = 1;
        pc_next = 32'h00000004;
        #10;
        assert (pc_current == 32'h00000004)
            else $fatal("PC update failed");

        // PC hold test
        pc_en = 0;
        pc_next = 32'h00000008;
        #10;
        assert (pc_current == 32'h00000004)
            else $fatal("PC hold failed");

        // Next PC update
        pc_en = 1;
        #10;
        assert (pc_current == 32'h00000008)
            else $fatal("Second PC update failed");

        $display("PC TEST PASSED");
        $finish;

    end

endmodule
