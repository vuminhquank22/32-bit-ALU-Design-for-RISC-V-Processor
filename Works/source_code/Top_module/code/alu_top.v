module alu_top (
    input  [31:0] rs1,
    input  [31:0] reg_data_2,
    input  [31:0] imm_data,
    input         alu_src,
    input  [6:0]  opcode,
    input  [2:0]  funct3,
    input  [6:0]  funct7,
    output [31:0] rd,
    output        zero
);
    wire [3:0] alu_ctrl;
    wire [31:0] operand_b;

    alu_mux u_mux (
        .reg_data_2(reg_data_2),
        .imm_data(imm_data),
        .alu_src(alu_src),
        .operand_b(operand_b)
    );

    alu_control u_ctrl (
        .opcode(opcode),
        .funct3(funct3),
        .funct7(funct7),
        .alu_control(alu_ctrl)
    );

    alu u_alu (
        .rs1(rs1),
        .rs2(operand_b),
        .alu_control(alu_ctrl),
        .rd(rd),
        .zero(zero)
    );
endmodule