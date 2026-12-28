module hazard_detection_unit (

    // Load instruction in ID/EX stage
    input  logic       id_ex_mem_read,
    input  logic [4:0] id_ex_rd,

    // Instruction in IF/ID stage
    input  logic [4:0] if_id_rs1,
    input  logic [4:0] if_id_rs2,

    // Indicates which source registers the instruction uses
    input  logic       if_id_uses_rs1,
    input  logic       if_id_uses_rs2,

    // Pipeline control outputs
    output logic       pc_write,
    output logic       if_id_write,
    output logic       id_ex_flush
);

    logic load_use_hazard;

    always_comb begin

        // Detect a load-use dependency
        load_use_hazard =
            id_ex_mem_read &&
            (id_ex_rd != 5'd0) &&
            (
                (if_id_uses_rs1 && (id_ex_rd == if_id_rs1)) ||
                (if_id_uses_rs2 && (id_ex_rd == if_id_rs2))
            );

        // Normal operation
        pc_write   = 1'b1;
        if_id_write = 1'b1;
        id_ex_flush = 1'b0;

        // Insert one-cycle stall when a hazard is detected
        if (load_use_hazard) begin
            pc_write   = 1'b0;
            if_id_write = 1'b0;
            id_ex_flush = 1'b1;
        end

    end

endmodule
