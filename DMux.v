module DMux (
input wire en,
input wire sel,
output reg out1,
output reg out2
);
always @(*) begin
if (!sel) begin
   out1 = en;
   out2 = 1'b0;
end
else begin
   out1 = 1'b0;
   out2 = en;
end
end
endmodule
