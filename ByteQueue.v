// For 12/24, can we work on resetting currPos, instantiating Q_full, and handling concurrent re/enWrites? Hopefully we can get this back! Thank you!
module ByteQueue (
input wire [7:0] in,
input wire re,
input wire clk,
input wire enWrite, // We'll assign this to baud & eq8 from the Rx_Store module!
output wire [7:0] out,
output wire Q_full,
output wire Rx_Ready
);
// Instantiating our 4 bit variables for the Incrementing/Subtracting Logic!
wire [3:0] currPos;
wire [3:0] nextPos;
wire [3:0] incPos;
wire [3:0] subPos;
wire DPos_en; assign DPos_en = re | enWrite | wait_sig;

DFF4_en DPos (
.d(nextPos),
.q(currPos),
.en(DPos_en),
.clk(clk)
);

Inc4 IPos (
.a(currPos),
.b(incPos)
);

SubOne4 SPos (
.a(currPos),
.b(subPos)
);

Mux4 M (
.a(incPos),
.b(subPos),
.sel(re), // Re takes priority!
.y(nextPos)
);
// _________________________________________
// Now instantiating our 8 DFF_8 en's each one corresponding to a a row of 8 bits (1 byte) stored in the ByteQueue!
// And Shift Multiplexors!
wire [7:0] D0_out;
wire [7:0] D1_out;
wire [7:0] D2_out;
wire [7:0] D3_out;
wire [7:0] D4_out;
wire [7:0] D5_out;
wire [7:0] D6_out;
wire [7:0] D7_out;
wire [7:0] D0_in;
wire [7:0] D1_in;
wire [7:0] D2_in;
wire [7:0] D3_in;
wire [7:0] D4_in;
wire [7:0] D5_in;
wire [7:0] D6_in; // Notice that no D7_in declared, because  D7 doesn't take a shift input, its input is just in. 
DFF8_en D0 ( 
.d(D0_in),
.q(D0_out),
.en(en0),
.clk(clk)
);
Mux8 M0 (
.a(in),
.b(D1_out),
.sel(re),
.y(D0_in)
);
DFF8_en D1 (
.d(D1_in),
.q(D1_out),
.en(en1),
.clk(clk)
);
Mux8 M1 (
.a(in),
.b(D2_out),
.sel(re),
.y(D1_in)
);
DFF8_en D2 (
.d(D2_in),
.q(D2_out),
.en(en2),
.clk(clk)
);
Mux8 M2 (
.a(in),
.b(D3_out),
.sel(re),
.y(D2_in)
);
DFF8_en D3 (
.d(D3_in),
.q(D3_out),
.en(en3),
.clk(clk)
);
Mux8 M3 (
.a(in),
.b(D4_out),
.sel(re),
.y(D3_in)
);
DFF8_en D4 (
.d(D4_in),
.q(D4_out),
.en(en4),
.clk(clk)
);
Mux8 M4 (
.a(in),
.b(D5_out),
.sel(re),
.y(D4_in)
);
DFF8_en D5 (
.d(D5_in),
.q(D5_out),
.en(en5),
.clk(clk)
);
Mux8 M5 (
.a(in),
.b(D6_out),
.sel(re),
.y(D5_in)
);
DFF8_en D6 (
.d(D6_in),
.q(D6_out),
.en(en6),
.clk(clk)
);
Mux8 M6 (
.a(in),
.b(D7_out),
.sel(re),
.y(D6_in)
);
DFF8_en D7 (
.d(in),
.q(D7_out),
.en(en7),
.clk(clk)
);
// ________________________________________
// Enable wires going out to each DFF8_en! Shift enables all DFF8's (except last one) so they can all accept the adjacent byte!
wire [7:0] enD;
wire en0 = enD[0] | re;
wire en1 = enD[1] | re;
wire en2 = enD[2] | re;
wire en3 = enD[3] | re;
wire en4 = enD[4] | re;
wire en5 = enD[5] | re;
wire en6 = enD[6] | re;
wire en7 = enD[7];
// Routing the enWrite to the correct DFF8 (based on currPos).
wire D_en0; assign D_en0 = enWrite & ~re; // Only write when re isn't concurrently HIGH!
wire D_en; assign D_en = D_en0 | wait_sig;
DMux8 DM (
.in(D_en),
.sel(currPos[2:0]),
.out(enD)
);
// ____________________
// Our ByteQueue-Is-Full flag, so that Tx doesn't send bytes when the Rx Queue can't hold them...
assign Q_full = currPos[3] & ~currPos[2] & ~currPos[1] & ~currPos[0]; // checking if currPos = 8 = 1000 (binary)
assign Rx_Ready = |currPos;
// _____________________________________
// Now: Concurrent re/enWrite logic...
wire conflict; assign conflict = enWrite & re;
wire wait_sig;
wire enWait; assign enWait = wait_sig | conflict;
DFF_en DWait (
.d(~wait_sig),
.q(wait_sig),
.clk(clk),
.en(enWait)
);
assign out = D0_out;
endmodule
