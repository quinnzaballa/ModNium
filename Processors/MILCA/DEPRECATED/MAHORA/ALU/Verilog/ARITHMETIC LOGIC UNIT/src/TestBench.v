module testbench (
);
    wire        [15:0]      INA;
    wire        [15:0]      INB;
    wire        [15:0]      SUM;
    wire                    CIN;
    wire                    COUT;
    FADDER16 fadder0 (
        .INA    (INA),
        .INB    (INB),
        .CIN    (CIN),
        .COUT   (COUT),
        .SUM    (SUM)
    );
endmodule