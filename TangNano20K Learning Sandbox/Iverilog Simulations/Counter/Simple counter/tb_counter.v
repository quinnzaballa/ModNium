`timescale 10ns/10ps

// Programmning this is similar to wiring a Saleae. But this is much more stronger and capable, it can both analyze and change the datas.

module tb_counter;

    reg clk = 1'b0;
    wire rslt;

    always #1 clk = ~clk;

    counter uut (
        .clk (clk),
        .q (rslt)
    );

    initial begin
        $dumpfile("vcd_result.vcd");
        $dumpvars(0, tb_counter);

        #10 $finish;
    end

endmodule