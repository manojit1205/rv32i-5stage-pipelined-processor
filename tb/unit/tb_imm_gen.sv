module tb_imm_gen;

    logic [31:0] instruction;
    logic [2:0]  imm_type;
    logic [31:0] immediate;

    imm_gen dut (
        .instruction(instruction),
        .imm_type(imm_type),
        .immediate(immediate)
    );

    initial begin

        instruction = 32'b0;
        imm_type = 3'b000;

        // I-type positive immediate: +1963
        instruction = 32'h7AB00013;
        imm_type = 3'b000;
        #1;
        assert (immediate == 32'h000007AB)
            else $fatal(1, "I-type positive failed");

        // I-type negative immediate
        instruction = 32'h80100013;
        #1;
        assert (immediate == 32'hFFFFF801)
            else $fatal(1, "I-type negative failed");

        // S-type positive immediate: +837
        instruction = 32'b0;
        instruction[31:25] = 7'h1A;
        instruction[11:7] = 5'h05;
        imm_type = 3'b001;
        #1;
        assert (immediate == 32'h00000345)
            else $fatal(1, "S-type positive failed");

        // S-type negative immediate: -11
        instruction[31:25] = 7'h7F;
        instruction[11:7] = 5'h15;
        #1;
        assert (immediate == 32'hFFFFFFF5)
            else $fatal(1, "S-type negative failed");

        // B-type positive branch offset: +22
        instruction = 32'b0;
        instruction[11:8] = 4'hB;
        imm_type = 3'b010;
        #1;
        assert (immediate == 32'h00000016)
            else $fatal(1, "B-type positive failed");

        // B-type negative branch offset: -4
        instruction = 32'b0;
        instruction[31] = 1'b1;
        instruction[7] = 1'b1;
        instruction[30:25] = 6'h3F;
        instruction[11:8] = 4'hE;
        #1;
        assert (immediate == 32'hFFFFFFFC)
            else $fatal(1, "B-type negative failed");

        // U-type immediate
        instruction = 32'hABCDE123;
        imm_type = 3'b011;
        #1;
        assert (immediate == 32'hABCDE000)
            else $fatal(1, "U-type failed");

        // J-type positive jump offset: +682
        instruction = 32'b0;
        instruction[30:21] = 10'h155;
        imm_type = 3'b100;
        #1;
        assert (immediate == 32'h000002AA)
            else $fatal(1, "J-type positive failed");

        // J-type negative jump offset: -4
        instruction = 32'b0;
        instruction[31] = 1'b1;
        instruction[19:12] = 8'hFF;
        instruction[20] = 1'b1;
        instruction[30:21] = 10'h3FE;
        #1;
        assert (immediate == 32'hFFFFFFFC)
            else $fatal(1, "J-type negative failed");

        // Invalid immediate type
        imm_type = 3'b111;
        #1;
        assert (immediate == 32'b0)
            else $fatal(1, "Default case failed");

        $display("IMMEDIATE GENERATOR TEST PASSED");
        $finish;

    end

endmodule
