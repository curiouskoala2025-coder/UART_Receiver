module SubOne4 (
input wire [3:0] a,
output wire [3:0] b
);
wire carry1;
wire carry2;
wire carry3;
assign b[0] = ~a[0];
assign carry1 = a[0];
assign carry2 = carry1 | a[1];
assign b[1] = ~ (carry1 ^ a[1]);
assign carry3 = carry2 | a[2];
assign b[2] = ~ (carry2 ^ a[2]);
assign b[3] = ~ (carry3 ^ a[3]);
endmodule
