module SRAM_TB;
	// set up constants for future extensibility as aforementioned
	parameter ADR = 8;
	parameter DEPTH = ADR;
	parameter DAT = 8;

	// set up all input parameters for SRAM module
	reg [ADR-1:0] addr;
	reg [DAT-1:0] dataIn;
	reg CLK, CS, WE, OE;

	// extend/read output of SRAM module with simple wire
	wire [DAT-1:0] dataOut;

	// maintain registers to display whether or not SRAM dataOut matches with
	// what it should be displaying
	reg [DAT-1:0] testData;

	// testData should always match dataOut
	wire MATCH = testData === dataOut;

	reg [DAT-1:0] i; // for loop var
	
	// initialize test unit with all input/output signals
	SRAM test_unit (
					.CLK(CLK),
					.CS(CS),
					.WE(WE),
					.OE(OE),
					.addr(addr),
					.dataIn(dataIn),
					.dataOut(dataOut)
					);
	
	// set CLK to low periodically every 10 time units
	always #10 CLK = ~CLK;

	initial begin
		// initialize all inputs to 0 for idle state
		CLK = 1'b0;
		CS = 1'b0;
		WE = 1'b0;
		OE = 1'b0;
		addr = 1'b0;
		dataIn = 1'b0;

		// hold idle for 100 time units
		#100;
		CS = 1'b1;

		// write enable
		WE = 1'b1;
		// testData should be floating
		testData = 8'bZ;
		// sample writes
		for (i = 0; i < ADR; i = i+1) begin
			// need a delay time between each write to sync with clock
			#20;
			addr = i;
			dataIn = ADR-i;
		end

		// wait 50 time units between read/write transition
		#50;
		// disable write, enable read
		WE = 1'b0;
		OE = 1'b1;

		for (i = 0; i < ADR; i = i+1) begin
			addr = i;
			testData = ADR-i;
			// delay time for clock sync reading
			#20;
		end

		// go back to idle
		OE = 1'b0;
		CS = 1'b0;

		// hold idle for 50 time units
		#50;
	end

endmodule
