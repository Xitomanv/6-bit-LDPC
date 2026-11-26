`timescale 1ns / 1ps

// 1-bit Full Adder - Behavioral Implementation
// Can be used as a building block for multi-bit adders

module full_adder_1bit(
    input A,
    input B,
    input C_in,
    output Sum,
    output Carry
);

    // Full adder logic
    // Sum = A XOR B XOR C_in
    // Carry = (A AND B) OR (C_in AND (A XOR B))

    assign Sum = A ^ B ^ C_in;
    assign Carry = (A & B) | (C_in & (A ^ B));

endmodule
