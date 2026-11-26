`timescale 1ns / 1ps

// 6-bit Full Adder - Ripple Carry Implementation
// Uses 6 instances of 1-bit full adder

module full_adder_6bit(
    input [5:0] A,
    input [5:0] B,
    input C_in,
    output [5:0] Sum,
    output C_out
);

    // Internal carry signals
    wire carry0, carry1, carry2, carry3, carry4;

    // Instantiate 6 1-bit full adders
    // Note: Replace 'full_adder_1bit' with your actual 1-bit adder module name

    full_adder_1bit FA0 (
        .A(A[0]),
        .B(B[0]),
        .C_in(C_in),
        .Sum(Sum[0]),
        .Carry(carry0)
    );

    full_adder_1bit FA1 (
        .A(A[1]),
        .B(B[1]),
        .C_in(carry0),
        .Sum(Sum[1]),
        .Carry(carry1)
    );

    full_adder_1bit FA2 (
        .A(A[2]),
        .B(B[2]),
        .C_in(carry1),
        .Sum(Sum[2]),
        .Carry(carry2)
    );

    full_adder_1bit FA3 (
        .A(A[3]),
        .B(B[3]),
        .C_in(carry2),
        .Sum(Sum[3]),
        .Carry(carry3)
    );

    full_adder_1bit FA4 (
        .A(A[4]),
        .B(B[4]),
        .C_in(carry3),
        .Sum(Sum[4]),
        .Carry(carry4)
    );

    full_adder_1bit FA5 (
        .A(A[5]),
        .B(B[5]),
        .C_in(carry4),
        .Sum(Sum[5]),
        .Carry(C_out)
    );

endmodule
