module tb_alu;

    logic [31:0] operand_a;
    logic [31:0] operand_b;
    logic [3:0]  alu_control;
    logic [31:0] alu_result;
    logic        zero;

    alu dut (
        .operand_a(operand_a),
        .operand_b(operand_b),
        .alu_control(alu_control),
        .alu_result(alu_result),
        .zero(zero)
    );

    initial begin

        // ADD
        operand_a = 32'd10;
        operand_b = 32'd5;
        alu_control = 4'b0000;
        #1;
        assert (alu_result == 32'd15) else $fatal("ADD failed");

        // SUB
        alu_control = 4'b0001;
        #1;
        assert (alu_result == 32'd5) else $fatal("SUB failed");

        // AND
        alu_control = 4'b0010;
        #1;
        assert (alu_result == 32'd0) else $fatal("AND failed");

        // OR
        alu_control = 4'b0011;
        #1;
        assert (alu_result == 32'd15) else $fatal("OR failed");

        // XOR
        alu_control = 4'b0100;
        #1;
        assert (alu_result == 32'd15) else $fatal("XOR failed");

        // Signed comparison
        operand_a = -32'sd8;
        operand_b = 32'd1;
        alu_control = 4'b0101;
        #1;
        assert (alu_result == 32'd1) else $fatal("SLT failed");

        // Unsigned comparison
        alu_control = 4'b0110;
        #1;
        assert (alu_result == 32'd0) else $fatal("SLTU failed");

        // Arithmetic right shift
        alu_control = 4'b1001;
        #1;
        assert (alu_result == 32'hFFFFFFFC) else $fatal("SRA failed");

        $display("ALU TEST PASSED");
        $finish;

    end

endmodule
