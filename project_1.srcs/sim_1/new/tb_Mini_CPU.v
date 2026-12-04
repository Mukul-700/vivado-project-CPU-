`timescale 1ns / 1ps

module tb_Mini_CPU;

reg CLK;
reg RESET;
wire [7:0] RESULT;

integer errors;

// Instantiate CPU
Mini_CPU uut (
    .CLK(CLK),
    .RESET(RESET),
    .RESULT(RESULT)
);

// Generate clock
initial begin
    CLK = 0;
    forever #5 CLK = ~CLK;
end

// Task to verify output
task check_result;
    input [7:0] expected;
    input [31:0] test_no;

    begin
        if (RESULT !== expected) begin
            $display("TEST %0d FAILED: Expected %d, Got %d",
                     test_no, expected, RESULT);
            errors = errors + 1;
        end
        else begin
            $display("TEST %0d PASSED: Result = %d",
                     test_no, RESULT);
        end
    end
endtask

// Main test sequence
initial begin

    errors = 0;

    $display("================================");
    $display("          MINI CPU TEST");
    $display("================================");

    // TEST 1: RESET
    RESET = 1;
    #12;

    check_result(8'd0, 1);

    RESET = 0;

    // TEST 2: LOAD 5
    @(posedge CLK);
    #1;
    check_result(8'd5, 2);

    // TEST 3: ADD 3
    @(posedge CLK);
    #1;
    check_result(8'd8, 3);

    // TEST 4: SUB 4
    @(posedge CLK);
    #1;
    check_result(8'd4, 4);

    // TEST 5: XOR 6
    @(posedge CLK);
    #1;
    check_result(8'd2, 5);

    // TEST 6: AND 3
    @(posedge CLK);
    #1;
    check_result(8'd2, 6);

    // TEST 7: OR 1
    @(posedge CLK);
    #1;
    check_result(8'd3, 7);

    // TEST 8: HALT
    @(posedge CLK);
    #1;
    check_result(8'd3, 8);

    if (uut.HALTED !== 1'b1) begin
        $display("HALT CONTROL FAILED");
        errors = errors + 1;
    end
    else begin
        $display("HALT CONTROL PASSED");
    end

    // TEST 9: Verify CPU remains halted
    repeat (3) @(posedge CLK);
    #1;
    check_result(8'd3, 9);

    // FINAL REPORT
    $display("================================");

    if (errors == 0)
        $display("ALL TESTS PASSED!");
    else
        $display("TESTS FAILED: %0d errors", errors);

    $display("================================");

    $finish;

end

endmodule