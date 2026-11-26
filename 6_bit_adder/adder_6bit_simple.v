`timescale 1ns / 1ps

// Simple 6-bit Full Adder - Behavioral Implementation
// For LDPC Controller

module adder_6bit_simple(
    input [5:0] A,
    input [5:0] B,
    output [5:0] Sum
);

    // Simple behavioral addition
    // The lab says to ignore the carry-out, so we only keep the lower 6 bits
    assign Sum = A + B;

endmodule
