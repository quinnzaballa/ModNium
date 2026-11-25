`timescale 1ms/100us

module tb_LED_counter;
    reg clk = 1'b0;
    wire [5:0] rLED;

    LEDCNT uut (
        .clk (clk),
        .LED (rLED)
    );

    always #1 clk = ~clk;

    initial begin
        $dumpfile("vcd_result.vcd");
        $dumpvars(0, tb_LED_counter);

        #100 $finish;
    end
endmodule