module Inc4 (
input wire [3:0] a,
output wire [3:0] b
);
wire [2:0] carry;
assign carry[0] = a[0];
assign b[0] = ~a[0];
assign b[1] = a[1] ^ carry[0];
assign carry[1] = a[1] & carry[0];
assign b[2] = a[2] ^ carry[1];
assign carry[2] = a[2] & carry[1];
assign b[3] = a[3] ^ carry[2]; 
endmodule
