# SWYNEX Task 02 — Digital Controller (Simulated)

## Objective
Implement a small synthesizable Verilog logic module using the supplied synthetic practice data. The output is high only when reset is inactive, enable is high, and both data inputs are high.

## Logic
`output_signal = (~reset) & enable & input_a & input_b`

Reset is active-high and forces output low. The design is combinational because the supplied task data has no clock field or sequential timing requirement.

## Files
- `src/digital_controller.v` — synthesizable design.
- `testbench/digital_controller_tb.v` — 18 test scenarios (16 supplied rows plus missing-input and X-value cases).
- `data/practice-data.csv` — supplied synthetic practice records.
- `data/data-dictionary.csv` — field definitions.
- `data/validation-template.csv` — three required scenario checks; HDL-only X test remains pending until simulator execution.
- `data/validation-results.csv` — results for all 16 supplied rows.
- `evidence/reference-check.log` — Python reference-model check, explicitly not a Verilog simulator transcript.
- `REPORT.md` — assumptions, decisions, validation and limitations.

## Run the HDL simulation
Install Icarus Verilog, then run from the repository root:

```sh
iverilog -g2005 -Wall -s digital_controller_tb -o sim.vvp src/digital_controller.v testbench/digital_controller_tb.v
vvp sim.vvp
```

To save the actual simulator transcript after running:

```sh
vvp sim.vvp > evidence/simulation-output.txt
```

A successful run should report 18 cases and zero failures. Icarus Verilog's official guide documents the compile-then-run workflow: https://steveicarus.github.io/iverilog/usage/getting_started.html

## Validation status
All 16 supplied input rows match the Boolean expression in an independent Python reference-model check. The Verilog testbench is included but has not yet been run in this preparation environment because Icarus Verilog was unavailable. Do not claim HDL simulation passed until the commands above have been run and the actual output retained.

## Assumptions and limitations
1. All four logic inputs are one-bit signals.
2. Reset is active-high.
3. A missing input is represented as 0 by the surrounding integration/test layer; a physical design would need an explicit validity/defaulting policy.
4. Non-binary/unknown values are invalid hardware inputs; four-state simulation can propagate X.
5. This is an educational simulation example, not a production controller or FPGA hardware verification.
6. Only supplied synthetic records and clearly labeled synthetic edge cases are used.
