module instruction_decoder (
    input  logic [31:0] instruction,

    // Instruction fields
    output logic [6:0] opcode,
    output logic [4:0] rd,
    output logic [4:0] rs1,
    output logic [4:0] rs2,
    output logic [2:0] funct3,
    output logic [6:0] funct7,

    // Source register usage
    output logic uses_rs1,
    output logic uses_rs2
);

    // Extract instruction fields
    assign opcode = instruction[6:0];
    assign rd     = instruction[11:7];
    assign funct3 = instruction[14:12];
    assign rs1    = instruction[19:15];
    assign rs2    = instruction[24:20];
    assign funct7 = instruction[31:25];

    // Identify source registers used by each instruction
    always_comb begin

        uses_rs1 = 1'b0;
        uses_rs2 = 1'b0;

        case (opcode)

            // R-type arithmetic and logical instructions
            7'b0110011: begin
                uses_rs1 = 1'b1;
                uses_rs2 = 1'b1;
            end

            // I-type arithmetic and logical instructions
            7'b0010011: begin
                uses_rs1 = 1'b1;
                uses_rs2 = 1'b0;
            end

            // Load instructions
            7'b0000011: begin
                uses_rs1 = 1'b1;
                uses_rs2 = 1'b0;
            end

            // Store instructions
            7'b0100011: begin
                uses_rs1 = 1'b1;
                uses_rs2 = 1'b1;
            end

            // Conditional branch instructions
            7'b1100011: begin
                uses_rs1 = 1'b1;
                uses_rs2 = 1'b1;
            end

            // JALR instruction
            7'b1100111: begin
                uses_rs1 = 1'b1;
                uses_rs2 = 1'b0;
            end

            // LUI, AUIPC and JAL
            7'b0110111,
            7'b0010111,
            7'b1101111: begin
                uses_rs1 = 1'b0;
                uses_rs2 = 1'b0;
            end

            // Unsupported instruction
            default: begin
                uses_rs1 = 1'b0;
                uses_rs2 = 1'b0;
            end

        endcase

    end

endmodule
