module top(
    input  [7:0] sw,
    output [5:0] led
);

    // stair light
    light u_light (
        .downstairs(sw[0]),
        .upstairs(sw[1]),
        .stair_light(led[0])
    );

    // 1 bit adder
    adder u_adder (
        .A(sw[2]),
        .B(sw[3]),
        .Y(led[1]),
        .Carry(led[2])
    );

    // -------- 2-bit adder --------
    // A = {sw5 sw4}, B = {sw7 sw6}
    wire c1;

    full_adder fa0 (
        .A(sw[4]),
        .B(sw[6]),
        .Cin(1'b0),
        .Y(led[3]),
        .Cout(c1)
    );

    full_adder fa1 (
        .A(sw[5]),
        .B(sw[7]),
        .Cin(c1),
        .Y(led[4]),
        .Cout(led[5])
    );

endmodule