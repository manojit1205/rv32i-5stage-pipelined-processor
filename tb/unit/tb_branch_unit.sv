module tb_branch_unit;

    logic [31:0] operand_a;
    logic [31:0] operand_b;
    logic [2:0]  funct3;
    logic        branch_taken;

    branch_unit dut (
        .operand_a(operand_a),
        .operand_b(operand_b),
        .funct3(funct3),
        .branch_taken(branch_taken)
    );

    initial begin

        // BEQ: Equal
        operand_a = 32'd10;
        operand_b = 32'd10;
        funct3 = 3'b000;
        #1;
        assert (branch_taken == 1'b1)
            else $fatal(1, "BEQ equal failed");

        // BEQ: Not equal
        operand_b = 32'd20;
        #1;
        assert (branch_taken == 1'b0)
            else $fatal(1, "BEQ not equal failed");

        // BNE: Not equal
        funct3 = 3'b001;
        #1;
        assert (branch_taken == 1'b1)
            else $fatal(1, "BNE not equal failed");

        // BNE: Equal
        operand_b = 32'd10;
        #1;
        assert (branch_taken == 1'b0)
            else $fatal(1, "BNE equal failed");

        // BLT: Signed -1 < 1
        operand_a = 32'hFFFFFFFF;
        operand_b = 32'd1;
        funct3 = 3'b100;
        #1;
        assert (branch_taken == 1'b1)
            else $fatal(1, "BLT signed failed");

        // BGE: Signed -1 >= 1
        funct3 = 3'b101;
        #1;
        assert (branch_taken == 1'b0)
            else $fatal(1, "BGE signed failed");

        // BGE: Signed 1 >= -1
        operand_a = 32'd1;
        operand_b = 32'hFFFFFFFF;
        #1;
        assert (branch_taken == 1'b1)
            else $fatal(1, "BGE reverse signed failed");

        // BLT: Signed 1 < -1
        funct3 = 3'b100;
        #1;
        assert (branch_taken == 1'b0)
            else $fatal(1, "BLT reverse signed failed");

        // BLTU: Unsigned FFFFFFFF < 1
        operand_a = 32'hFFFFFFFF;
        operand_b = 32'd1;
        funct3 = 3'b110;
        #1;
        assert (branch_taken == 1'b0)
            else $fatal(1, "BLTU unsigned failed");

        // BLTU: Unsigned 1 < FFFFFFFF
        operand_a = 32'd1;
        operand_b = 32'hFFFFFFFF;
        #1;
        assert (branch_taken == 1'b1)
            else $fatal(1, "BLTU reverse unsigned failed");

        // BGEU: Unsigned FFFFFFFF >= 1
        operand_a = 32'hFFFFFFFF;
        operand_b = 32'd1;
        funct3 = 3'b111;
        #1;
        assert (branch_taken == 1'b1)
            else $fatal(1, "BGEU unsigned failed");

        // BGEU: Unsigned 1 >= FFFFFFFF
        operand_a = 32'd1;
        operand_b = 32'hFFFFFFFF;
        #1;
        assert (branch_taken == 1'b0)
            else $fatal(1, "BGEU reverse unsigned failed");

        // Unsupported funct3
        funct3 = 3'b010;
        #1;
        assert (branch_taken == 1'b0)
            else $fatal(1, "Unsupported funct3 failed");

        $display("BRANCH UNIT TEST PASSED");
        $finish;

    end

endmodule
