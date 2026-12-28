module mem_wb_reg (
    input  logic        clk,
    input  logic        rst_n,

    // Data inputs from MEM stage
    input  logic [31:0] alu_result_in,
    input  logic [31:0] mem_data_in,
    input  logic [31:0] pc_plus4_in,

    // Destination register
    input  logic [4:0]  rd_addr_in,

    // Control inputs
    input  logic        reg_write_in,
    input  logic [1:0]  wb_sel_in,

    // Data outputs to WB stage
    output logic [31:0] alu_result_out,
    output logic [31:0] mem_data_out,
    output logic [31:0] pc_plus4_out,

    // Destination register
    output logic [4:0]  rd_addr_out,

    // Control outputs
    output logic        reg_write_out,
    output logic [1:0]  wb_sel_out
);

    always_ff @(posedge clk) begin

        // Synchronous active-low reset
        if (!rst_n) begin

            alu_result_out <= 32'b0;
            mem_data_out   <= 32'b0;
            pc_plus4_out   <= 32'b0;

            rd_addr_out    <= 5'b0;

            reg_write_out  <= 1'b0;
            wb_sel_out     <= 2'b0;

        end

        else begin

            // Capture data
            alu_result_out <= alu_result_in;
            mem_data_out   <= mem_data_in;
            pc_plus4_out   <= pc_plus4_in;

            // Capture destination register
            rd_addr_out    <= rd_addr_in;

            // Capture control signals
            reg_write_out  <= reg_write_in;
            wb_sel_out     <= wb_sel_in;

        end

    end

endmodule
