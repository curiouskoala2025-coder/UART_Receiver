module phaseShift (
input wire clk,
input wire eq8,
input wire Rx_In, // Coming from Tx Module!
output wire eq218, // When HIGH, "Start" the Rx_module!
output wire baud
);
// Logic for our phaseCounter (goes from 0 --> 217 (1/2 baud), incrementing every clock cycle).
wire [9:0] Inc_In;
wire [9:0] Inc_Out;
wire [9:0] D_In;
wire D_en; wire D_en0;
assign D_en0 = ~eq218 & ~Rx_In;
assign D_en = D_en0 | M_Sel;
DFF10_en D (
.en(D_en),
.q(Inc_In),
.d(D_In),
.clk(clk)
);
Inc10 I (
.a(Inc_In),
.b(Inc_Out)
);
wire M_Sel = baud & eq8;
Mux10 M10 (
.a(Inc_Out),
.b(10'b0000000000),
.sel(M_Sel),
.y(D_In)
);
// When the phaseShift has been completed (meaning the 217 clock cycles have been delayed), we stop incrementing and enable the bauder to begin sampling data!
baud10 b (
.clk(clk),
.en(eq218),
.out(baud)
);
// Called eq218 because after 217 clock cycles, Inc_Out is 218!
assign eq218 = ~Inc_Out[9] & ~Inc_Out[8] & Inc_Out[7] & Inc_Out[6] & ~Inc_Out[5] & Inc_Out[4] & Inc_Out[3] & ~Inc_Out[2] & Inc_Out[1] & ~Inc_Out[0];
endmodule
