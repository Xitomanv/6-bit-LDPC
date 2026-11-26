`timescale 1ns / 1ns

// Behavioral model of inverter for digital simulation
// Matches the interface of the transistor-level inverter

module inverter ( out, GND, VDD, in );

output  out;
inout  GND, VDD;
input  in;

// Behavioral implementation
assign out = ~in;

endmodule
