module Inc10 (
   input wire [9:0] a,
   output wire [9:0] b
);
    wire [8:0] c;
    assign c[0] = a[0];
    assign b[0] = ~a[0];

    assign b[1] = a[1] ^ c[0];
    assign c[1] = a[1] & c[0];

    assign b[2] = a[2] ^ c[1];
    assign c[2] = a[2] & c[1];

    assign b[3] = a[3] ^ c[2];
    assign c[3] = a[3] & c[2];

    assign b[4] = a[4] ^ c[3];
    assign c[4] = a[4] & c[3];

    assign b[5] = a[5] ^ c[4];
    assign c[5] = a[5] & c[4];

    assign b[6] = a[6] ^ c[5];
    assign c[6] = a[6] & c[5];

    assign b[7] = a[7] ^ c[6];
    assign c[7] = a[7] & c[6];

    assign b[8] = a[8] ^ c[7];
    assign c[8] = a[8] & c[7];

    assign b[9] = a[9] ^ c[8];
endmodule
