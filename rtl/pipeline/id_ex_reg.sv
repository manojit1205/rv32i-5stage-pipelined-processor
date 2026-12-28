module id_ex_reg (
    input  logic        clk,
    input  logic        rst_n,
    input  logic        flush,

    // Data inputs
    input  logic [31:0] pc_in,
    input  logic [31:0] rs1_data_in,
    input  logic [31:0] rs2_data_in,
    input  logic [31:0] immediate_in,

    // Register addresses
    input  logic [4:0]  rs1_addr_in,
    input  logic [4:0]  rs2_addr_in,
    input  logic [4:0]  rd_addr_in,

    // Instruction information
    input  logic [2:0]  funct3_in,

    // Control inputs
    input  logic [3:0]  alu_control_in,
    input  logic        alu_src_a_pc_in,
    input  logic        alu_src_b_imm_in,

    input  logic        reg_write_in,
    input  logic        mem_read_in,
    input  logic        mem_write_in,
    input  logic [1:0]  wb_sel_in,

    input  logic        branch_in,
    input  logic        jump_in,
    input  logic        jalr_in,

    // Data outputs
    output logic [31:0] pc_out,
    output logic [31:0] rs1_data_out,
    output logic [31:0] rs2_data_out,
    output logic [31:0] immediate_out,

    // Register addresses
    output logic [4:0]  rs1_addr_out,
    output logic [4:0]  rs2_addr_out,
    output logic [4:0]  rd_addr_out,

    // Instruction information
    output logic [2:0]  funct3_out,

    // Control outputs
    output logic [3:0]  alu_control_out,
    output logic        alu_src_a_pc_out,
    output logic        alu_src_b_imm_out,

    output logic        reg_write_out,
    output logic        mem_read_out,
    output logic        mem_write_out,
    output logic [1:0]  wb_sel_out,

    output logic        branch_out,
    output logic        jump_out,
    output logic        jalr_out
);

    always_ff @(posedge clk) begin

        if (!rst_n || flush) begin

            // Clear data
            pc_out          <= 32'b0;
            rs1_data_out    <= 32'b0;
            rs2_data_out    <= 32'b0;
            immediate_out   <= 32'b0;

            // Clear register addresses
            rs1_addr_out    <= 5'b0;
            rs2_addr_out    <= 5'b0;
            rd_addr_out     <= 5'b0;

            // Clear instruction information
            funct3_out      <= 3'b0;

            // Clear ALU control
            alu_control_out  <= 4'b0;
            alu_src_a_pc_out <= 1'b0;
            alu_src_b_imm_out <= 1'b0;

            // Clear memory and writeback controls
            reg_write_out   <= 1'b0;
            mem_read_out    <= 1'b0;
            mem_write_out   <= 1'b0;
            wb_sel_out      <= 2'b0;

            // Clear branch and jump controls
            branch_out      <= 1'b0;
            jump_out        <= 1'b0;
            jalr_out        <= 1'b0;

        end

        else begin

            // Capture data
            pc_out          <= pc_in;
            rs1_data_out    <= rs1_data_in;
            rs2_data_out    <= rs2_data_in;
            immediate_out   <= immediate_in;

            // Capture register addresses
            rs1_addr_out    <= rs1_addr_in;
            rs2_addr_out    <= rs2_addr_in;
            rd_addr_out     <= rd_addr_in;

            // Capture instruction information
            funct3_out      <= funct3_in;

            // Capture ALU control
            alu_control_out  <= alu_control_in;
            alu_src_a_pc_out <= alu_src_a_pc_in;
            alu_src_b_imm_out <= alu_src_b_imm_in;

            // Capture memory and writeback controls
            reg_write_out   <= reg_write_in;
            mem_read_out    <= mem_read_in;
            mem_write_out   <= mem_write_in;
            wb_sel_out      <= wb_sel_in;

            // Capture branch and jump controls
            branch_out      <= branch_in;
            jump_out        <= jump_in;
            jalr_out        <= jalr_in;

        end

    end

endmodule
