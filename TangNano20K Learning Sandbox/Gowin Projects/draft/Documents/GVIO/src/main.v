module top (
input wire clk,
input wire in,
output wire out,
output wire out2
);

wire in0_gvio;
assign out2 = ~in0_gvio;

assign out = ~in;
endmodule