
`timescale 1ns/1ps

module tb_digital_controller;

reg reset;
reg enable;
reg input_a;
reg input_b;

wire y;

reg expected_output;

integer i;
integer errors;

digital_controller DUT (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .y(y)
);

initial begin

    errors = 0;

    $dumpfile("simulation.vcd");
    $dumpvars(0, tb_digital_controller);

    $display("-----------------------------------------");
    $display(" DIGITAL CONTROLLER - TESTBENCH");
    $display("-----------------------------------------");

    $display("CASE R E A B EXPECTED OBSERVED STATUS");

    for (i = 0; i < 16; i = i + 1) begin

        {reset, enable, input_a, input_b} = i;

        expected_output =
            (~reset) & enable & input_a & input_b;

        #10;

        if (y === expected_output) begin
            $display("T%02d   %b %b %b %b    %b       %b     PASS",
                i+1, reset, enable, input_a, input_b,
                expected_output, y);
        end
        else begin
            $display("T%02d   %b %b %b %b    %b       %b     FAIL",
                i+1, reset, enable, input_a, input_b,
                expected_output, y);

            errors = errors + 1;
        end

    end

    $display("-----------------------------------------");
    $display("TOTAL TEST CASES = 16");
    $display("TOTAL ERRORS = %0d", errors);

    if (errors == 0)
        $display("FINAL RESULT: ALL TESTS PASSED");
    else
        $display("FINAL RESULT: TEST FAILED");

    $display("-----------------------------------------");

    $finish;

end

endmodule
