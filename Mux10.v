module Mux10 (
    input  wire [9:0] a,    // sel == 0
    input  wire [9:0] b,    // sel == 1
    input  wire       sel,
    output wire [9:0] y
);
    Mux m0 (.a(a[0]), .b(b[0]), .sel(sel), .y(y[0]));
    Mux m1 (.a(a[1]), .b(b[1]), .sel(sel), .y(y[1]));
    Mux m2 (.a(a[2]), .b(b[2]), .sel(sel), .y(y[2]));
    Mux m3 (.a(a[3]), .b(b[3]), .sel(sel), .y(y[3]));
    Mux m4 (.a(a[4]), .b(b[4]), .sel(sel), .y(y[4]));
    Mux m5 (.a(a[5]), .b(b[5]), .sel(sel), .y(y[5]));
    Mux m6 (.a(a[6]), .b(b[6]), .sel(sel), .y(y[6]));
    Mux m7 (.a(a[7]), .b(b[7]), .sel(sel), .y(y[7]));
    Mux m8 (.a(a[8]), .b(b[8]), .sel(sel), .y(y[8]));
    Mux m9 (.a(a[9]), .b(b[9]), .sel(sel), .y(y[9]));
endmodule
