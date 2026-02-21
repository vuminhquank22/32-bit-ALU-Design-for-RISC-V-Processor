`timescale 1ns / 1ps

module alu_mux_tb;

    // Inputs
    reg  [31:0] reg_data_2;
    reg  [31:0] imm_data;
    reg         alu_src;

    // Output
    wire [31:0] operand_b;

    // Instantiate the Unit Under Test (UUT)
    alu_mux uut (
        .reg_data_2(reg_data_2),
        .imm_data(imm_data),
        .alu_src(alu_src),
        .operand_b(operand_b)
    );

    initial begin
        // Test case 1
        alu_src     = 0;
        reg_data_2  = 32'hAABBCCDD;
        imm_data    = 32'h11223344;
        #10;

        // Test case 2
        alu_src     = 1;
        #10;

        // Test case 3
        reg_data_2  = 32'hDEADBEEF;
        imm_data    = 32'hCAFEBABE;
        alu_src     = 0;
        #10;

        // Test case 4
        alu_src     = 1;
        #10;

        $finish;
    end

endmodule
