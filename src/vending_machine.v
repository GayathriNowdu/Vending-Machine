
`timescale 1ns/1ps  // Defines simulation time unit as 1ns and precision as 1ps

module vending_machine (  // Declares the vending_machine module

    input wire clk,       // Clock input to synchronize the FSM
    input wire reset,     // Reset input to bring the FSM to initial state
    input wire coin_5,    // Input signal indicating insertion of Rs.5 coin
    input wire coin_10,   // Input signal indicating insertion of Rs.10 coin

    output reg dispense, // Output signal to dispense the product
    output reg change_5   // Output signal to return Rs.5 change
);

// State encoding
// Each state is represented using 2 bits

localparam S0              = 2'b00; // Initial state: No money inserted
localparam S5              = 2'b01; // Rs.5 inserted
localparam DISPENSE        = 2'b10; // Dispense product
localparam DISPENSE_CHANGE = 2'b11; // Dispense product and return Rs.5 change

reg [1:0] current_state; // Stores the present state of the FSM
reg [1:0] next_state;    // Stores the next state of the FSM

// ------------------------------------------------
// 1. State Register
// ------------------------------------------------

always @(posedge clk) begin  // Executes at every positive edge of clock

    if (reset)               // Checks whether reset is active
        current_state <= S0; // Returns FSM to initial state

    else
        current_state <= next_state; // Updates present state with next state

end

// ------------------------------------------------
// 2. Next-State Logic
// ------------------------------------------------

always @(*) begin  // Combinational block: executes whenever an input changes

    // Default: remain in current state
    next_state = current_state; // Keeps the same state if no condition is satisfied

    case (current_state) // Checks the current FSM state

        S0: begin // State S0: No money inserted

            if (coin_5 && !coin_10) // Checks if only Rs.5 coin is inserted
                next_state = S5;   // Moves to S5 state

            else if (coin_10 && !coin_5) // Checks if only Rs.10 coin is inserted
                next_state = DISPENSE;   // Moves to product dispensing state

            else
                next_state = S0; // Remains in initial state

        end

        S5: begin // State S5: Rs.5 already inserted

            if (coin_5 && !coin_10) // Checks if another Rs.5 coin is inserted
                next_state = DISPENSE; // Total amount becomes Rs.10

            else if (coin_10 && !coin_5) // Checks if Rs.10 coin is inserted
                next_state = DISPENSE_CHANGE; // Total becomes Rs.15, return Rs.5 change

            else
                next_state = S5; // Remains in S5 if no valid coin is inserted

        end

        DISPENSE: begin // Product dispensing state

            next_state = S0; // Returns to initial state after dispensing

        end

        DISPENSE_CHANGE: begin // Product dispensing with change state

            next_state = S0; // Returns to initial state after dispensing and change

        end

        default: begin // Handles any undefined or invalid state

            next_state = S0; // Returns to initial state for safety

        end

    endcase // Ends the case statement

end // Ends next-state logic

// ------------------------------------------------
// 3. Output Logic (Moore FSM)
// ------------------------------------------------

always @(*) begin // Combinational block for generating outputs

    // Default outputs
    dispense = 1'b0; // Initially, product is not dispensed
    change_5 = 1'b0; // Initially, no change is returned

    case (current_state) // Checks the current state to generate outputs

        S0: begin // Initial state

            dispense = 1'b0; // Product is not dispensed
            change_5 = 1'b0; // No change is returned

        end

        S5: begin // Rs.5 inserted state

            dispense = 1'b0; // Product is not dispensed yet
            change_5 = 1'b0; // No change is returned

        end

        DISPENSE: begin // Product dispensing state

            dispense = 1'b1; // Activates product dispensing
            change_5 = 1'b0; // No change is returned

        end

        DISPENSE_CHANGE: begin // Product dispensing with change state

            dispense = 1'b1; // Activates product dispensing
            change_5 = 1'b1; // Activates Rs.5 change return

        end

        default: begin // Handles undefined states

            dispense = 1'b0; // Keeps product dispensing OFF
            change_5 = 1'b0; // Keeps change return OFF

        end

    endcase // Ends output case statement

end // Ends output logic

endmodule // Ends the vending_machine module
 
