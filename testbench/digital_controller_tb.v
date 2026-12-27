`timescale 1ns/1ps

module digital_controller_tb;
    reg reset, enable, input_a, input_b;
    wire output_signal;
    integer i;
    integer errors;
    reg [15:0] reset_vec, enable_vec, a_vec, b_vec, expected_vec;

    digital_controller dut (
        .reset(reset), .enable(enable), .input_a(input_a),
        .input_b(input_b), .output_signal(output_signal)
    );

    initial begin
        $dumpfile("evidence/digital_controller.vcd");
        $dumpvars(0, digital_controller_tb);
        errors = 0;
        // T01-T16 copied in order from supplied practice-data.csv.
        reset_vec    = 16'b1111111100000000;
        enable_vec   = 16'b1111000011110000;
        a_vec        = 16'b1100110011001100;
        b_vec        = 16'b1010101010101010;
        expected_vec = 16'b0000000010000000;

        $display("case_id,reset,enable,input_a,input_b,expected,observed,status");
        for (i = 0; i < 16; i = i + 1) begin
            reset = reset_vec[i]; enable = enable_vec[i];
            input_a = a_vec[i]; input_b = b_vec[i];
            #1;
            $display("T%02d,%b,%b,%b,%b,%b,%b,%s", i+1, reset, enable,
                     input_a, input_b, expected_vec[i], output_signal,
                     (output_signal === expected_vec[i]) ? "PASS" : "FAIL");
            if (output_signal !== expected_vec[i]) errors = errors + 1;
        end

        // Missing-input policy: integration layer substitutes 0 for absent input_a.
        reset = 0; enable = 1; input_a = 0; input_b = 1;
        #1;
        $display("T17_MISSING,0,1,0,1,0,%b,%s", output_signal,
                 (output_signal === 1'b0) ? "PASS" : "FAIL");
        if (output_signal !== 1'b0) errors = errors + 1;

        // Constraint violation: X is not a legal binary input; show four-state behavior.
        reset = 0; enable = 1; input_a = 1'bx; input_b = 1;
        #1;
        $display("T18_INVALID,0,1,x,1,x,%b,%s", output_signal,
                 (output_signal === 1'bx) ? "PASS" : "FAIL");
        if (output_signal !== 1'bx) errors = errors + 1;

        if (errors == 0) $display("SUMMARY: PASS (18 cases, 0 failures)");
        else $display("SUMMARY: FAIL (%0d failures)", errors);
        $finish;
    end
endmodule
