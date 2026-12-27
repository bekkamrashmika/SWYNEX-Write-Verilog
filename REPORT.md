# Task 02 Report — Digital Controller Using Verilog and Xilinx Vivado

## 1. Objective
Implement and behaviorally simulate a small synthesizable digital controller using the supplied fictional practice dataset.

## 2. Input and output
Inputs are `reset`, `enable`, `input_a`, and `input_b` (one bit each). Output is `output_signal` (one bit). `case_id` is a text identifier, not a hardware port. `expected_output` is the reference value in the supplied CSV.

## 3. Design decisions and assumptions
Review of the 16 supplied rows shows only T08 has output 1: reset=0, enable=1, input_a=1, input_b=1. The expression consistent with the supplied truth table is:

`output_signal = (~reset) & enable & input_a & input_b`

The input data has no clock or state field, so a combinational module was chosen. Reset is assumed active-high. These are documented design assumptions, not additional requirements explicitly specified by the brief.

## 4. Vivado behavioral simulation procedure
1. Open Xilinx Vivado and create a new **RTL Project**.
2. Add `src/digital_controller.v` under Design Sources.
3. Add `testbench/digital_controller_tb.v` under Simulation Sources.
4. Set `digital_controller_tb` as the simulation top.
5. Open **Flow Navigator → Simulation → Run Simulation → Run Behavioral Simulation**.
6. Read the Tcl Console output and check for `SUMMARY: PASS (18 cases, 0 failures)`.
7. Capture the simulation transcript and waveform screenshots. Save the waveform from the Wave window if desired.

## 5. Validation status
- A Python reference-model check evaluated all 16 supplied rows against the Boolean expression; 16/16 matched. Its log is `evidence/reference-check.log`.
- The Verilog testbench checks all 16 supplied rows and adds two directed cases: missing input represented by an integration-layer 0 default, and an invalid X input.
- The HDL testbench has not yet been executed in Vivado in this preparation. Therefore XSim observed results remain pending; the Python reference check must not be presented as a Verilog simulation pass.
- Complete `data/validation-template.csv` observed-result fields only after running XSim and recording its output.

## 6. Limitations
This is a small educational combinational example. It has no clock, registers, protocol, timing constraints, or physical I/O specification. The missing-input default is an integration policy rather than intrinsic behavior of this module. X propagation is a four-state simulation diagnostic. No FPGA synthesis, implementation, bitstream generation, or physical hardware validation is claimed.
