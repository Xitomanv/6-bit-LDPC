`timescale 1ns / 1ps

// 6-bit XOR Gate - Structural Implementation
// For LDPC Controller
// Performs bitwise XOR operation on two 6-bit inputs using explicit XOR gates

module xor_6bit(
    input [5:0] A,
    input [5:0] B,
    output [5:0] Out
);

    // Instantiate 6 XOR gates (using Verilog primitives)
    xor XOR0 (Out[0], A[0], B[0]);
    xor XOR1 (Out[1], A[1], B[1]);
    xor XOR2 (Out[2], A[2], B[2]);
    xor XOR3 (Out[3], A[3], B[3]);
    xor XOR4 (Out[4], A[4], B[4]);
    xor XOR5 (Out[5], A[5], B[5]);

endmodule
