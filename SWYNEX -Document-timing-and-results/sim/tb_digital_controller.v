`timescale 1ns/1ps

module tb_digital_controller;

reg reset;
reg enable;
reg input_a;
reg input_b;

wire output_y;

digital_controller dut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

reg [3:0] vectors [0:15];
reg expected [0:15];

integer i;
integer passed;
integer failed;

task check_test;
    input [3:0] inputs;
    input expected_value;
    input integer test_number;

    begin
        {reset, enable, input_a, input_b} = inputs;
        #10;

        if (output_y === expected_value) begin
            $display("T%02d PASS | Expected=%b Observed=%b",
                test_number, expected_value, output_y);
            passed = passed + 1;
        end
        else begin
            $display("T%02d FAIL | Expected=%b Observed=%b",
                test_number, expected_value, output_y);
            failed = failed + 1;
        end
    end
endtask

initial begin
$dumpfile("results/waveform.vcd");
$dumpvars(0, tb_digital_controller);

    passed = 0;
    failed = 0;

    vectors[0]  = 4'b0000;
    vectors[1]  = 4'b0001;
    vectors[2]  = 4'b0010;
    vectors[3]  = 4'b0011;
    vectors[4]  = 4'b0100;
    vectors[5]  = 4'b0101;
    vectors[6]  = 4'b0110;
    vectors[7]  = 4'b0111;
    vectors[8]  = 4'b1000;
    vectors[9]  = 4'b1001;
    vectors[10] = 4'b1010;
    vectors[11] = 4'b1011;
    vectors[12] = 4'b1100;
    vectors[13] = 4'b1101;
    vectors[14] = 4'b1110;
    vectors[15] = 4'b1111;

    for (i = 0; i < 16; i = i + 1)
        expected[i] = (i == 7);

    $display("DIGITAL CONTROLLER TESTBENCH");
    $display("----------------------------");

    for (i = 0; i < 16; i = i + 1)
        check_test(vectors[i], expected[i], i + 1);

    // Missing input test
    reset = 0;
    enable = 1;
    input_a = 1;
    input_b = 1'bx;
    #10;

    if (output_y === 1'bx) begin
        $display("MISSING_INPUT PASS");
        passed = passed + 1;
    end
    else begin
        $display("MISSING_INPUT FAIL");
        failed = failed + 1;
    end

    // Constraint violation test
    reset = 0;
    enable = 1;
    input_a = 1'bz;
    input_b = 1;
    #10;

    if (output_y === 1'bx) begin
        $display("CONSTRAINT_VIOLATION PASS");
        passed = passed + 1;
    end
    else begin
        $display("CONSTRAINT_VIOLATION FAIL");
        failed = failed + 1;
    end

    $display("----------------------------");
    $display("TOTAL PASSED = %0d", passed);
    $display("TOTAL FAILED = %0d", failed);

    $finish;

end

endmodule