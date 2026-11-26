`timescale 1ns / 1ns

// Behavioral model of nand2 for digital simulation
// Matches the interface of the transistor-level nand2

module nand2 ( Y, GND, VDD, A, B );

output  Y;
inout  GND, VDD;
input  A, B;

// Behavioral implementation
assign Y = ~(A & B);

endmodule
