module top (
    input wire clk,
    output wire d_out
);

    wire data = 1'b1;
    wire enabler = 1'b1;

    ws2812_ct uut (
        .clk_27m (clk),
        .d_in (data),
        .ena (enabler),
        .d_out (output_wxs),
        .shift (output_shf),
        .eos (output_eos)
    );

endmodule