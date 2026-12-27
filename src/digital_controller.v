// SWYNEX VLSI Design Internship - Task 02
// Simulated combinational digital controller.
// Active-high reset forces output low.
module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire output_signal
);
    // Output is asserted only when reset is inactive and all enables/data are high.
    assign output_signal = (~reset) & enable & input_a & input_b;
endmodule
