`timescale 1ns / 1ps

module tb_alu_control;

  reg [6:0] funct7;
  reg [2:0] funct3;
  reg [6:0] opcode;
  reg alu_src;
  reg [31:0] rs1, rs2, imm;
  wire [31:0] rd;
  wire zero;

  reg [18:0] instruction_array [0:16];
  integer i;

  // Function to print 32-bit binary
  function [255:0] to_bin;
    input [31:0] value;
    integer k;
    begin
      to_bin = "";
      for (k = 31; k >= 0; k = k - 1)
        to_bin = {to_bin, (value[k] ? "1" : "0")};
    end
  endfunction

  // Instantiate the module under test
  alu_top dut (
    .funct7(funct7),
    .funct3(funct3),
    .opcode(opcode),
    .alu_src(alu_src),
    .rs1(rs1),
    .reg_data_2(rs2),
    .imm_data(imm),
    .rd(rd),
    .zero(zero)
  );

  initial begin
    $display("== ALU Control Test ==");
    $readmemb("instructions.mem", instruction_array);

    // Initialize operand values
    rs1 = 32'hFFFFFFFF; // 4,294,967,295
    rs2 = 32'h00000002; // 2
    imm = 32'h00000003; // 3

    for (i = 0; i < 17; i = i + 1) begin
      {funct7, funct3, opcode} = instruction_array[i];
      alu_src = (opcode == 7'b0010011) ? 1 : 0;

      #20;

      $write("Instr %0d | opcode=%b funct3=%3b funct7=%7b | ", 
             i, opcode, funct3, funct7);

      // Display rd in decimal for arithmetic operations, binary for logic/shift operations
      if ((opcode == 7'b0110011 && funct3 == 3'b000 && funct7 == 7'b0000000) || // ADD
          (opcode == 7'b0110011 && funct3 == 3'b000 && funct7 == 7'b0100000) || // SUB
          (opcode == 7'b0110011 && funct3 == 3'b000 && funct7 == 7'b0000001) || // MUL
          (opcode == 7'b0110011 && funct3 == 3'b011 && funct7 == 7'b0000001) || // MULHU
          (opcode == 7'b0110011 && funct3 == 3'b101 && funct7 == 7'b0000001) || // DIVU
          (opcode == 7'b0110011 && funct3 == 3'b111 && funct7 == 7'b0000001) || // REMU
          (opcode == 7'b0010011 && funct3 == 3'b000 && funct7 == 7'b0000000))   // ADDI
        $display("rd=%0h, zero=%0d", rd, zero); // Use %0d for decimal output if needed
      else
        $display("rd=%s, zero=%0d", to_bin(rd), zero); 
    end

    $finish;
  end

endmodule
