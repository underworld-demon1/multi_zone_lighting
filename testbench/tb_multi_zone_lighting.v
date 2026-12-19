`timescale 1ns/1ps

// Exhaustive self-checking testbench for zone_logic (all 16 combinations).
module tb_multi_zone_lighting;
    reg btn1, btn2, btn3, btn4;
    wire led1, led2, led3, led4;

    // Output order: {Z4,Z3,Z2,Z1}; index order: {B4,B3,B2,B1}.
    reg [3:0] expected [0:15];
    reg [3:0] actual;
    integer i, errors;

    zone_logic dut (
        .btn1(btn1), .btn2(btn2), .btn3(btn3), .btn4(btn4),
        .led1(led1), .led2(led2), .led3(led3), .led4(led4)
    );

    initial begin
        expected[0]  = 4'b0000;
        expected[1]  = 4'b0001;
        expected[2]  = 4'b0010;
        expected[3]  = 4'b0011;
        expected[4]  = 4'b0100;
        expected[5]  = 4'b0101;
        expected[6]  = 4'b0110;
        expected[7]  = 4'b0111;
        expected[8]  = 4'b1111;
        expected[9]  = 4'b1111;
        expected[10] = 4'b1111;
        expected[11] = 4'b1111;
        expected[12] = 4'b1111;
        expected[13] = 4'b1111;
        expected[14] = 4'b1111;
        expected[15] = 4'b1111;

        $dumpfile("lighting.vcd");
        $dumpvars(0, tb_multi_zone_lighting);

        errors = 0;
        $display("B4 B3 B2 B1 | Z4 Z3 Z2 Z1 | Result");

        for (i = 0; i < 16; i = i + 1) begin
            {btn4, btn3, btn2, btn1} = i[3:0];
            #10;
            actual = {led4, led3, led2, led1};

            if (actual === expected[i]) begin
                $display(" %b  %b  %b  %b  |  %b  %b  %b  %b  | PASS",
                         btn4, btn3, btn2, btn1,
                         led4, led3, led2, led1);
            end else begin
                $display(" %b  %b  %b  %b  |  %b  %b  %b  %b  | FAIL",
                         btn4, btn3, btn2, btn1,
                         led4, led3, led2, led1);
                errors = errors + 1;
            end
        end

        if (errors == 0)
            $display("ALL 16 TESTS PASSED");
        else
            $display("%0d TEST(S) FAILED", errors);

        $finish;
    end
endmodule
