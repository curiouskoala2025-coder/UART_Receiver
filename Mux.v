module Mux (
    input  wire a,    // sel == 0 (Parallel load input)
    input  wire b,    // sel == 1 (Serial shift input)
    input  wire sel,
    output wire y
);
    assign y = sel ? b : a;
endmodule
