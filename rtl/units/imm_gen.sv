module imm_gen (
    input  logic [31:0] instruction,
    input  logic [2:0]  imm_type,
    output logic [31:0] immediate
);

    // Immediate format encoding
    localparam IMM_I = 3'b000;
    localparam IMM_S = 3'b001;
    localparam IMM_B = 3'b010;
    localparam IMM_U = 3'b011;
    localparam IMM_J = 3'b100;

    always_comb begin

        immediate = 32'b0;

        case (imm_type)

            // I-type: ADDI, ANDI, LW, etc.
            IMM_I:
                immediate = {{20{instruction[31]}},
                             instruction[31:20]};

            // S-type: SW
            IMM_S:
                immediate = {{20{instruction[31]}},
                             instruction[31:25],
                             instruction[11:7]};

            // B-type: BEQ, BNE, BLT, BGE
            IMM_B:
                immediate = {{19{instruction[31]}},
                             instruction[31],
                             instruction[7],
                             instruction[30:25],
                             instruction[11:8],
                             1'b0};

            // U-type: LUI, AUIPC
            IMM_U:
                immediate = {instruction[31:12], 12'b0};

            // J-type: JAL
            IMM_J:
                immediate = {{11{instruction[31]}},
                             instruction[31],
                             instruction[19:12],
                             instruction[20],
                             instruction[30:21],
                             1'b0};

            default:
                immediate = 32'b0;

        endcase

    end

endmodule
