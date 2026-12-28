module tb_forwarding_unit;

    logic [4:0] id_ex_rs1;
    logic [4:0] id_ex_rs2;

    logic ex_mem_reg_write;
    logic ex_mem_mem_read;
    logic [4:0] ex_mem_rd;

    logic mem_wb_reg_write;
    logic [4:0] mem_wb_rd;

    logic [1:0] forward_a;
    logic [1:0] forward_b;

    forwarding_unit dut (
        .id_ex_rs1(id_ex_rs1),
        .id_ex_rs2(id_ex_rs2),
        .ex_mem_reg_write(ex_mem_reg_write),
        .ex_mem_mem_read(ex_mem_mem_read),
        .ex_mem_rd(ex_mem_rd),
        .mem_wb_reg_write(mem_wb_reg_write),
        .mem_wb_rd(mem_wb_rd),
        .forward_a(forward_a),
        .forward_b(forward_b)
    );

    initial begin

        // Initial values
        id_ex_rs1 = 0;
        id_ex_rs2 = 0;
        ex_mem_reg_write = 0;
        ex_mem_mem_read = 0;
        ex_mem_rd = 0;
        mem_wb_reg_write = 0;
        mem_wb_rd = 0;

        #1;

        // Test 1: No forwarding
        assert (forward_a == 2'b00 && forward_b == 2'b00)
            else $fatal(1, "No forwarding test failed");

        // Test 2: EX/MEM forwarding to operand A
        id_ex_rs1 = 5'd5;
        ex_mem_reg_write = 1;
        ex_mem_rd = 5'd5;
        #1;

        assert (forward_a == 2'b10)
            else $fatal(1, "EX/MEM forward A failed");

        // Test 3: EX/MEM forwarding to operand B
        id_ex_rs1 = 0;
        id_ex_rs2 = 5'd6;
        ex_mem_rd = 5'd6;
        #1;

        assert (forward_b == 2'b10)
            else $fatal(1, "EX/MEM forward B failed");

        // Test 4: MEM/WB forwarding to operand A
        ex_mem_reg_write = 0;
        mem_wb_reg_write = 1;
        mem_wb_rd = 5'd7;
        id_ex_rs1 = 5'd7;
        #1;

        assert (forward_a == 2'b01)
            else $fatal(1, "MEM/WB forward A failed");

        // Test 5: MEM/WB forwarding to operand B
        id_ex_rs2 = 5'd8;
        mem_wb_rd = 5'd8;
        #1;

        assert (forward_b == 2'b01)
            else $fatal(1, "MEM/WB forward B failed");

        // Test 6: EX/MEM has priority over MEM/WB
        id_ex_rs1 = 5'd9;
        id_ex_rs2 = 5'd9;
        ex_mem_reg_write = 1;
        ex_mem_rd = 5'd9;
        mem_wb_reg_write = 1;
        mem_wb_rd = 5'd9;
        #1;

        assert (forward_a == 2'b10 && forward_b == 2'b10)
            else $fatal(1, "Forwarding priority failed");

        // Test 7: Do not forward to x0
        id_ex_rs1 = 5'd0;
        id_ex_rs2 = 5'd0;
        ex_mem_rd = 5'd0;
        mem_wb_rd = 5'd0;
        #1;

        assert (forward_a == 2'b00 && forward_b == 2'b00)
            else $fatal(1, "x0 forwarding protection failed");

        // Test 8: EX/MEM register write disabled
        id_ex_rs1 = 5'd10;
        id_ex_rs2 = 5'd10;
        ex_mem_rd = 5'd10;
        ex_mem_reg_write = 0;
        mem_wb_reg_write = 0;
        #1;

        assert (forward_a == 2'b00 && forward_b == 2'b00)
            else $fatal(1, "Disabled forwarding test failed");

        // Test 9: EX/MEM load must not forward directly
        id_ex_rs1 = 5'd11;
        ex_mem_rd = 5'd11;
        ex_mem_reg_write = 1;
        ex_mem_mem_read = 1;
        #1;

        assert (forward_a == 2'b00)
            else $fatal(1, "Load forwarding protection failed");

        // Test 10: Older MEM/WB value must not override
        // a newer EX/MEM load to the same destination
        mem_wb_reg_write = 1;
        mem_wb_rd = 5'd11;
        #1;

        assert (forward_a == 2'b00)
            else $fatal(1, "Load priority protection failed");

        // Test 11: Different forwarding paths simultaneously
        ex_mem_mem_read = 0;
        ex_mem_rd = 5'd12;
        id_ex_rs1 = 5'd12;
        mem_wb_rd = 5'd13;
        id_ex_rs2 = 5'd13;
        #1;

        assert (forward_a == 2'b10 && forward_b == 2'b01)
            else $fatal(1, "Independent forwarding paths failed");

        $display("FORWARDING UNIT TEST PASSED");
        $finish;

    end

endmodule
