module alu_control (
    input  [6:0] opcode,   // instruction[6:0]
    input  [2:0] funct3,   // instruction[14:12]
    input  [6:0] funct7,   // instruction[31:25]
    output reg [3:0] alu_control
);

    always @(*) begin
        case (opcode)
            7'b0110011: begin // R-type
                case ({funct7, funct3})
                    10'b0000000_000: alu_control = 4'b0010; // ADD
                    10'b0100000_000: alu_control = 4'b0110; // SUB
                    10'b0000000_001: alu_control = 4'b1000; // SLL
                    10'b0000000_100: alu_control = 4'b0011; // XOR
                    10'b0000000_101: alu_control = 4'b1001; // SRL
                    10'b0000000_110: alu_control = 4'b0001; // OR
                    10'b0000000_111: alu_control = 4'b0000; // AND
                    // RV32M
                    10'b0000001_000: alu_control = 4'b1011; // MUL
                    10'b0000001_011: alu_control = 4'b1100; // MULHU
                    10'b0000001_101: alu_control = 4'b1110; // DIVU
                    10'b0000001_111: alu_control = 4'b1111; // REMU
                    default: alu_control = 4'b0000;
                endcase
            end

            7'b0010011: begin // I-type logic/shift
                case ({funct7, funct3})
                    10'b0000000_000: alu_control = 4'b0010; // ADDI
                    10'b0000000_001: alu_control = 4'b1000; // SLLI
                    10'b0000000_100: alu_control = 4'b0011; // XORI
                    10'b0000000_101: alu_control = 4'b1001; // SRLI
                    10'b0000000_110: alu_control = 4'b0001; // ORI
                    10'b0000000_111: alu_control = 4'b0000; // ANDI
                    default: alu_control = 4'b0000;
                endcase
            end

            7'b0000011, // LOAD
            7'b0100011: // STORE
                alu_control = 4'b0010; // ADD for address computation

            7'b1100011: // BRANCH (beq, etc.)
                alu_control = 4'b0110; // SUB for rs1 - rs2

            default: alu_control = 4'b0000;
        endcase
    end

endmodule