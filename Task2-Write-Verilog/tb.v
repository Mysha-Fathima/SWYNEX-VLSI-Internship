module tb;
    reg clk = 0, reset, enable, input_a, input_b;
    wire y;
    integer i, errors = 0;

    controller dut (.clk(clk), .reset(reset), .enable(enable),
                    .input_a(input_a), .input_b(input_b), .y(y));

    always #5 clk = ~clk;

    task tick; begin @(posedge clk); #1; end endtask

    initial begin
        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = i;
            tick;
            if (y !== (i == 7)) errors = errors + 1;
        end
        $display("All 16 practice cases: %0d errors", errors);

        reset = 0; enable = 1; input_a = 1; input_b = 1; tick;
        $display("T01 normal:  expected=1 observed=%b %s", y, (y === 1'b1) ? "PASS" : "FAIL");

        input_a = 1'bx; tick;
        $display("T02 missing: expected=x observed=%b %s", y, (y === 1'bx) ? "PASS" : "FAIL");

        input_a = 1; input_b = 2; tick;
        $display("T03 value 2: expected=0 observed=%b %s", y, (y === 1'b0) ? "PASS" : "FAIL");
        $finish;
    end
endmodule
