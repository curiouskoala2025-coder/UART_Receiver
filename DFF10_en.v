module DFF10_en (
    input wire en,
    input  wire clk,
    input wire [9:0] d,
    output reg [9:0] q = 10'b0000000000
);
    always @(posedge clk) begin
	if (en)
           q <= d;
    end
endmodule
