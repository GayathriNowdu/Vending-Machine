# Vending Machine Using Verilog HDL

## Project Overview

This project implements a simple **Vending Machine using Verilog HDL** based on a Finite State Machine (FSM).

The vending machine accepts ₹5 and ₹10 coins and dispenses a product when the total amount reaches ₹10.

If the customer inserts ₹15 (₹5 followed by ₹10), the machine dispenses the product and returns ₹5 as change.

The design uses a **Moore Finite State Machine**, where the outputs depend only on the current state.

## Features

- Accepts ₹5 and ₹10 coins.
- Product price is ₹10.
- Supports one coin insertion at a time.
- Dispenses the product when the required amount is reached.
- Returns ₹5 change when ₹15 is inserted.
- Uses a four-state FSM.
- Includes a Verilog testbench for simulation and verification.

## FSM States

The vending machine consists of four states:

| State | Encoding | Description |
|---|---|---|
| S0 | 00 | Initial state (no money inserted) |
| S5 | 01 | ₹5 inserted |
| DISPENSE | 10 | Dispenses the product |
| DISPENSE_CHANGE | 11 | Dispenses product and returns ₹5 change |

## State Transitions

| Current State | Input | Next State |
|---|---|---|
| S0 | No coin | S0 |
| S0 | ₹5 | S5 |
| S0 | ₹10 | DISPENSE |
| S5 | No coin | S5 |
| S5 | ₹5 | DISPENSE |
| S5 | ₹10 | DISPENSE_CHANGE |
| DISPENSE | Any input | S0 |
| DISPENSE_CHANGE | Any input | S0 |

## Input and Output Signals

### Inputs

| Signal | Description |
|---|---|
| clk | Clock signal |
| reset | Resets the FSM to the initial state |
| coin_5 | Indicates insertion of a ₹5 coin |
| coin_10 | Indicates insertion of a ₹10 coin |

### Outputs

| Signal | Description |
|---|---|
| dispense | Activates product dispensing |
| change_5 | Activates ₹5 change return |

## Project Structure

```text
Vending-Machine-Verilog/
│
├── vending_machine.v
├── vending_machine_tb.v
└── README.md
```

## Testbench and Verification

A Verilog testbench is developed to verify the functionality of the vending machine.
