`timescale 1ns / 1ps

module alu_control_tb;

    // Inputs
    reg [6:0] opcode;
    reg [2:0] funct3;
    reg [6:0] funct7;

    // Output
    wire [3:0] alu_control;

    // Instantiate the Unit Under Test (UUT)
    alu_control uut (
        .opcode(opcode),
        .funct3(funct3),
        .funct7(funct7),
        .alu_control(alu_control)
    );

    initial begin
        // ----- R-TYPE -----
        opcode = 7'b0110011;

        // ADD
        funct3 = 3'b000; funct7 = 7'b0000000; #10;
        // SUB
        funct3 = 3'b000; funct7 = 7'b0100000; #10;
        // SLL
        funct3 = 3'b001; funct7 = 7'b0000000; #10;
        // XOR
        funct3 = 3'b100; funct7 = 7'b0000000; #10;
        // SRL
        funct3 = 3'b101; funct7 = 7'b0000000; #10;
        // OR
        funct3 = 3'b110; funct7 = 7'b0000000; #10;
        // AND
        funct3 = 3'b111; funct7 = 7'b0000000; #10;

        // RV32M
        // MUL
        funct3 = 3'b000; funct7 = 7'b0000001; #10;
        // MULHU
        funct3 = 3'b011; funct7 = 7'b0000001; #10;
        // DIVU
        funct3 = 3'b101; funct7 = 7'b0000001; #10;
        // REMU
        funct3 = 3'b111; funct7 = 7'b0000001; #10;

        // ----- I-TYPE -----
        opcode = 7'b0010011;

        // ADDI
        funct3 = 3'b000; funct7 = 7'b0000000; #10;
        // SLLI
        funct3 = 3'b001; funct7 = 7'b0000000; #10;
        // XORI
        funct3 = 3'b100; funct7 = 7'b0000000; #10;
        // SRLI
        funct3 = 3'b101; funct7 = 7'b0000000; #10;
        // ORI
        funct3 = 3'b110; funct7 = 7'b0000000; #10;
        // ANDI
        funct3 = 3'b111; funct7 = 7'b0000000; #10;


        $finish;
    end

endmodule
