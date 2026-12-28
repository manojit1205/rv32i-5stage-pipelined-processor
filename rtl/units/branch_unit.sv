module branch_unit (
    input  logic [31:0] operand_a,
    input  logic [31:0] operand_b,
    input  logic [2:0]  funct3,
    output logic        branch_taken
);

    always_comb begin

        branch_taken = 1'b0;

        case (funct3)

            // BEQ: Branch if equal
            3'b000:
                branch_taken = (operand_a == operand_b);

            // BNE: Branch if not equal
            3'b001:
                branch_taken = (operand_a != operand_b);

            // BLT: Branch if less than (signed)
            3'b100:
                branch_taken = ($signed(operand_a) <
                                $signed(operand_b));

            // BGE: Branch if greater than or equal (signed)
            3'b101:
                branch_taken = ($signed(operand_a) >=
                                $signed(operand_b));

            // BLTU: Branch if less than (unsigned)
            3'b110:
                branch_taken = (operand_a < operand_b);

            // BGEU: Branch if greater than or equal (unsigned)
            3'b111:
                branch_taken = (operand_a >= operand_b);

            // Unsupported funct3
            default:
                branch_taken = 1'b0;

        endcase

    end

endmodule
