`timescale 1ns / 1ps

module alu (
    input  [31:0] rs1,
    input  [31:0] rs2,
    input  [3:0]  alu_control,
    output reg [31:0] rd,
    output        zero
);
    wire [63:0] mul_result = rs1 * rs2; // for MUL and MULHU

    always @(*) begin
        case (alu_control)
            4'b0000: rd = rs1 & rs2;              // AND
            4'b0001: rd = rs1 | rs2;              // OR
            4'b0010: rd = rs1 + rs2;              // ADD
            4'b0011: rd = rs1 ^ rs2;              // XOR
            4'b0110: rd = rs1 - rs2;              // SUB
            4'b1000: rd = rs1 << rs2[4:0];        // SLL
            4'b1001: rd = rs1 >> rs2[4:0];        // SRL
            4'b1011: rd = mul_result[31:0];       // MUL
            4'b1100: rd = mul_result[63:32];      // MULHU
            4'b1110: rd = (rs2 == 0) ? 32'hFFFFFFFF : rs1 / rs2; // DIVU
            4'b1111: rd = (rs2 == 0) ? rs1 : rs1 % rs2;           // REMU
            default: rd = 32'b0;
        endcase
    end

    assign zero = (rd == 0);
endmodule