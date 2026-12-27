# SWYNEX Task 02 — Digital Controller (Xilinx Vivado)

## Objective
Implement and simulate a small synthesizable Verilog logic module using the supplied fictional practice dataset.

## Design
The controller asserts `output_signal` only when reset is inactive, enable is high, and both data inputs are high:

```verilog
assign output_signal = (~reset) & enable & input_a & input_b;
```

Reset is treated as active-high. The design is combinational because the task inputs contain no clock field or sequential timing requirement.

## Repository contents
- `src/digital_controller.v` — synthesizable Verilog module.
- `testbench/digital_controller_tb.v` — testbench for all 16 supplied rows and two additional edge scenarios.
- `data/practice-data.csv` — supplied synthetic input data.
- `data/data-dictionary.csv` — supplied field dictionary.
- `data/validation-template.csv` — three required validation scenarios; fill observed values after running XSim.
- `data/validation-results.csv` — Boolean reference-model comparison for all 16 supplied rows (not a simulator transcript).
- `evidence/reference-check.log` — Python reference-model results, explicitly distinguished from HDL simulation.
- `REPORT.md` — assumptions, decisions, Vivado steps, validation status and limitations.

## Run with Xilinx Vivado (XSim)
1. Open Vivado and select **Create Project**.
2. Choose a project name, for example `SWYNEX_Task2`, and a project location.
3. Select **RTL Project** and optionally tick **Do not specify sources at this time**.
4. Add `src/digital_controller.v` as a Design Source.
5. Add `testbench/digital_controller_tb.v` as a Simulation Source. Set `digital_controller_tb` as the simulation top.
6. If prompted, select any available board/part; this combinational simulation does not depend on a particular FPGA part.
7. In **Flow Navigator → Simulation**, select **Run Simulation → Run Behavioral Simulation**.
8. In the Tcl Console, check the transcript for `SUMMARY: PASS (18 cases, 0 failures)`.
9. Save a screenshot of the waveform and transcript as submission evidence. The testbench also requests a VCD dump at `evidence/digital_controller.vcd`; if XSim cannot create that relative folder, create the folder in the simulation working directory or use Vivado's waveform window to save the waveform.

## Assumptions and limitations
1. `reset`, `enable`, `input_a`, and `input_b` are one-bit inputs.
2. Reset is active-high and directly gates the combinational output.
3. Missing data is represented by a 0 default at the integration/test layer. A plain Verilog input port does not automatically detect an absent CSV field; a real interface should include a validity signal or defined defaulting logic.
4. An X input is an invalid/unknown simulation value, not a valid binary hardware level. The testbench checks its four-state propagation.
5. No clock, state machine, timing constraints, FPGA pin mapping, or physical hardware test is specified.
6. All supplied records are synthetic practice data. No real account or production system is accessed.
