// SWYNEX VLSI Design Internship - Task 02
// Combinational digital controller based on supplied synthetic practice data.
module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire output_signal
);
    // Active-high reset forces the output low.
    assign output_signal = (~reset) & enable & input_a & input_b;
endmodule
