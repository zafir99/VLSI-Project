module SRAM (CLK, CS, WE, OE, addr, dataIn, dataOut);
	// set up constants, allows for future extensibility if needed
	parameter ADR = 8;
	parameter DEPTH = ADR; // 2 << ADR;
	parameter DAT = 8;

	input CLK, CS, WE, OE;	// all 1 bit signals
	input [ADR-1:0] addr;	// 8 bit addressing
	input [DAT-1:0] dataIn;	// 8 bit input
	reg [DAT-1:0] temp;
	wire [DAT-1:0] dataOut;	// 8 bit output

	// internal storage variable
	reg [DAT-1:0] storedData [DEPTH-1:0]; // data stored at given address location

	always @(posedge CLK) begin
		// CS = 0, implicit IDLE STATE
		// CS = 1, analogous to READY STATE
		if (CS == 1'b1) begin	// only process signals if chip is being selected
			// write enabled, output/read disabled
			// WRITE STATE
			if (WE == 1'b1 && OE == 1'b0) begin
				storedData [addr] <= dataIn;
			end
			
			// output/read enabled, write disabled
			// READ STATE
			else if (OE == 1'b1 && WE == 1'b0) begin
				temp <= storedData [addr];
			end
		end
	end
	assign dataOut = CS & OE & !WE ? temp : 8'hz;
	
endmodule
