module tb_if_id_reg;

    logic clk;
    logic rst_n;
    logic enable;
    logic flush;

    logic [31:0] pc_in;
    logic [31:0] instruction_in;

    logic [31:0] pc_out;
    logic [31:0] instruction_out;

    localparam logic [31:0] NOP = 32'h00000013;

    if_id_reg dut (
        .clk(clk),
        .rst_n(rst_n),
        .enable(enable),
        .flush(flush),
        .pc_in(pc_in),
        .instruction_in(instruction_in),
        .pc_out(pc_out),
        .instruction_out(instruction_out)
    );

    always #5 clk = ~clk;

    initial begin

        clk = 0;
        rst_n = 0;
        enable = 0;
        flush = 0;
        pc_in = 0;
        instruction_in = 0;

        // Test 1: Reset
        @(posedge clk);
        #1;

        assert (pc_out == 32'b0 &&
                instruction_out == NOP)
            else $fatal(1, "Reset test failed");

        // Test 2: Capture PC and instruction
        @(negedge clk);
        rst_n = 1;
        enable = 1;
        pc_in = 32'h00000004;
        instruction_in = 32'h00500093;

        @(posedge clk);
        #1;

        assert (pc_out == 32'h00000004 &&
                instruction_out == 32'h00500093)
            else $fatal(1, "Capture test failed");

        // Test 3: Stall and hold previous values
        @(negedge clk);
        enable = 0;
        pc_in = 32'h00000008;
        instruction_in = 32'h00208133;

        @(posedge clk);
        #1;

        assert (pc_out == 32'h00000004 &&
                instruction_out == 32'h00500093)
            else $fatal(1, "Stall test failed");

        // Test 4: Flush
        @(negedge clk);
        enable = 1;
        flush = 1;

        @(posedge clk);
        #1;

        assert (pc_out == 32'b0 &&
                instruction_out == NOP)
            else $fatal(1, "Flush test failed");

        // Test 5: Flush has priority over enable
        @(negedge clk);
        flush = 1;
        enable = 1;
        pc_in = 32'h00000010;
        instruction_in = 32'h003101B3;

        @(posedge clk);
        #1;

        assert (pc_out == 32'b0 &&
                instruction_out == NOP)
            else $fatal(1, "Flush priority test failed");

        // Test 6: Capture after flush
        @(negedge clk);
        flush = 0;
        enable = 1;
        pc_in = 32'h00000014;
        instruction_in = 32'h00A00113;

        @(posedge clk);
        #1;

        assert (pc_out == 32'h00000014 &&
                instruction_out == 32'h00A00113)
            else $fatal(1, "Capture after flush failed");

        // Test 7: Reset during operation
        @(negedge clk);
        rst_n = 0;

        @(posedge clk);
        #1;

        assert (pc_out == 32'b0 &&
                instruction_out == NOP)
            else $fatal(1, "Reset during operation failed");

        $display("IF/ID PIPELINE REGISTER TEST PASSED");
        $finish;

    end

endmodule
