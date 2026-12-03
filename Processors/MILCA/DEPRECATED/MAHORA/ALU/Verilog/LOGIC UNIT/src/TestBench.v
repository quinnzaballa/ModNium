// used for testbench using GVIO

module TBench;

    wire        [15:0]      IN1x;
    wire        [15:0]      IN2x;
    wire        [15:0]      OUTx;
    wire        [2:0]       MDSL;

    LUNIT tb_LUNIT (
        .BUSA (IN1x),
        .BUSB (IN2x),
        .BUSO (OUTx),
        .MDSL (MDSL)
    );

endmodule