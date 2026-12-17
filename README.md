
# DOB Sequence Detector Using FSM

A 9-bit overlapping sequence detector designed using
a Mealy FSM in Verilog HDL.

## Target Sequence

- Month: 10 → 1010
- Date: 23 → 10111
- Sequence: 101010111

## Features

- Mealy FSM with 9 states
- Overlapping sequence detection
- Active-high synchronous reset
- Three-block FSM design

## Files

- `rtl/dob_detector.v` - Design code
- `tb/dob_detector_tb.v` - Testbench

## Tools Used

- Verilog HDL
- Xilinx Vivado

## Simulation

The output becomes high when the target sequence
is detected in the serial input bitstream.


## Simulation Waveform

![Vivado Simulation](simulation_waveform.png)


## RTL Schematic

![RTL Schematic](rtl_schematic.png)


## FSM State Diagram

![FSM State Diagram](fsm_diagram.png)
