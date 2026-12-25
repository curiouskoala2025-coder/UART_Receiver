module DFF8_en (
input wire [7:0] d,
output reg [7:0] q = 8'b00000000,
input wire clk,
input wire en
);
always @(posedge clk) begin
if (en) begin
q <= d;
end
end
endmodule
