module DFF_en (
    input  wire clk,
    input  wire d,
    input wire en,
    output reg  q = 1'b0
);
    always @(posedge clk) begin
    if (en)
        q <= d;
    end
endmodule
