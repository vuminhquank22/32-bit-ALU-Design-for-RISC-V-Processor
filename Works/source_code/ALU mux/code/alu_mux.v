module alu_mux (
    input  [31:0] reg_data_2,
    input  [31:0] imm_data,
    input         alu_src,
    output [31:0] operand_b
);
    assign operand_b = (alu_src) ? imm_data : reg_data_2;
endmodule