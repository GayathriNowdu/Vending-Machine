
`timescale 1ns/1ps

module vending_machine_tb;

    // Declare input signals as reg
    reg clk;
    reg reset;
    reg coin_5;
    reg coin_10;

    // Declare output signals as wire
    wire dispense;
    wire change_5;

    // -----------------------------------------
    // Instantiate the vending machine
    // -----------------------------------------
    // DUT means Device Under Test
    // Connecting testbench signals to design signals

    vending_machine dut (
        .clk(clk),
        .reset(reset),
        .coin_5(coin_5),
        .coin_10(coin_10),
        .dispense(dispense),
        .change_5(change_5)
    );

    // -----------------------------------------
    // Clock Generation
    // -----------------------------------------
    // Clock period = 10ns
    // Clock toggles every 5ns

    always #5 clk = ~clk;

    // -----------------------------------------
    // Waveform Generation
    // -----------------------------------------

    initial begin
        $dumpfile("dump.vcd");          // Create waveform file
        $dumpvars(0, vending_machine_tb); // Record all signals
    end

    // -----------------------------------------
    // Test Input Generation
    // -----------------------------------------

    initial begin

        // -----------------------------------------
        // Initial conditions
        // -----------------------------------------

        clk     = 1'b0; // Initialize clock to LOW
        reset   = 1'b1; // Activate reset
        coin_5  = 1'b0; // No Rs.5 coin
        coin_10 = 1'b0; // No Rs.10 coin

        // -----------------------------------------
        // Reset
        // -----------------------------------------

        #10;
        reset = 1'b0; // Deactivate reset

        // -----------------------------------------
        // TEST 1
        // No coin
        // S0 -> S0
        // -----------------------------------------

        #10; // Wait without inserting a coin

        // -----------------------------------------
        // TEST 2
        // Insert Rs.5
        // S0 -> S5
        // -----------------------------------------

        #2;
        coin_5 = 1'b1; // Insert Rs.5 coin

        #8;
        coin_5 = 1'b0; // Remove coin input

        // -----------------------------------------
        // TEST 3
        // No coin
        // S5 -> S5
        // -----------------------------------------

        #10; // Remain in S5 state

        // -----------------------------------------
        // TEST 4
        // Insert another Rs.5
        // S5 -> DISPENSE
        // dispense = 1
        // change_5 = 0
        // -----------------------------------------

        #2;
        coin_5 = 1'b1; // Insert another Rs.5 coin

        #8;
        coin_5 = 1'b0; // Remove coin input

        // Wait for DISPENSE -> S0
        #10;

        // -----------------------------------------
        // TEST 5
        // Insert Rs.10 directly
        // S0 -> DISPENSE
        // dispense = 1
        // change_5 = 0
        // -----------------------------------------

        #2;
        coin_10 = 1'b1; // Insert Rs.10 coin

        #8;
        coin_10 = 1'b0; // Remove coin input

        // Wait for DISPENSE -> S0
        #10;

        // -----------------------------------------
        // TEST 6
        // Insert Rs.5
        // S0 -> S5
        // -----------------------------------------

        #2;
        coin_5 = 1'b1; // Insert Rs.5 coin

        #8;
        coin_5 = 1'b0; // Remove coin input

        // -----------------------------------------
        // TEST 7
        // Insert Rs.10 after Rs.5
        // S5 -> DISPENSE_CHANGE
        // dispense = 1
        // change_5 = 1
        // -----------------------------------------

        #2;
        coin_10 = 1'b1; // Insert Rs.10 coin

        #8;
        coin_10 = 1'b0; // Remove coin input

        // Wait for DISPENSE_CHANGE -> S0
        #10;

        // -----------------------------------------
        // TEST 8
        // Invalid input
        // Both coins inserted simultaneously
        // S0 -> S0
        // -----------------------------------------

        #2;
        coin_5  = 1'b1; // Insert Rs.5 coin
        coin_10 = 1'b1; // Insert Rs.10 coin simultaneously

        #8;
        coin_5  = 1'b0; // Remove Rs.5 coin
        coin_10 = 1'b0; // Remove Rs.10 coin

        // -----------------------------------------
        // TEST 9
        // Move to S5 again
        // S0 -> S5
        // -----------------------------------------

        #2;
        coin_5 = 1'b1; // Insert Rs.5 coin

        #8;
        coin_5 = 1'b0; // Remove coin input

        // -----------------------------------------
        // TEST 10
        // Invalid input while in S5
        // Both coins inserted simultaneously
        // S5 -> S5
        // -----------------------------------------

        #2;
        coin_5  = 1'b1; // Insert Rs.5 coin
        coin_10 = 1'b1; // Insert Rs.10 coin simultaneously

        #8;
        coin_5  = 1'b0; // Remove Rs.5 coin
        coin_10 = 1'b0; // Remove Rs.10 coin

        // -----------------------------------------
        // Finish simulation
        // -----------------------------------------

        #10; // Wait for 10ns

        $finish; // Stop simulation

    end

endmodule
