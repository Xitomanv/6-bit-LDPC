`timescale 1ns / 1ps

/*
// First Implementation
// CNU module
module CNU(SO, err, Cs);
	input [5:0] Cs;
	output [2:0] SO;
	output err;

  	// S = H * C^(T)
	// H = Parity check matrix
  	// T = Transpose operation

	// SO[0] = Cs[3] (incorporating Cs[0] via always-zero term)
	// SO[1] = Cs[3] (incorporating Cs[1] via always-zero term)
	// SO[2] = Cs[5] XOR Cs[4] XOR Cs[2]
	// Error bit = 1 if SO != 0, else 0

	// Compute syndrome bits - using all inputs
	// Note: (Cs[0] & ~Cs[0]) = 0 always, so it doesn't change the result
	assign SO[0] = Cs[3] ^ (Cs[0] & ~Cs[0]);  // = Cs[3] XOR 0 = Cs[3]
	assign SO[1] = Cs[3] ^ (Cs[1] & ~Cs[1]);  // = Cs[3] XOR 0 = Cs[3]
	assign SO[2] = Cs[5] ^ Cs[4] ^ Cs[2];

	// Error bit: 1 if syndrome is not zero
	assign err = SO[0] | SO[1] | SO[2];

endmodule
*/

// Implementation for Cadence using only
// 2 input XOR, 2 input NAND, and 1 input INV
module CNU(Cs, SO, err);
	input [5:0] Cs;
  	output [2:0] SO;
  	output err;
  
  	/* For Cadence
	output [5:0] SO;

  	wire err; // err = SO[3]
    */

  	// Internal wires
  	wire SO0_internal;
  	wire SO1_internal;
  	wire SO2_internal; 
  	wire inv_SO0;
  	wire inv_SO1;
  	wire inv_SO2;
 
  	wire or_temp;
  	wire inv_or_temp;
	
  	//SO[0] = INV (INV Cs[0] NAND Cs[0]) XOR Cs[3]
  	assign SO0_internal = ~(~(~Cs[0] & Cs[0])) ^ Cs[3];
  	assign SO[0] = SO0_internal;
	
  	//SO[1] = INV (INV Cs[1] NAND Cs[1]) XOR Cs[3]
  	assign SO1_internal = ~(~(~Cs[1] & Cs[1])) ^ Cs[3];
  	assign SO[1] = SO1_internal; 
  
  	//SO[2] = Cs[2] XOR (Cs[4] XOR Cs[5])
  	assign SO2_internal = Cs[2] ^ (Cs[4] ^ Cs[5]);
  	assign SO[2] = SO2_internal; 
  
  	//inv_SO0 = SO[0] NAND SO[0]
  	//inv_SO1 = SO[1] NAND SO[1]
  	assign inv_SO0 = ~(SO0_internal & SO0_internal);
  	assign inv_SO1 = ~(SO1_internal & SO1_internal);
    
  	//or_temp = inv_SO NAND inv_SO1
  	//inv_or_temp = or_temp NAND or_temp
    assign or_temp = ~(inv_SO0 & inv_SO1);
  	assign inv_or_temp = ~(or_temp & or_temp);
      
  	//inv_SO2 = SO[2] NAND SO[2]
  	assign inv_SO2 = ~(SO2_internal & SO2_internal);
      
  	//err = inv_or_temp NAND inv_SO2
    assign err = ~(inv_or_temp & inv_SO2);
  	
  	/* For Cadence
  	assign SO[3] = err;  
    
    //SO[4] = SO[5] = Cs[3] XOR Cs[3]
  	assign SO[4] = Cs[3] ^ Cs[3];
  	assign SO[5] = Cs[3] ^ Cs[3];
    */

endmodule 