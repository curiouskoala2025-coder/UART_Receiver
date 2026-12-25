module DFF4_en (
    input wire [3:0] d,
    input wire en, // Our Enable Pin: D does not get written to q otherwise...
    input wire clk,
    output reg [3:0] q = 4'b0000
);
    always @(posedge clk) begin
    if(en) begin
	q <= d;
    end
    end
endmodule


