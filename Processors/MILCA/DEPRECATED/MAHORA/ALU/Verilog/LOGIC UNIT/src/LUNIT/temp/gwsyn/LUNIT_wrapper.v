//Copyright (C)2014-2025 Gowin Semiconductor Corporation.
//All rights reserved.
//File Title: Wrapper pack file for instantiation
//Tool Version: V1.9.11.03 Education
//Created Time: Sun Nov 29 16:41:17 2026

module LUNIT_gowin_top (
    BUSA,
    BUSB,
    BUSO,
    MDSL
);
input [15:0] BUSA;
input [15:0] BUSB;
output [15:0] BUSO;
input [2:0] MDSL;
LUNIT LUNIT_ins (
    .BUSA(BUSA[15:0]),
    .BUSB(BUSB[15:0]),
    .BUSO(BUSO[15:0]),
    .MDSL(MDSL[2:0])
);
endmodule
