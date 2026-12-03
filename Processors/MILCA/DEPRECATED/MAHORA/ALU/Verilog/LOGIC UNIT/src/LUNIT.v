// This is the Logic Unit Wrapper.
// Combines all logics into one module.
//  Bit Width       :   16bits
//  Complexity      :   Medium
//  Multi-Bit       :   Yes
//  Logic Select    :   MDSL : b000 = AND
//                  :   MDSL : b100 = NAND
//                  :   MDSL : b001 = OR
//                  :   MDSL : b101 = NOR
//                  :   MDSL : b010 = XOR
//                  :   MDSL : b110 = XNOR
//                  :   MDSL : b111 = NOT
//                      NOTE : 3rd bit is essentially the NOT bit

module LUNIT (
    input       wire        [15:0]          BUSA,
    input       wire        [15:0]          BUSB,
    output      wire        [15:0]          BUSO,
    input       wire        [2:0]           MDSL
);

// ---- Control Logic Unit ---------------------------------------------------------------
        // OR, and 'AND' has 1 EN port, this will work as a builtin driver.
        // XOR has 1 EN and 2 Select.
        // we will be using a demuxer to change its path between direct output or to the XOR for complementary NOT.
        // The Logic Unit has 1 EN to control its driver.
        // overall control Unit : 6
    wire                                    BUSO_EN;
    wire                                    PMDE;
    wire                                    PXOR;
    wire                                    LGCSEL;
    wire                    [1:0]           SEL;
    wire                                    PSEL;
    wire                    [6:0]           CLU;
    assign                                  {   PSEL,
                                                SEL,
                                                LGCSEL,
                                                PXOR,
                                                PMDE,
                                                BUSO_EN }       = CLU;
    CLU         LogicCLU (
        .MDSL       (MDSL),
        .CLU_o      (CLU)
    );

// ---- DRIVER, MUXER & DEMUXER ----------------------------------------------------------
    // INTERMEDIATE SIGNALS
    wire                    [15:0]          LogicDRV_i;

    wire                    [15:0]          PXOR_DMUX_0_o;
    wire                    [15:0]          PXOR_DMUX_1_o;

    wire                    [15:0]          LGCSEL_DMUX_o;
    
    wire                    [15:0]          PSEL_MUX_o;

    wire                    [15:0]          AND16_Y;

    wire                    [15:0]          OR16_Y;

    wire                    [15:0]          XOR16_Y;

    // DRIVER
    DRIVER16    LogicDRV (
        .Driver_i   (LogicDRV_i),
        .Driver_o   (BUSO),
        .EN         (BUSO_EN)
    );

    // PMDE
    MUX2_1      PMDE_MUX (
        .MUX_0_i    (PXOR_DMUX_0_o),
        .MUX_1_i    (XOR16_Y),
        .MUX_Y      (LogicDRV_i),
        .S          (PMDE)
    );

    // PXOR
    DMUX1_2     PXOR_DMUX (
        .DMUX_0_o   (PXOR_DMUX_0_o),
        .DMUX_1_o   (PXOR_DMUX_1_o),
        .DMUX_Y_i   (LGCSEL_DMUX_o),
        .S          (PXOR)
    );

    // LGCSEL
    MUX2_1      LGCSEL_MUX (
        .MUX_0_i    (AND16_Y),
        .MUX_1_i    (OR16_Y),
        .MUX_Y      (LGCSEL_DMUX_o),
        .S          (LGCSEL)
    );

    // PSEL
    MUX2_1      PSEL_MUX (
        .MUX_0_i    (BUSA),
        .MUX_1_i    (PXOR_DMUX_1_o),
        .MUX_Y      (PSEL_MUX_o),
        .S          (PSEL)
    );

// ---- Module Instantiate ---------------------------------------------------------------
    // AND16
    AND16 LogicAND (
        .IN1x   (BUSA),
        .IN2x   (BUSB),
        .OUTx   (AND16_Y)
    );

    // OR16
    OR16 LogicOR (
        .IN1x   (BUSA),
        .IN2x   (BUSB),
        .OUTx   (OR16_Y)
    );

    // XOR16
    XOR16 LogicXOR (
        .IN1x   (PSEL_MUX_o),
        .IN2x   (BUSB),
        .OUTx   (XOR16_Y),
        .SEL    (SEL)
    );

endmodule


//--------------------------------------------------------------------------------------//
//                         Modules for Driver, Muxer & DeMuxer                          //
//--------------------------------------------------------------------------------------//
module MUX2_1 (
    input       wire        [15:0]          MUX_0_i,
    input       wire        [15:0]          MUX_1_i,
    output      wire        [15:0]          MUX_Y,
    input       wire                        S
);

    assign                                  MUX_Y               = S ? MUX_1_i : MUX_0_i;

endmodule

module DMUX1_2 (
    output      wire        [15:0]          DMUX_0_o,
    output      wire        [15:0]          DMUX_1_o,
    input       wire        [15:0]          DMUX_Y_i,
    input       wire                        S
);

    assign DMUX_0_o = S ? 16'b0 : DMUX_Y_i;
    assign DMUX_1_o = S ? DMUX_Y_i : 16'b0;
endmodule

module DRIVER16 (
    input       wire        [15:0]          Driver_i,
    output      wire        [15:0]          Driver_o,
    input       wire                        EN
);

    assign                                  Driver_o = EN ? Driver_i : 16'b0;

endmodule