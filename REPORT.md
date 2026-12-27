# Task 02 Report — Write Verilog

## Objective
Create a small synthesizable combinational digital controller from the supplied fictional practice dataset.

## Inputs and output
Inputs: reset, enable, input_a, input_b (one bit each). Output: output_signal (one bit). case_id is a text identifier, not a hardware port. expected_output is the supplied reference value.

## Design decision
Only supplied row T08 produces 1: reset=0, enable=1, input_a=1, input_b=1. All other supplied combinations produce 0. The Boolean expression is:

`output_signal = (~reset) & enable & input_a & input_b`

The task data contains no clock or state information, so a combinational module was selected. Reset is active-high.

## Validation
- All 16 supplied rows were checked against the Boolean expression using a Python reference model; all 16 matched.
- Normal case: (reset, enable, A, B)=(0,1,1,1), expected output 1.
- Missing-input case: the integration policy substitutes 0 for missing input_a; expected output 0. A one-bit Verilog port does not itself represent an absent CSV field.
- Constraint-violation case: input_a=X expects output_signal=X in four-state simulation. This is a simulation diagnostic, not a valid physical logic level.
- The HDL testbench includes the 16 source rows plus these two edge cases. It has not yet been executed in Icarus Verilog in the preparation environment.

## Reproducibility
Run from repository root:
```sh
iverilog -g2005 -Wall -s digital_controller_tb -o sim.vvp src/digital_controller.v testbench/digital_controller_tb.v
vvp sim.vvp
```
Save actual simulator evidence only after running:
```sh
vvp sim.vvp > evidence/simulation-output.txt
```

## Limitations
No clock, registers, protocol, timing constraints, or physical I/O definition are supplied. Missing-value defaulting is an integration policy. Unknown-value propagation is a four-state simulation behavior. No FPGA synthesis or hardware test is claimed.
