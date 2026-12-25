module Rx_Store (
input wire baud,
input wire Rx_In,
output wire [7:0] out,
output wire eq8,
input wire clk
);

wire [3:0] currPos;
wire [3:0] nextPos;
wire [3:0] incPos;
// Logic for Computing currPos
DFF4_en D (
.d(nextPos),
.q(currPos),
.clk(clk),
.en(baud)
);

Inc4 I (
.a(currPos),
.b(incPos)
);

// Logic to Reset currPos once it has hit 8 (meaning all 8 bits have been sent/latched)
assign eq8 = currPos[3] & ~currPos[2] & ~currPos[1] & ~currPos[0];
Mux4 M4 (
.a(incPos),
.b(4'b0000),
.sel(eq8),
.y(nextPos)
);
// ___________________________________

// Logic to write to flip flop that corresponds to currPos

wire [7:0] DMOut;
wire en = baud & ~eq8;
DMux8 DM (
.in(en), // baud is our enable wire, should get routed to the correct DFF
.sel(currPos[2:0]),
.out(DMOut)
);

// Now Instantiate the 8 DFFs!
DFF_en D0 (
.clk(clk),
.d(Rx_In),
.en(DMOut[0]),
.q(out[0])
);
DFF_en D1 (
.clk(clk),
.d(Rx_In),
.en(DMOut[1]),
.q(out[1])
);
DFF_en D2 (
.clk(clk),
.d(Rx_In),
.en(DMOut[2]),
.q(out[2])
);
DFF_en D3 (
.clk(clk),
.d(Rx_In),
.en(DMOut[3]),
.q(out[3])
);
DFF_en D4 (
.clk(clk),
.d(Rx_In),
.en(DMOut[4]),
.q(out[4])
);
DFF_en D5 (
.clk(clk),
.d(Rx_In),
.en(DMOut[5]),
.q(out[5])
);
DFF_en D6 (
.clk(clk),
.d(Rx_In),
.en(DMOut[6]),
.q(out[6])
);
DFF_en D7 (
.clk(clk),
.d(Rx_In),
.en(DMOut[7]),
.q(out[7])
);
endmodule
