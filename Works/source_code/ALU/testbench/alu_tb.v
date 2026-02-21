`timescale 1ns / 1ps

module alu_tb;

    // Inputs
    reg [31:0] rs1;
    reg [31:0] rs2;
    reg [3:0]  alu_control;

    // Outputs
    wire [31:0] rd;
    wire        zero;

    // Instantiate the ALU
    alu uut (
        .rs1(rs1),
        .rs2(rs2),
        .alu_control(alu_control),
        .rd(rd),
        .zero(zero)
    );

    initial begin
        // ======== ADD ========
        rs1 = 32'd10; rs2 = 32'd20; alu_control = 4'b0010; #10;

        // ======== SUB ========
        rs1 = 32'd50; rs2 = 32'd20; alu_control = 4'b0110; #10;

        // ======== AND ========
        rs1 = 32'b11001100; rs2 = 32'b10101010; alu_control = 4'b0000; #10;

        // ======== OR ========
        rs1 = 32'b00001111; rs2 = 32'b11110000; alu_control = 4'b0001; #10;

        // ======== XOR ========
        rs1 = 32'b10101010; rs2 = 32'b01010101; alu_control = 4'b0011; #10;

        // ======== SLL ========
        rs1 = 32'h00000001; rs2 = 32'd4; alu_control = 4'b1000; #10;

        // ======== SRL ========
        rs1 = 32'hF0000000; rs2 = 32'd4; alu_control = 4'b1001; #10;

        // ======== MUL ========
        rs1 = 32'd7; rs2 = 32'd5; alu_control = 4'b1011; #10;

        // ======== MULHU ========
        rs1 = 32'h12345678; rs2 = 32'h00001000; alu_control = 4'b1100; #10;

        // ======== DIVU / REMU Interleaved ========
        rs1 = 32'd100; rs2 = 32'd7; alu_control = 4'b1110; #10; // DIVU
        rs1 = 32'd100; rs2 = 32'd7; alu_control = 4'b1111; #10; // REMU
        rs1 = 32'hFFFFFFFF; rs2 = 32'd3; alu_control = 4'b1110; #10; // DIVU
        rs1 = 32'hFFFFFFFF; rs2 = 32'd3; alu_control = 4'b1111; #10; // REMU


        $finish;
    end

endmodule