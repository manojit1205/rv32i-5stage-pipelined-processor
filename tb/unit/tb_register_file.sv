module tb_register_file;

    logic clk;
    logic rst_n;
    logic reg_write;

    logic [4:0] read_addr1;
    logic [4:0] read_addr2;
    logic [4:0] write_addr;

    logic [31:0] write_data;
    logic [31:0] read_data1;
    logic [31:0] read_data2;

    register_file dut (
        .clk(clk),
        .rst_n(rst_n),
        .reg_write(reg_write),
        .read_addr1(read_addr1),
        .read_addr2(read_addr2),
        .write_addr(write_addr),
        .write_data(write_data),
        .read_data1(read_data1),
        .read_data2(read_data2)
    );

    always #5 clk = ~clk;

    initial begin

        clk = 0;
        rst_n = 0;
        reg_write = 0;
        read_addr1 = 0;
        read_addr2 = 0;
        write_addr = 0;
        write_data = 0;

        // Reset test
        #12;
        assert (read_data1 == 0)
            else $fatal("Reset failed");

        // Write to x1
        rst_n = 1;
        reg_write = 1;
        write_addr = 5'd1;
        write_data = 32'h12345678;
        #10;

        // Write to x2
        write_addr = 5'd2;
        write_data = 32'hABCDEF12;
        #10;

        // Read x1 and x2 simultaneously
        reg_write = 0;
        read_addr1 = 5'd1;
        read_addr2 = 5'd2;
        #1;

        assert (read_data1 == 32'h12345678)
            else $fatal("Read x1 failed");

        assert (read_data2 == 32'hABCDEF12)
            else $fatal("Read x2 failed");

        // Verify x0 remains zero
        read_addr1 = 5'd0;
        #1;

        assert (read_data1 == 32'b0)
            else $fatal("x0 read failed");

        // Attempt to write to x0
        reg_write = 1;
        write_addr = 5'd0;
        write_data = 32'hFFFFFFFF;
        #10;

        read_addr1 = 5'd0;
        #1;

        assert (read_data1 == 32'b0)
            else $fatal("x0 write protection failed");

        // Verify register reset
        reg_write = 0;
        rst_n = 0;
        #10;

        rst_n = 1;
        read_addr1 = 5'd1;
        #1;

        assert (read_data1 == 32'b0)
            else $fatal("Register reset failed");

        $display("REGISTER FILE TEST PASSED");
        $finish;

    end

endmodule
