module tb_instruction_decoder;

    logic [31:0] instruction;

    logic [6:0] opcode;
    logic [4:0] rd;
    logic [4:0] rs1;
    logic [4:0] rs2;
    logic [2:0] funct3;
    logic [6:0] funct7;

    logic uses_rs1;
    logic uses_rs2;

    instruction_decoder dut (
        .instruction(instruction),
        .opcode(opcode),
        .rd(rd),
        .rs1(rs1),
        .rs2(rs2),
        .funct3(funct3),
        .funct7(funct7),
        .uses_rs1(uses_rs1),
        .uses_rs2(uses_rs2)
    );

    initial begin

        // Test 1: R-type instruction (SUB x5, x6, x7)
        instruction = {
            7'b0100000,
            5'd7,
            5'd6,
            3'b000,
            5'd5,
            7'b0110011
        };
        #1;

        assert (
            opcode == 7'b0110011 &&
            rd == 5'd5 &&
            rs1 == 5'd6 &&
            rs2 == 5'd7 &&
            funct3 == 3'b000 &&
            funct7 == 7'b0100000 &&
            uses_rs1 == 1'b1 &&
            uses_rs2 == 1'b1
        ) else $fatal(1, "R-type test failed");

        // Test 2: I-type ALU instruction (ADDI)
        instruction = {
            12'h123,
            5'd3,
            3'b000,
            5'd4,
            7'b0010011
        };
        #1;

        assert (
            opcode == 7'b0010011 &&
            rd == 5'd4 &&
            rs1 == 5'd3 &&
            funct3 == 3'b000 &&
            uses_rs1 == 1'b1 &&
            uses_rs2 == 1'b0
        ) else $fatal(1, "I-type test failed");

        // Test 3: Load instruction (LW)
        instruction = {
            12'h010,
            5'd2,
            3'b010,
            5'd8,
            7'b0000011
        };
        #1;

        assert (
            opcode == 7'b0000011 &&
            rd == 5'd8 &&
            rs1 == 5'd2 &&
            funct3 == 3'b010 &&
            uses_rs1 == 1'b1 &&
            uses_rs2 == 1'b0
        ) else $fatal(1, "Load test failed");

        // Test 4: Store instruction (SW)
        instruction = {
            7'h00,
            5'd9,
            5'd3,
            3'b010,
            5'd4,
            7'b0100011
        };
        #1;

        assert (
            opcode == 7'b0100011 &&
            rs1 == 5'd3 &&
            rs2 == 5'd9 &&
            funct3 == 3'b010 &&
            uses_rs1 == 1'b1 &&
            uses_rs2 == 1'b1
        ) else $fatal(1, "Store test failed");

        // Test 5: Conditional branch (BEQ)
        instruction = {
            7'b0000000,
            5'd12,
            5'd11,
            3'b000,
            5'd10,
            7'b1100011
        };
        #1;

        assert (
            opcode == 7'b1100011 &&
            rs1 == 5'd11 &&
            rs2 == 5'd12 &&
            funct3 == 3'b000 &&
            uses_rs1 == 1'b1 &&
            uses_rs2 == 1'b1
        ) else $fatal(1, "Branch test failed");

        // Test 6: JALR instruction
        instruction = {
            12'h020,
            5'd6,
            3'b000,
            5'd1,
            7'b1100111
        };
        #1;

        assert (
            opcode == 7'b1100111 &&
            rd == 5'd1 &&
            rs1 == 5'd6 &&
            funct3 == 3'b000 &&
            uses_rs1 == 1'b1 &&
            uses_rs2 == 1'b0
        ) else $fatal(1, "JALR test failed");

        // Test 7: LUI instruction
        instruction = 32'h123450B7;
        #1;

        assert (
            opcode == 7'b0110111 &&
            rd == 5'd1 &&
            uses_rs1 == 1'b0 &&
            uses_rs2 == 1'b0
        ) else $fatal(1, "LUI test failed");

        // Test 8: AUIPC instruction
        instruction = 32'h12345097;
        #1;

        assert (
            opcode == 7'b0010111 &&
            rd == 5'd1 &&
            uses_rs1 == 1'b0 &&
            uses_rs2 == 1'b0
        ) else $fatal(1, "AUIPC test failed");

        // Test 9: JAL instruction
        instruction = 32'h008000EF;
        #1;

        assert (
            opcode == 7'b1101111 &&
            rd == 5'd1 &&
            uses_rs1 == 1'b0 &&
            uses_rs2 == 1'b0
        ) else $fatal(1, "JAL test failed");

        // Test 10: Unsupported opcode
        instruction = 32'h0000000F;
        #1;

        assert (
            opcode == 7'b0001111 &&
            uses_rs1 == 1'b0 &&
            uses_rs2 == 1'b0
        ) else $fatal(1, "Unsupported opcode test failed");

        $display("-----------------------------------");
        $display("ALL 10 DECODER TESTS PASSED");
        $display("INSTRUCTION DECODER TEST PASSED");
        $display("-----------------------------------");

        $finish;

    end

endmodule
