module RX (
input wire clk,
input wire Rx_In,
input wire re,
output wire [7:0] outByte, // First byte to be read in the queue!
output wire Q_full, // No more capacity in Rx_Queue, DO NOT write
output wire Rx_Ready // A Byte is ready to be read!
);

wire baud;
wire eq218;
wire eq8;
wire [7:0] Rs_Out; // Newly received byte, will latch into our ByteQueue!

// phaseShift module, delays half a baud period after receiving start byte before "activating" the RX module!
phaseShift pS (
.clk(clk),
.eq8(eq8),
.Rx_In(Rx_In),
.eq218(eq218),
.baud(baud)
);
// eq8 goes HIGH when the 8th bit has been received from Tx_Start!
Rx_Store Rs (
.baud(baud),
.Rx_In(Rx_In),
.out(Rs_Out),
.eq8(eq8),
.clk(clk)
);

// ByteQueue stores 8 bytes of receieved data from the Tx in a queue, such that they can be read one after the other by the CPU.
wire BQ_en; assign BQ_en = baud & eq8;
ByteQueue BQ (
.in(Rs_Out),
.re(re),
.clk(clk),
.enWrite(BQ_en),
.out(outByte),
.Q_full(Q_full),
.Rx_Ready(Rx_Ready)
);

endmodule
