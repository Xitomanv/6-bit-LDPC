`timescale 1ns / 1ps

// 6-bit Full Adder with Carry - Behavioral Implementation
// Includes carry-in and carry-out for completeness

module adder_6bit_with_carry(
    input [5:0] A,
    input [5:0] B,
    input C_in,
    output [5:0] Sum,
    output C_out
);

    // 7-bit addition to capture carry
    wire [6:0] result;

    assign result = A + B + C_in;
    assign Sum = result[5:0];      // Lower 6 bits
    assign C_out = result[6];      // Carry out bit

endmodule
