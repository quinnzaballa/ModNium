`timescale 1ns/100ps

module tb_ws2812;

    reg clk = 1'b0;
    reg [23:0] data = 24'h0F0F0F;
    reg enabler = 1'b0;

    wire output_wxs;
    wire output_shf;
    wire output_eos;
    wire d_in;

    ws2812_ct uut (
        .clk_27m (clk),
        .d_in (d_in),
        .ena (enabler),
        .d_out (output_wxs),
        .shift (output_shf),
        .eos (output_eos)
    );

    wire d_in_tap = 1'b0;
    assign d_in_tap = uut.d_in;

    always #18.519 clk = ~clk;
    assign d_in = data[23];

    reg shf_prev = 1'b0;

    always @(posedge clk) begin
        shf_prev <= output_shf;
        if (output_shf && !shf_prev) begin
            data <= {data[22:0], 1'b0};
        end
    end
    
    initial begin
        $dumpfile("result.vcd");
        $dumpvars(0, tb_ws2812);

        #100;
        enabler = 1'b1;
        #50;
        enabler = 1'b0;
        #32000;

        $finish;
    end


endmodule