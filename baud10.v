module baud10 (
    input wire en,
    input  wire clk,
    output wire out
);
    wire [9:0] count;
    wire [9:0] temp; 
    wire [9:0] itemp;
    wire eq433;
    DFF10_en D_en (
	.en(en),
        .clk(clk),
        .d(temp),
        .q(count)
    );
    Mux10 M (
	.a(itemp),
	.b(10'b0000000000),
	.sel(eq433),
	.y(temp)
    );
    Inc10 I (
	.a(count),
	.b(itemp)
    );

    // 433 (10'b01_1011_0001) gate-tree comparator on incremented count (itemp0..itemp9)
    assign eq433 = ~itemp[9] & itemp[8] & itemp[7] & ~itemp[6] & itemp[5] & itemp[4] & ~itemp[3] & ~itemp[2] & ~itemp[1] & itemp[0];
    assign out = eq433; // (1 Enable Pulse every 433 clock cycles!)
endmodule
