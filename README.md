# UART_Receiver
Hey Guys! This is a Universal Asynchronous Receiver Transmitter (UART) Receiver module.
It's designed to accept a byte of data, shifted in bit by bit, and has an 8 byte queue to store received bytes that can be read in order by a CPU's read instruction!
Start bit = 0. Stop Bit = 1. 

A quick line by line of the files in the repository!

ByteQueue: Module that stores 8 bytes worth of data in queue order (FIFO), where writing re = 1 across a posedge shifts the bytes up the queue.
DFF10/4/8_en: All D-Type Flip Flops that take a certain number of bits as input. 

DMux/DMux8: DeMultiplexors, where DMux8 has 8 output branches, DMux has 2.

Inc4/Inc10: circuits that increment a 4/10 bit input.

Mux/10/4/8: Multiplexors that take two inputs of 1, 10, 4, 8 bits respectively, and selects just one of the inputs to route through!

SubOne4: Logic to subtract one from a 4 bit unsigned input. 

baud10: pulses its output HIGH once every 434 clock cycles, as a way of attaining a 115200 Baud Rate with a 50 MHz CPU. 

phaseShift: Upon receiving the start bit, this module delays 217 clock cycles (1/2 baud) before beginning the bauder. This is to allow the Rx Module to sample at the halfway point between Tx_Writes, as to minimize the effects of clock skew.

Rx_Store: the logic that, on every baud, latches in the new bit into the appropriate Flip Flop, and outputs a signal to ByteQueue when the new byte has been received, as to latch into the ByteQueue!

RX.v: Instantiates the core components (Rx_Store, phaseShift, and ByteQueue), and routes the necessary internal wires between the modules!

Let me know if you guys have any questions!!!

Link to a quick (~10 minute) explainer of the Receiver module! https://youtu.be/QqFyvFVO37U
