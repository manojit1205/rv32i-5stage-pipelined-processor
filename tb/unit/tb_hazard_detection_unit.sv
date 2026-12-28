module tb_hazard_detection_unit;

    logic       id_ex_mem_read;
    logic [4:0] id_ex_rd;

    logic [4:0] if_id_rs1;
    logic [4:0] if_id_rs2;

    logic       if_id_uses_rs1;
    logic       if_id_uses_rs2;

    logic       pc_write;
    logic       if_id_write;
    logic       id_ex_flush;

    hazard_detection_unit dut (
        .id_ex_mem_read(id_ex_mem_read),
        .id_ex_rd(id_ex_rd),
        .if_id_rs1(if_id_rs1),
        .if_id_rs2(if_id_rs2),
        .if_id_uses_rs1(if_id_uses_rs1),
        .if_id_uses_rs2(if_id_uses_rs2),
        .pc_write(pc_write),
        .if_id_write(if_id_write),
        .id_ex_flush(id_ex_flush)
    );

    initial begin

        // Initialize inputs
        id_ex_mem_read = 0;
        id_ex_rd = 0;
        if_id_rs1 = 0;
        if_id_rs2 = 0;
        if_id_uses_rs1 = 0;
        if_id_uses_rs2 = 0;

        #1;

        // Test 1: Normal operation
        assert (pc_write == 1 &&
                if_id_write == 1 &&
                id_ex_flush == 0)
            else $fatal(1, "Normal operation failed");

        // Test 2: Hazard through RS1
        id_ex_mem_read = 1;
        id_ex_rd = 5'd5;
        if_id_rs1 = 5'd5;
        if_id_uses_rs1 = 1;
        #1;

        assert (pc_write == 0 &&
                if_id_write == 0 &&
                id_ex_flush == 1)
            else $fatal(1, "RS1 hazard detection failed");

        // Test 3: Hazard through RS2
        if_id_rs1 = 5'd3;
        if_id_rs2 = 5'd5;
        if_id_uses_rs2 = 1;
        #1;

        assert (pc_write == 0 &&
                if_id_write == 0 &&
                id_ex_flush == 1)
            else $fatal(1, "RS2 hazard detection failed");

        // Test 4: Both source registers have a dependency
        if_id_rs1 = 5'd5;
        if_id_rs2 = 5'd5;
        if_id_uses_rs1 = 1;
        if_id_uses_rs2 = 1;
        #1;

        assert (id_ex_flush == 1)
            else $fatal(1, "Dual source hazard failed");

        // Test 5: No dependency
        if_id_rs1 = 5'd2;
        if_id_rs2 = 5'd3;
        #1;

        assert (pc_write == 1 &&
                if_id_write == 1 &&
                id_ex_flush == 0)
            else $fatal(1, "No dependency test failed");

        // Test 6: Load destination is x0
        id_ex_rd = 5'd0;
        if_id_rs1 = 5'd0;
        if_id_rs2 = 5'd0;
        #1;

        assert (pc_write == 1 &&
                if_id_write == 1 &&
                id_ex_flush == 0)
            else $fatal(1, "x0 hazard protection failed");

        // Test 7: RS1 is not used
        id_ex_rd = 5'd5;
        if_id_rs1 = 5'd5;
        if_id_rs2 = 5'd2;
        if_id_uses_rs1 = 0;
        if_id_uses_rs2 = 0;
        #1;

        assert (id_ex_flush == 0)
            else $fatal(1, "Unused RS1 false hazard failed");

        // Test 8: RS2 is not used
        if_id_uses_rs1 = 1;
        if_id_rs1 = 5'd2;
        if_id_rs2 = 5'd5;
        if_id_uses_rs2 = 0;
        #1;

        assert (id_ex_flush == 0)
            else $fatal(1, "Unused RS2 false hazard failed");

        // Test 9: Load instruction is not present
        id_ex_mem_read = 0;
        if_id_rs1 = 5'd5;
        if_id_uses_rs1 = 1;
        #1;

        assert (pc_write == 1 &&
                if_id_write == 1 &&
                id_ex_flush == 0)
            else $fatal(1, "Non-load instruction test failed");

        $display("HAZARD DETECTION UNIT TEST PASSED");
        $finish;

    end

endmodule
