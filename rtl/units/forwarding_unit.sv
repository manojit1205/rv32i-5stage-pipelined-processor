module forwarding_unit (
    // Source registers in the ID/EX pipeline register
    input  logic [4:0] id_ex_rs1,
    input  logic [4:0] id_ex_rs2,

    // Destination register in EX/MEM
    input  logic       ex_mem_reg_write,
    input  logic       ex_mem_mem_read,
    input  logic [4:0] ex_mem_rd,

    // Destination register in MEM/WB
    input  logic       mem_wb_reg_write,
    input  logic [4:0] mem_wb_rd,

    // Forwarding selections
    output logic [1:0] forward_a,
    output logic [1:0] forward_b
);

    // Forwarding selection encoding:
    // 00 = Use register file value
    // 10 = Forward from EX/MEM
    // 01 = Forward from MEM/WB

    always_comb begin

        forward_a = 2'b00;
        forward_b = 2'b00;

        // Forwarding for operand A (RS1)
        if (ex_mem_reg_write &&
            (ex_mem_rd != 5'd0) &&
            (ex_mem_rd == id_ex_rs1) &&
            !ex_mem_mem_read) begin

            forward_a = 2'b10;

        end
        else if (mem_wb_reg_write &&
                 (mem_wb_rd != 5'd0) &&
                 (mem_wb_rd == id_ex_rs1) &&
                 !(ex_mem_reg_write &&
                   (ex_mem_rd != 5'd0) &&
                   (ex_mem_rd == id_ex_rs1))) begin

            forward_a = 2'b01;

        end

        // Forwarding for operand B (RS2)
        if (ex_mem_reg_write &&
            (ex_mem_rd != 5'd0) &&
            (ex_mem_rd == id_ex_rs2) &&
            !ex_mem_mem_read) begin

            forward_b = 2'b10;

        end
        else if (mem_wb_reg_write &&
                 (mem_wb_rd != 5'd0) &&
                 (mem_wb_rd == id_ex_rs2) &&
                 !(ex_mem_reg_write &&
                   (ex_mem_rd != 5'd0) &&
                   (ex_mem_rd == id_ex_rs2))) begin

            forward_b = 2'b01;

        end

    end

endmodule
