module Mux4 (
    input  wire [3:0] a,    // sel == 0
    input  wire [3:0] b,    // sel == 1
    input  wire       sel,
    output wire [3:0] y
);
    Mux m0 (.a(a[0]), .b(b[0]), .sel(sel), .y(y[0]));
    Mux m1 (.a(a[1]), .b(b[1]), .sel(sel), .y(y[1]));
    Mux m2 (.a(a[2]), .b(b[2]), .sel(sel), .y(y[2]));
    Mux m3 (.a(a[3]), .b(b[3]), .sel(sel), .y(y[3]));
endmodule
