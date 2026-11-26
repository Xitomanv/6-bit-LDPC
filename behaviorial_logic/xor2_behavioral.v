`timescale 1ns / 1ns

// Behavioral model of xor2 for digital simulation
// Matches the interface of the transistor-level xor2

module xor2 ( Out, GND, VDD, A, B );

output  Out;
inout  GND, VDD;
input  A, B;

// Behavioral XOR implementation
assign Out = A ^ B;

endmodule
