`timescale 1ms/100us

module tb_shifter;
    wire [7:0] cData = 8'b00001111;
    wire [7:0] oData;
    reg WEn = 1'b0;
    reg shift_clk = 1'b0;

    shifter_left uut_main (
        .shl_clk (shift_clk),
        .WE (WEn),
        .d_in (cData),
        .d_out (oData)
    );

    initial begin
        $dumpfile("tb_result.vcd");
        $dumpvars(0, tb_shifter);

        #2;
        WEn = 1'b1;
        shift_clk = 1'b1;

        #1;
        WEn = 1'b0;
        shift_clk = 1'b0;

        repeat (8) begin
            #1;
            shift_clk = ~shift_clk;
            #1;
            shift_clk = ~shift_clk;
        end

        $finish;
    end

endmodule