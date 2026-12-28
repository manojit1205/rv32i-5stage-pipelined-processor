module pc (
    input  logic        clk,
    input  logic        rst_n,
    input  logic        pc_en,
    input  logic [31:0] pc_next,
    output logic [31:0] pc_current
);

    always_ff @(posedge clk) begin
        if (!rst_n)
            pc_current <= 32'h00000000;
        else if (pc_en)
            pc_current <= pc_next;
    end

endmodule
