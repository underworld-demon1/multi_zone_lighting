// Multi-Zone Lighting Control System - Group 12
// btn4 also acts as a MASTER switch (turns all zones ON).

module zone_logic (
    input wire btn1,
    input wire btn2,
    input wire btn3,
    input wire btn4,
    output wire led1,
    output wire led2,
    output wire led3,
    output wire led4
);
    assign led1 = btn1 | btn4;
    assign led2 = btn2 | btn4;
    assign led3 = btn3 | btn4;
    assign led4 = btn4;
endmodule

(* top *) module multi_zone_lighting (
    (* iopad_external_pin *) input btn1,
    (* iopad_external_pin *) input btn2,
    (* iopad_external_pin *) input btn3,
    (* iopad_external_pin *) input btn4,

    (* iopad_external_pin *) output led1,
    (* iopad_external_pin *) output led2,
    (* iopad_external_pin *) output led3,
    (* iopad_external_pin *) output led4,

    (* iopad_external_pin *) output led1_en,
    (* iopad_external_pin *) output led2_en,
    (* iopad_external_pin *) output led3_en,
    (* iopad_external_pin *) output led4_en
);
    assign led1_en = 1'b1;
    assign led2_en = 1'b1;
    assign led3_en = 1'b1;
    assign led4_en = 1'b1;

    zone_logic u_logic (
        .btn1(btn1),
        .btn2(btn2),
        .btn3(btn3),
        .btn4(btn4),
        .led1(led1),
        .led2(led2),
        .led3(led3),
        .led4(led4)
    );
endmodule
