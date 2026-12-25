module DMux8 (
    input  wire       in,
    input  wire [2:0] sel,
    output wire [7:0] out
);
    // Internal tree wires
    wire w0, w1;
    wire w00, w01, w10, w11;

    DMux L1_0 (
        .en(in),
        .sel(sel[2]),
        .out1(w0),
        .out2(w1)
    );

    DMux L2_0 (
        .en(w0),
        .sel(sel[1]),
        .out1(w00),
        .out2(w01)
    );
    DMux L2_1 (
        .en(w1),
        .sel(sel[1]),
        .out1(w10),
        .out2(w11)
    );

    DMux L3_0 (
        .en(w00),
        .sel(sel[0]),
        .out1(out[0]),
        .out2(out[1])
    );
    DMux L3_1 (
        .en(w01),
        .sel(sel[0]),
        .out1(out[2]),
        .out2(out[3])
    );
    DMux L3_2 (
        .en(w10),
        .sel(sel[0]),
        .out1(out[4]),
        .out2(out[5])
    );
    DMux L3_3 (
        .en(w11),
        .sel(sel[0]),
        .out1(out[6]),
        .out2(out[7])
    );
endmodule
