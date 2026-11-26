`timescale 1ns / 1ps

// 6-bit 4-to-1 Multiplexer
// Uses 6 instances of 1-bit 4-to-1 mux
// Each bit position has its own mux with shared control signals

module mux_6bit_4to1(
    input [5:0] X0,     // Input 0 (6-bit)
    input [5:0] X1,     // Input 1 (6-bit)
    input [5:0] X2,     // Input 2 (6-bit)
    input [5:0] X3,     // Input 3 (6-bit)
    input [1:0] Ctrl,   // Control signals [C1, C0]
    output [5:0] M      // Output (6-bit)
);

    // Instantiate 6 1-bit 4-to-1 muxes
    // Note: Replace 'mux4to1' with your actual 1-bit mux module name

    mux4to1 MUX0 (
        .X0(X0[0]), .X1(X1[0]), .X2(X2[0]), .X3(X3[0]),
        .C0(Ctrl[0]), .C1(Ctrl[1]),
        .M(M[0])
    );

    mux4to1 MUX1 (
        .X0(X0[1]), .X1(X1[1]), .X2(X2[1]), .X3(X3[1]),
        .C0(Ctrl[0]), .C1(Ctrl[1]),
        .M(M[1])
    );

    mux4to1 MUX2 (
        .X0(X0[2]), .X1(X1[2]), .X2(X2[2]), .X3(X3[2]),
        .C0(Ctrl[0]), .C1(Ctrl[1]),
        .M(M[2])
    );

    mux4to1 MUX3 (
        .X0(X0[3]), .X1(X1[3]), .X2(X2[3]), .X3(X3[3]),
        .C0(Ctrl[0]), .C1(Ctrl[1]),
        .M(M[3])
    );

    mux4to1 MUX4 (
        .X0(X0[4]), .X1(X1[4]), .X2(X2[4]), .X3(X3[4]),
        .C0(Ctrl[0]), .C1(Ctrl[1]),
        .M(M[4])
    );

    mux4to1 MUX5 (
        .X0(X0[5]), .X1(X1[5]), .X2(X2[5]), .X3(X3[5]),
        .C0(Ctrl[0]), .C1(Ctrl[1]),
        .M(M[5])
    );

endmodule
