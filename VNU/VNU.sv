`timescale 1ns / 1ps

/*
// First Implementation
// VNU module
module VNU(S, Cs);
	input [2:0] S;
	output [5:0] Cs;

  	// C(s) = S * G (mod 2)
  	// G = Generator matrix
  	
  	// Cs[0] = S[2] XOR S[1] XOR S[0]
	// Cs[1] = S[1] XOR S[0]
	// Cs[2] = S[2] XOR S[1]
	// Cs[3] = S[0]
	// Cs[4] = S[1]
	// Cs[5] = S[2]

	assign Cs[0] = S[2] ^ S[1] ^ S[0];
	assign Cs[1] = S[1] ^ S[0];
	assign Cs[2] = S[2] ^ S[1];
	assign Cs[3] = S[0];
	assign Cs[4] = S[1];
	assign Cs[5] = S[2];

endmodule
*/

// Implementation for Cadence using only
// 2 input XOR, and 1 input INV
// Uses XOR primitives to compute parity equations
// Uses 2 inverters in series for direct signal buffering
module VNU(S, Cs);
  	/* For Cadence
    input [5:0] S;
    */
	input [2:0] S;
	output [5:0] Cs;
  	
  	//Cs[0] = (S[0] XOR S[1]) XOR S[2]
  	//Cs[1] = S[1] XOR S[0]
  	//Cs[2] = S[1] XOR S[0]
  	assign Cs[0] = (S[0] ^ S[1]) ^ S[2];
  	assign Cs[1] = (S[1] ^ S[0]);
  	assign Cs[2] = (S[2] ^ S[1]);
  
  	//Cs[3] = INV(INV S[0])
 	//Cs[4] = INV(INV S[1])
 	//Cs[5] = INV(INV S[2])
  	assign Cs[3] = ~(~S[0]);
  	assign Cs[4] = ~(~S[1]);
  	assign Cs[5] = ~(~S[2]);
  	

endmodule
