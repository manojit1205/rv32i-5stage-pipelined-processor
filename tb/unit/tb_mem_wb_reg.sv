module tb_mem_wb_reg;

    logic clk;
    logic rst_n;

    // Data inputs
    logic [31:0] alu_result_in;
    logic [31:0] mem_data_in;
    logic [31:0] pc_plus4_in;

    // Destination register
    logic [4:0] rd_addr_in;

    // Control inputs
    logic reg_write_in;
    logic [1:0] wb_sel_in;

    // Data outputs
    logic [31:0] alu_result_out;
    logic [31:0] mem_data_out;
    logic [31:0] pc_plus4_out;

    // Destination register
    logic [4:0] rd_addr_out;

    // Control outputs
    logic reg_write_out;
    logic [1:0] wb_sel_out;

    mem_wb_reg dut (
        .clk(clk),
        .rst_n(rst_n),

        .alu_result_in(alu_result_in),
        .mem_data_in(mem_data_in),
        .pc_plus4_in(pc_plus4_in),

        .rd_addr_in(rd_addr_in),

        .reg_write_in(reg_write_in),
        .wb_sel_in(wb_sel_in),

        .alu_result_out(alu_result_out),
        .mem_data_out(mem_data_out),
        .pc_plus4_out(pc_plus4_out),

        .rd_addr_out(rd_addr_out),

        .reg_write_out(reg_write_out),
        .wb_sel_out(wb_sel_out)
    );

    always #5 clk = ~clk;

    initial begin

        // Initialize inputs
        clk = 0;
        rst_n = 0;

        alu_result_in = 0;
        mem_data_in = 0;
        pc_plus4_in = 0;
        rd_addr_in = 0;

        reg_write_in = 0;
        wb_sel_in = 0;

        // Test 1: Reset
        @(posedge clk);
        #1;

        assert (
            alu_result_out == 0 &&
            mem_data_out == 0 &&
            pc_plus4_out == 0 &&
            rd_addr_out == 0 &&
            reg_write_out == 0 &&
            wb_sel_out == 0
        ) else $fatal(1, "Reset test failed");

        // Test 2: ALU result writeback
        @(negedge clk);

        rst_n = 1;
        alu_result_in = 32'h12345678;
        mem_data_in = 32'h00000000;
        pc_plus4_in = 32'h00001004;
        rd_addr_in = 5'd5;

        reg_write_in = 1;
        wb_sel_in = 2'b00;

        @(posedge clk);
        #1;

        assert (
            alu_result_out == 32'h12345678 &&
            mem_data_out == 32'h00000000 &&
            pc_plus4_out == 32'h00001004 &&
            rd_addr_out == 5'd5 &&
            reg_write_out == 1 &&
            wb_sel_out == 2'b00
        ) else $fatal(1, "ALU writeback test failed");

        // Test 3: Memory data writeback
        @(negedge clk);

        alu_result_in = 32'h00002000;
        mem_data_in = 32'hAABBCCDD;
        pc_plus4_in = 32'h00002004;
        rd_addr_in = 5'd10;

        reg_write_in = 1;
        wb_sel_in = 2'b01;

        @(posedge clk);
        #1;

        assert (
            alu_result_out == 32'h00002000 &&
            mem_data_out == 32'hAABBCCDD &&
            pc_plus4_out == 32'h00002004 &&
            rd_addr_out == 5'd10 &&
            reg_write_out == 1 &&
            wb_sel_out == 2'b01
        ) else $fatal(1, "Memory writeback test failed");

        // Test 4: PC + 4 writeback for JAL/JALR
        @(negedge clk);

        alu_result_in = 32'h00003000;
        mem_data_in = 32'h00000000;
        pc_plus4_in = 32'h00003004;
        rd_addr_in = 5'd1;

        reg_write_in = 1;
        wb_sel_in = 2'b10;

        @(posedge clk);
        #1;

        assert (
            pc_plus4_out == 32'h00003004 &&
            rd_addr_out == 5'd1 &&
            reg_write_out == 1 &&
            wb_sel_out == 2'b10
        ) else $fatal(1, "PC + 4 writeback test failed");

        // Test 5: Register write disabled
        @(negedge clk);

        reg_write_in = 0;
        wb_sel_in = 2'b00;
        rd_addr_in = 5'd0;

        @(posedge clk);
        #1;

        assert (
            reg_write_out == 0 &&
            rd_addr_out == 5'd0
        ) else $fatal(1, "Register write control test failed");

        // Test 6: Reserved writeback selection
        @(negedge clk);

        wb_sel_in = 2'b11;
        reg_write_in = 0;

        @(posedge clk);
        #1;

        assert (wb_sel_out == 2'b11)
            else $fatal(1, "Reserved selection capture failed");

        // Test 7: Reset during operation
        @(negedge clk);

        rst_n = 0;

        @(posedge clk);
        #1;

        assert (
            alu_result_out == 0 &&
            mem_data_out == 0 &&
            pc_plus4_out == 0 &&
            rd_addr_out == 0 &&
            reg_write_out == 0 &&
            wb_sel_out == 0
        ) else $fatal(1, "Reset during operation failed");

        $display("MEM/WB PIPELINE REGISTER TEST PASSED");
        $finish;

    end

endmodule
