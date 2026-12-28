module tb_id_ex_reg;

    logic clk;
    logic rst_n;
    logic flush;

    // Data inputs
    logic [31:0] pc_in;
    logic [31:0] rs1_data_in;
    logic [31:0] rs2_data_in;
    logic [31:0] immediate_in;

    // Register addresses
    logic [4:0] rs1_addr_in;
    logic [4:0] rs2_addr_in;
    logic [4:0] rd_addr_in;

    // Instruction information
    logic [2:0] funct3_in;

    // Control inputs
    logic [3:0] alu_control_in;
    logic alu_src_a_pc_in;
    logic alu_src_b_imm_in;

    logic reg_write_in;
    logic mem_read_in;
    logic mem_write_in;
    logic [1:0] wb_sel_in;

    logic branch_in;
    logic jump_in;
    logic jalr_in;

    // Data outputs
    logic [31:0] pc_out;
    logic [31:0] rs1_data_out;
    logic [31:0] rs2_data_out;
    logic [31:0] immediate_out;

    // Register address outputs
    logic [4:0] rs1_addr_out;
    logic [4:0] rs2_addr_out;
    logic [4:0] rd_addr_out;

    // Instruction information
    logic [2:0] funct3_out;

    // Control outputs
    logic [3:0] alu_control_out;
    logic alu_src_a_pc_out;
    logic alu_src_b_imm_out;

    logic reg_write_out;
    logic mem_read_out;
    logic mem_write_out;
    logic [1:0] wb_sel_out;

    logic branch_out;
    logic jump_out;
    logic jalr_out;

    id_ex_reg dut (
        .clk(clk),
        .rst_n(rst_n),
        .flush(flush),

        .pc_in(pc_in),
        .rs1_data_in(rs1_data_in),
        .rs2_data_in(rs2_data_in),
        .immediate_in(immediate_in),

        .rs1_addr_in(rs1_addr_in),
        .rs2_addr_in(rs2_addr_in),
        .rd_addr_in(rd_addr_in),

        .funct3_in(funct3_in),

        .alu_control_in(alu_control_in),
        .alu_src_a_pc_in(alu_src_a_pc_in),
        .alu_src_b_imm_in(alu_src_b_imm_in),

        .reg_write_in(reg_write_in),
        .mem_read_in(mem_read_in),
        .mem_write_in(mem_write_in),
        .wb_sel_in(wb_sel_in),

        .branch_in(branch_in),
        .jump_in(jump_in),
        .jalr_in(jalr_in),

        .pc_out(pc_out),
        .rs1_data_out(rs1_data_out),
        .rs2_data_out(rs2_data_out),
        .immediate_out(immediate_out),

        .rs1_addr_out(rs1_addr_out),
        .rs2_addr_out(rs2_addr_out),
        .rd_addr_out(rd_addr_out),

        .funct3_out(funct3_out),

        .alu_control_out(alu_control_out),
        .alu_src_a_pc_out(alu_src_a_pc_out),
        .alu_src_b_imm_out(alu_src_b_imm_out),

        .reg_write_out(reg_write_out),
        .mem_read_out(mem_read_out),
        .mem_write_out(mem_write_out),
        .wb_sel_out(wb_sel_out),

        .branch_out(branch_out),
        .jump_out(jump_out),
        .jalr_out(jalr_out)
    );

    always #5 clk = ~clk;

    initial begin

        // Initialize inputs
        clk = 0;
        rst_n = 0;
        flush = 0;

        pc_in = 0;
        rs1_data_in = 0;
        rs2_data_in = 0;
        immediate_in = 0;

        rs1_addr_in = 0;
        rs2_addr_in = 0;
        rd_addr_in = 0;

        funct3_in = 0;

        alu_control_in = 0;
        alu_src_a_pc_in = 0;
        alu_src_b_imm_in = 0;

        reg_write_in = 0;
        mem_read_in = 0;
        mem_write_in = 0;
        wb_sel_in = 0;

        branch_in = 0;
        jump_in = 0;
        jalr_in = 0;

        // Test 1: Reset
        @(posedge clk);
        #1;

        assert (
            pc_out == 0 &&
            rs1_data_out == 0 &&
            rs2_data_out == 0 &&
            immediate_out == 0 &&
            rs1_addr_out == 0 &&
            rs2_addr_out == 0 &&
            rd_addr_out == 0 &&
            funct3_out == 0 &&
            alu_control_out == 0 &&
            alu_src_a_pc_out == 0 &&
            alu_src_b_imm_out == 0 &&
            reg_write_out == 0 &&
            mem_read_out == 0 &&
            mem_write_out == 0 &&
            wb_sel_out == 0 &&
            branch_out == 0 &&
            jump_out == 0 &&
            jalr_out == 0
        ) else $fatal(1, "Reset test failed");

        // Test 2: Capture data and control signals
        @(negedge clk);

        rst_n = 1;

        pc_in = 32'h00001000;
        rs1_data_in = 32'h11111111;
        rs2_data_in = 32'h22222222;
        immediate_in = 32'hFFFFF00C;

        rs1_addr_in = 5'd3;
        rs2_addr_in = 5'd7;
        rd_addr_in = 5'd11;

        funct3_in = 3'b100;

        alu_control_in = 4'b0101;
        alu_src_a_pc_in = 1;
        alu_src_b_imm_in = 1;

        reg_write_in = 1;
        mem_read_in = 1;
        mem_write_in = 0;
        wb_sel_in = 2'b01;

        branch_in = 1;
        jump_in = 0;
        jalr_in = 1;

        @(posedge clk);
        #1;

        assert (
            pc_out == 32'h00001000 &&
            rs1_data_out == 32'h11111111 &&
            rs2_data_out == 32'h22222222 &&
            immediate_out == 32'hFFFFF00C
        ) else $fatal(1, "Data capture failed");

        assert (
            rs1_addr_out == 5'd3 &&
            rs2_addr_out == 5'd7 &&
            rd_addr_out == 5'd11 &&
            funct3_out == 3'b100
        ) else $fatal(1, "Register address capture failed");

        assert (
            alu_control_out == 4'b0101 &&
            alu_src_a_pc_out == 1 &&
            alu_src_b_imm_out == 1
        ) else $fatal(1, "ALU control capture failed");

        assert (
            reg_write_out == 1 &&
            mem_read_out == 1 &&
            mem_write_out == 0 &&
            wb_sel_out == 2'b01
        ) else $fatal(1, "Memory control capture failed");

        assert (
            branch_out == 1 &&
            jump_out == 0 &&
            jalr_out == 1
        ) else $fatal(1, "Branch/jump control capture failed");

        // Test 3: Flush pipeline register
        @(negedge clk);

        flush = 1;

        @(posedge clk);
        #1;

        assert (
            pc_out == 0 &&
            rs1_data_out == 0 &&
            rs2_data_out == 0 &&
            immediate_out == 0 &&
            rs1_addr_out == 0 &&
            rs2_addr_out == 0 &&
            rd_addr_out == 0 &&
            funct3_out == 0 &&
            alu_control_out == 0 &&
            alu_src_a_pc_out == 0 &&
            alu_src_b_imm_out == 0 &&
            reg_write_out == 0 &&
            mem_read_out == 0 &&
            mem_write_out == 0 &&
            wb_sel_out == 0 &&
            branch_out == 0 &&
            jump_out == 0 &&
            jalr_out == 0
        ) else $fatal(1, "Flush test failed");

        // Test 4: Capture new values after flush
        @(negedge clk);

        flush = 0;
        pc_in = 32'h00002000;
        rs1_data_in = 32'hAAAAAAAA;
        rs2_data_in = 32'h55555555;
        immediate_in = 32'h00000100;

        @(posedge clk);
        #1;

        assert (
            pc_out == 32'h00002000 &&
            rs1_data_out == 32'hAAAAAAAA &&
            rs2_data_out == 32'h55555555 &&
            immediate_out == 32'h00000100
        ) else $fatal(1, "Capture after flush failed");

        // Test 5: Reset during operation
        @(negedge clk);

        rst_n = 0;

        @(posedge clk);
        #1;

        assert (
            pc_out == 0 &&
            rs1_data_out == 0 &&
            rs2_data_out == 0 &&
            immediate_out == 0 &&
            reg_write_out == 0 &&
            mem_read_out == 0 &&
            mem_write_out == 0 &&
            branch_out == 0 &&
            jump_out == 0 &&
            jalr_out == 0
        ) else $fatal(1, "Reset during operation failed");

        $display("ID/EX PIPELINE REGISTER TEST PASSED");
        $finish;

    end

endmodule
