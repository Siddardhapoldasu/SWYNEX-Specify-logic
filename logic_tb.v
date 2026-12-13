`timescale 1ns/1ps

module logic_tb;

reg reset, enable, input_a, input_b;
wire output_y;

logic_gate uut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

initial begin
    // Test 1
    reset=0; enable=0; input_a=0; input_b=0;
    #10;
    $display("Test 1: Output = %b", output_y);

    // Test 2
    reset=0; enable=0; input_a=0; input_b=1;
    #10;
    $display("Test 2: Output = %b", output_y);

    // Test 3
    reset=0; enable=1; input_a=1; input_b=1;
    #10;
    $display("Test 3: Output = %b", output_y);

    // Test 4
    reset=1; enable=1; input_a=1; input_b=1;
    #10;
    $display("Test 4: Output = %b", output_y);

    $finish;
end

endmodule
