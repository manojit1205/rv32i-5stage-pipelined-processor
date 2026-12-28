module tb_ex_mem_reg;

    logic clk;
    logic rst_n;

    // Data inputs
    logic [31:0] alu_result_in;
    logic [31:0] store_data_in;
    logic [31:0] pc_plus4_in;

    // Register input
    logic [4:0] rd_addr_in;

    // Control inputs
    logic reg_write_in;
    logic mem_read_in;
    logic mem_write_in;
    logic [1:0] wb_sel_in;

    // Data outputs
    logic [31:0] alu_result_out;
    logic [31:0] store_data_out;
    logic [31:0] pc_plus4_out;

    // Register output
    logic [4:0] rd_addr_out;

    // Control outputs
    logic reg_write_out;
    logic mem_read_out;
    logic mem_write_out;
    logic [1:0] wb_sel_out;

    ex_mem_reg dut (
        .clk(clk),
        .rst_n(rst_n),

        .alu_result_in(alu_result_in),
        .store_data_in(store_data_in),
        .pc_plus4_in(pc_plus4_in),

        .rd_addr_in(rd_addr_in),

        .reg_write_in(reg_write_in),
        .mem_read_in(mem_read_in),
        .mem_write_in(mem_write_in),
        .wb_sel_in(wb_sel_in),

        .alu_result_out(alu_result_out),
        .store_data_out(store_data_out),
        .pc_plus4_out(pc_plus4_out),

        .rd_addr_out(rd_addr_out),

        .reg_write_out(reg_write_out),
        .mem_read_out(mem_read_out),
        .mem_write_out(mem_write_out),
        .wb_sel_out(wb_sel_out)
    );

    always #5 clk = ~clk;

    initial begin

        // Initialize inputs
        clk = 0;
        rst_n = 0;

        alu_result_in = 0;
        store_data_in = 0;
        pc_plus4_in = 0;
        rd_addr_in = 0;

        reg_write_in = 0;
        mem_read_in = 0;
        mem_write_in = 0;
        wb_sel_in = 0;

        // Test 1: Reset
        @(posedge clk);
        #1;

        assert (
            alu_result_out == 0 &&
            store_data_out == 0 &&
            pc_plus4_out == 0 &&
            rd_addr_out == 0 &&
            reg_write_out == 0 &&
            mem_read_out == 0 &&
            mem_write_out == 0 &&
            wb_sel_out == 0
        ) else $fatal(1, "Reset test failed");

        // Test 2: Capture EX stage data and controls
        @(negedge clk);

        rst_n = 1;

        alu_result_in = 32'h00001000;
        store_data_in = 32'h12345678;
        pc_plus4_in = 32'h00001004;
        rd_addr_in = 5'd10;

        reg_write_in = 1;
        mem_read_in = 1;
        mem_write_in = 0;
        wb_sel_in = 2'b01;

        @(posedge clk);
        #1;

        assert (
            alu_result_out == 32'h00001000 &&
            store_data_out == 32'h12345678 &&
            pc_plus4_out == 32'h00001004
        ) else $fatal(1, "Data capture failed");

        assert (rd_addr_out == 5'd10)
            else $fatal(1, "Register address capture failed");

        assert (
            reg_write_out == 1 &&
            mem_read_out == 1 &&
            mem_write_out == 0 &&
            wb_sel_out == 2'b01
        ) else $fatal(1, "Control capture failed");

        // Test 3: Capture store instruction controls
        @(negedge clk);

        alu_result_in = 32'h00002000;
        store_data_in = 32'hAABBCCDD;
        pc_plus4_in = 32'h00002004;
        rd_addr_in = 5'd0;

        reg_write_in = 0;
        mem_read_in = 0;
        mem_write_in = 1;
        wb_sel_in = 2'b00;

        @(posedge clk);
        #1;

        assert (
            alu_result_out == 32'h00002000 &&
            store_data_out == 32'hAABBCCDD &&
            pc_plus4_out == 32'h00002004
        ) else $fatal(1, "Store data capture failed");

        assert (
            reg_write_out == 0 &&
            mem_read_out == 0 &&
            mem_write_out == 1
        ) else $fatal(1, "Store control capture failed");

        // Test 4: Capture ALU result writeback controls
        @(negedge clk);

        alu_result_in = 32'h0000000F;
        store_data_in = 32'b0;
        pc_plus4_in = 32'h00003004;
        rd_addr_in = 5'd15;

        reg_write_in = 1;
        mem_read_in = 0;
        mem_write_in = 0;
        wb_sel_in = 2'b00;

        @(posedge clk);
        #1;

        assert (
            alu_result_out == 32'h0000000F &&
            rd_addr_out == 5'd15 &&
            reg_write_out == 1 &&
            wb_sel_out == 2'b00
        ) else $fatal(1, "ALU writeback control test failed");

        // Test 5: Reset during operation
        @(negedge clk);

        rst_n = 0;

        @(posedge clk);
        #1;

        assert (
            alu_result_out == 0 &&
            store_data_out == 0 &&
            pc_plus4_out == 0 &&
            rd_addr_out == 0 &&
            reg_write_out == 0 &&
            mem_read_out == 0 &&
            mem_write_out == 0 &&
            wb_sel_out == 0
        ) else $fatal(1, "Reset during operation failed");

        $display("EX/MEM PIPELINE REGISTER TEST PASSED");
        $finish;

    end

endmodule
