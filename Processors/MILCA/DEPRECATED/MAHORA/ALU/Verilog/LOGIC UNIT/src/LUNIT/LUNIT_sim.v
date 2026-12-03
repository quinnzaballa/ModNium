//Copyright (C)2014-2025 Gowin Semiconductor Corporation.
//All rights reserved.
//File Title: Post-PnR Verilog Simulation Model file
//Tool Version: V1.9.11.03 Education
//Created Time: Sun Nov 29 16:41:18 2026

`timescale 100 ps/100 ps
module LUNIT(
	BUSA,
	BUSB,
	MDSL,
	BUSO
);
input [15:0] BUSA;
input [15:0] BUSB;
input [2:0] MDSL;
output [15:0] BUSO;
wire [15:0] BUSA;
wire [15:0] BUSB;
wire [15:0] BUSO;
wire GND;
wire [2:0] MDSL;
wire VCC;
wire \LogicDRV/BUSO_d_0_6 ;
wire \LogicDRV/BUSO_d_0_7 ;
wire \LogicDRV/BUSO_d_1_5 ;
wire \LogicDRV/BUSO_d_1_6 ;
wire \LogicDRV/BUSO_d_2_5 ;
wire \LogicDRV/BUSO_d_2_6 ;
wire \LogicDRV/BUSO_d_3_5 ;
wire \LogicDRV/BUSO_d_3_6 ;
wire \LogicDRV/BUSO_d_4_5 ;
wire \LogicDRV/BUSO_d_4_6 ;
wire \LogicDRV/BUSO_d_5_5 ;
wire \LogicDRV/BUSO_d_5_6 ;
wire \LogicDRV/BUSO_d_6_5 ;
wire \LogicDRV/BUSO_d_6_6 ;
wire \LogicDRV/BUSO_d_7_5 ;
wire \LogicDRV/BUSO_d_7_6 ;
wire \LogicDRV/BUSO_d_8_5 ;
wire \LogicDRV/BUSO_d_8_6 ;
wire \LogicDRV/BUSO_d_9_5 ;
wire \LogicDRV/BUSO_d_9_6 ;
wire \LogicDRV/BUSO_d_10_5 ;
wire \LogicDRV/BUSO_d_10_6 ;
wire \LogicDRV/BUSO_d_11_5 ;
wire \LogicDRV/BUSO_d_11_6 ;
wire \LogicDRV/BUSO_d_12_5 ;
wire \LogicDRV/BUSO_d_12_6 ;
wire \LogicDRV/BUSO_d_13_5 ;
wire \LogicDRV/BUSO_d_13_6 ;
wire \LogicDRV/BUSO_d_14_5 ;
wire \LogicDRV/BUSO_d_14_6 ;
wire \LogicDRV/BUSO_d_15_5 ;
wire \LogicDRV/BUSO_d_15_6 ;
wire \LogicDRV/BUSO_d_0_8 ;
wire \LogicDRV/BUSO_d_2_7 ;
wire \LogicDRV/BUSO_d_4_7 ;
wire \LogicDRV/BUSO_d_5_7 ;
wire \LogicDRV/BUSO_d_6_7 ;
wire \LogicDRV/BUSO_d_7_7 ;
wire \LogicDRV/BUSO_d_8_7 ;
wire \LogicDRV/BUSO_d_9_7 ;
wire \LogicDRV/BUSO_d_10_7 ;
wire \LogicDRV/BUSO_d_11_7 ;
wire \LogicDRV/BUSO_d_12_7 ;
wire \LogicDRV/BUSO_d_13_7 ;
wire \LogicDRV/BUSO_d_14_7 ;
wire \LogicDRV/BUSO_d_15_7 ;
VCC VCC_cZ (
  .V(VCC)
);
GND GND_cZ (
  .G(GND)
);
GSR GSR (
	.GSRI(VCC)
);
LUT3 \LogicDRV/BUSO_d_0_s  (
	.I0(\LogicDRV/BUSO_d_0_6 ),
	.I1(MDSL[2]),
	.I2(\LogicDRV/BUSO_d_0_7 ),
	.F(BUSO[0])
);
defparam \LogicDRV/BUSO_d_0_s .INIT=8'h4F;
LUT3 \LogicDRV/BUSO_d_1_s  (
	.I0(\LogicDRV/BUSO_d_1_5 ),
	.I1(\LogicDRV/BUSO_d_1_6 ),
	.I2(MDSL[2]),
	.F(BUSO[1])
);
defparam \LogicDRV/BUSO_d_1_s .INIT=8'h5C;
LUT3 \LogicDRV/BUSO_d_2_s  (
	.I0(\LogicDRV/BUSO_d_2_5 ),
	.I1(MDSL[2]),
	.I2(\LogicDRV/BUSO_d_2_6 ),
	.F(BUSO[2])
);
defparam \LogicDRV/BUSO_d_2_s .INIT=8'h4F;
LUT3 \LogicDRV/BUSO_d_3_s  (
	.I0(\LogicDRV/BUSO_d_3_5 ),
	.I1(\LogicDRV/BUSO_d_3_6 ),
	.I2(MDSL[2]),
	.F(BUSO[3])
);
defparam \LogicDRV/BUSO_d_3_s .INIT=8'h5C;
LUT3 \LogicDRV/BUSO_d_4_s  (
	.I0(\LogicDRV/BUSO_d_4_5 ),
	.I1(MDSL[2]),
	.I2(\LogicDRV/BUSO_d_4_6 ),
	.F(BUSO[4])
);
defparam \LogicDRV/BUSO_d_4_s .INIT=8'hF4;
LUT3 \LogicDRV/BUSO_d_5_s  (
	.I0(\LogicDRV/BUSO_d_5_5 ),
	.I1(MDSL[2]),
	.I2(\LogicDRV/BUSO_d_5_6 ),
	.F(BUSO[5])
);
defparam \LogicDRV/BUSO_d_5_s .INIT=8'h4F;
LUT3 \LogicDRV/BUSO_d_6_s  (
	.I0(\LogicDRV/BUSO_d_6_5 ),
	.I1(MDSL[2]),
	.I2(\LogicDRV/BUSO_d_6_6 ),
	.F(BUSO[6])
);
defparam \LogicDRV/BUSO_d_6_s .INIT=8'hF4;
LUT3 \LogicDRV/BUSO_d_7_s  (
	.I0(\LogicDRV/BUSO_d_7_5 ),
	.I1(MDSL[2]),
	.I2(\LogicDRV/BUSO_d_7_6 ),
	.F(BUSO[7])
);
defparam \LogicDRV/BUSO_d_7_s .INIT=8'h4F;
LUT3 \LogicDRV/BUSO_d_8_s  (
	.I0(\LogicDRV/BUSO_d_8_5 ),
	.I1(MDSL[2]),
	.I2(\LogicDRV/BUSO_d_8_6 ),
	.F(BUSO[8])
);
defparam \LogicDRV/BUSO_d_8_s .INIT=8'h4F;
LUT3 \LogicDRV/BUSO_d_9_s  (
	.I0(\LogicDRV/BUSO_d_9_5 ),
	.I1(MDSL[2]),
	.I2(\LogicDRV/BUSO_d_9_6 ),
	.F(BUSO[9])
);
defparam \LogicDRV/BUSO_d_9_s .INIT=8'h4F;
LUT3 \LogicDRV/BUSO_d_10_s  (
	.I0(\LogicDRV/BUSO_d_10_5 ),
	.I1(MDSL[2]),
	.I2(\LogicDRV/BUSO_d_10_6 ),
	.F(BUSO[10])
);
defparam \LogicDRV/BUSO_d_10_s .INIT=8'h4F;
LUT3 \LogicDRV/BUSO_d_11_s  (
	.I0(\LogicDRV/BUSO_d_11_5 ),
	.I1(MDSL[2]),
	.I2(\LogicDRV/BUSO_d_11_6 ),
	.F(BUSO[11])
);
defparam \LogicDRV/BUSO_d_11_s .INIT=8'h4F;
LUT3 \LogicDRV/BUSO_d_12_s  (
	.I0(\LogicDRV/BUSO_d_12_5 ),
	.I1(MDSL[2]),
	.I2(\LogicDRV/BUSO_d_12_6 ),
	.F(BUSO[12])
);
defparam \LogicDRV/BUSO_d_12_s .INIT=8'h4F;
LUT3 \LogicDRV/BUSO_d_13_s  (
	.I0(MDSL[1]),
	.I1(\LogicDRV/BUSO_d_13_5 ),
	.I2(\LogicDRV/BUSO_d_13_6 ),
	.F(BUSO[13])
);
defparam \LogicDRV/BUSO_d_13_s .INIT=8'h8F;
LUT3 \LogicDRV/BUSO_d_14_s  (
	.I0(MDSL[1]),
	.I1(\LogicDRV/BUSO_d_14_5 ),
	.I2(\LogicDRV/BUSO_d_14_6 ),
	.F(BUSO[14])
);
defparam \LogicDRV/BUSO_d_14_s .INIT=8'h8F;
LUT3 \LogicDRV/BUSO_d_15_s  (
	.I0(MDSL[1]),
	.I1(\LogicDRV/BUSO_d_15_5 ),
	.I2(\LogicDRV/BUSO_d_15_6 ),
	.F(BUSO[15])
);
defparam \LogicDRV/BUSO_d_15_s .INIT=8'h8F;
LUT4 \LogicDRV/BUSO_d_0_s0  (
	.I0(MDSL[1]),
	.I1(MDSL[0]),
	.I2(BUSB[0]),
	.I3(BUSA[0]),
	.F(\LogicDRV/BUSO_d_0_6 )
);
defparam \LogicDRV/BUSO_d_0_s0 .INIT=16'hDB35;
LUT4 \LogicDRV/BUSO_d_0_s1  (
	.I0(BUSA[0]),
	.I1(MDSL[1]),
	.I2(MDSL[2]),
	.I3(\LogicDRV/BUSO_d_0_8 ),
	.F(\LogicDRV/BUSO_d_0_7 )
);
defparam \LogicDRV/BUSO_d_0_s1 .INIT=16'hE3FD;
LUT4 \LogicDRV/BUSO_d_1_s0  (
	.I0(MDSL[1]),
	.I1(BUSB[1]),
	.I2(MDSL[0]),
	.I3(BUSA[1]),
	.F(\LogicDRV/BUSO_d_1_5 )
);
defparam \LogicDRV/BUSO_d_1_s0 .INIT=16'hE71C;
LUT4 \LogicDRV/BUSO_d_1_s1  (
	.I0(MDSL[1]),
	.I1(MDSL[0]),
	.I2(BUSA[1]),
	.I3(BUSB[1]),
	.F(\LogicDRV/BUSO_d_1_6 )
);
defparam \LogicDRV/BUSO_d_1_s1 .INIT=16'hCAA2;
LUT4 \LogicDRV/BUSO_d_2_s0  (
	.I0(MDSL[1]),
	.I1(MDSL[0]),
	.I2(BUSB[2]),
	.I3(BUSA[2]),
	.F(\LogicDRV/BUSO_d_2_5 )
);
defparam \LogicDRV/BUSO_d_2_s0 .INIT=16'hDB35;
LUT4 \LogicDRV/BUSO_d_2_s1  (
	.I0(BUSA[2]),
	.I1(MDSL[1]),
	.I2(MDSL[2]),
	.I3(\LogicDRV/BUSO_d_2_7 ),
	.F(\LogicDRV/BUSO_d_2_6 )
);
defparam \LogicDRV/BUSO_d_2_s1 .INIT=16'hE3FD;
LUT4 \LogicDRV/BUSO_d_3_s0  (
	.I0(MDSL[1]),
	.I1(BUSB[3]),
	.I2(MDSL[0]),
	.I3(BUSA[3]),
	.F(\LogicDRV/BUSO_d_3_5 )
);
defparam \LogicDRV/BUSO_d_3_s0 .INIT=16'hE71C;
LUT4 \LogicDRV/BUSO_d_3_s1  (
	.I0(MDSL[1]),
	.I1(MDSL[0]),
	.I2(BUSA[3]),
	.I3(BUSB[3]),
	.F(\LogicDRV/BUSO_d_3_6 )
);
defparam \LogicDRV/BUSO_d_3_s1 .INIT=16'hCAA2;
LUT4 \LogicDRV/BUSO_d_4_s0  (
	.I0(MDSL[1]),
	.I1(MDSL[0]),
	.I2(BUSB[4]),
	.I3(BUSA[4]),
	.F(\LogicDRV/BUSO_d_4_5 )
);
defparam \LogicDRV/BUSO_d_4_s0 .INIT=16'hDB35;
LUT4 \LogicDRV/BUSO_d_4_s1  (
	.I0(BUSA[4]),
	.I1(MDSL[1]),
	.I2(MDSL[2]),
	.I3(\LogicDRV/BUSO_d_4_7 ),
	.F(\LogicDRV/BUSO_d_4_6 )
);
defparam \LogicDRV/BUSO_d_4_s1 .INIT=16'h001E;
LUT4 \LogicDRV/BUSO_d_5_s0  (
	.I0(MDSL[1]),
	.I1(MDSL[0]),
	.I2(BUSB[5]),
	.I3(BUSA[5]),
	.F(\LogicDRV/BUSO_d_5_5 )
);
defparam \LogicDRV/BUSO_d_5_s0 .INIT=16'hDB35;
LUT4 \LogicDRV/BUSO_d_5_s1  (
	.I0(BUSA[5]),
	.I1(MDSL[1]),
	.I2(MDSL[2]),
	.I3(\LogicDRV/BUSO_d_5_7 ),
	.F(\LogicDRV/BUSO_d_5_6 )
);
defparam \LogicDRV/BUSO_d_5_s1 .INIT=16'hE3FD;
LUT4 \LogicDRV/BUSO_d_6_s0  (
	.I0(MDSL[1]),
	.I1(MDSL[0]),
	.I2(BUSB[6]),
	.I3(BUSA[6]),
	.F(\LogicDRV/BUSO_d_6_5 )
);
defparam \LogicDRV/BUSO_d_6_s0 .INIT=16'hDB35;
LUT4 \LogicDRV/BUSO_d_6_s1  (
	.I0(BUSA[6]),
	.I1(MDSL[1]),
	.I2(MDSL[2]),
	.I3(\LogicDRV/BUSO_d_6_7 ),
	.F(\LogicDRV/BUSO_d_6_6 )
);
defparam \LogicDRV/BUSO_d_6_s1 .INIT=16'h001E;
LUT4 \LogicDRV/BUSO_d_7_s0  (
	.I0(MDSL[1]),
	.I1(MDSL[0]),
	.I2(BUSB[7]),
	.I3(BUSA[7]),
	.F(\LogicDRV/BUSO_d_7_5 )
);
defparam \LogicDRV/BUSO_d_7_s0 .INIT=16'hDB35;
LUT4 \LogicDRV/BUSO_d_7_s1  (
	.I0(BUSA[7]),
	.I1(MDSL[1]),
	.I2(MDSL[2]),
	.I3(\LogicDRV/BUSO_d_7_7 ),
	.F(\LogicDRV/BUSO_d_7_6 )
);
defparam \LogicDRV/BUSO_d_7_s1 .INIT=16'hE3FD;
LUT4 \LogicDRV/BUSO_d_8_s0  (
	.I0(MDSL[1]),
	.I1(MDSL[0]),
	.I2(BUSB[8]),
	.I3(BUSA[8]),
	.F(\LogicDRV/BUSO_d_8_5 )
);
defparam \LogicDRV/BUSO_d_8_s0 .INIT=16'hDB35;
LUT4 \LogicDRV/BUSO_d_8_s1  (
	.I0(MDSL[2]),
	.I1(\LogicDRV/BUSO_d_8_7 ),
	.I2(BUSA[8]),
	.I3(MDSL[1]),
	.F(\LogicDRV/BUSO_d_8_6 )
);
defparam \LogicDRV/BUSO_d_8_s1 .INIT=16'hEBBD;
LUT4 \LogicDRV/BUSO_d_9_s0  (
	.I0(MDSL[1]),
	.I1(MDSL[0]),
	.I2(BUSB[9]),
	.I3(BUSA[9]),
	.F(\LogicDRV/BUSO_d_9_5 )
);
defparam \LogicDRV/BUSO_d_9_s0 .INIT=16'hDB35;
LUT4 \LogicDRV/BUSO_d_9_s1  (
	.I0(MDSL[1]),
	.I1(BUSA[9]),
	.I2(\LogicDRV/BUSO_d_9_7 ),
	.I3(MDSL[2]),
	.F(\LogicDRV/BUSO_d_9_6 )
);
defparam \LogicDRV/BUSO_d_9_s1 .INIT=16'hFED3;
LUT4 \LogicDRV/BUSO_d_10_s0  (
	.I0(MDSL[1]),
	.I1(MDSL[0]),
	.I2(BUSB[10]),
	.I3(BUSA[10]),
	.F(\LogicDRV/BUSO_d_10_5 )
);
defparam \LogicDRV/BUSO_d_10_s0 .INIT=16'hDB35;
LUT4 \LogicDRV/BUSO_d_10_s1  (
	.I0(MDSL[1]),
	.I1(BUSA[10]),
	.I2(MDSL[2]),
	.I3(\LogicDRV/BUSO_d_10_7 ),
	.F(\LogicDRV/BUSO_d_10_6 )
);
defparam \LogicDRV/BUSO_d_10_s1 .INIT=16'hF3ED;
LUT4 \LogicDRV/BUSO_d_11_s0  (
	.I0(MDSL[1]),
	.I1(MDSL[0]),
	.I2(BUSB[11]),
	.I3(BUSA[11]),
	.F(\LogicDRV/BUSO_d_11_5 )
);
defparam \LogicDRV/BUSO_d_11_s0 .INIT=16'hDB35;
LUT4 \LogicDRV/BUSO_d_11_s1  (
	.I0(MDSL[1]),
	.I1(BUSA[11]),
	.I2(\LogicDRV/BUSO_d_11_7 ),
	.I3(MDSL[2]),
	.F(\LogicDRV/BUSO_d_11_6 )
);
defparam \LogicDRV/BUSO_d_11_s1 .INIT=16'hFED3;
LUT4 \LogicDRV/BUSO_d_12_s0  (
	.I0(MDSL[1]),
	.I1(MDSL[0]),
	.I2(BUSB[12]),
	.I3(BUSA[12]),
	.F(\LogicDRV/BUSO_d_12_5 )
);
defparam \LogicDRV/BUSO_d_12_s0 .INIT=16'hDB35;
LUT4 \LogicDRV/BUSO_d_12_s1  (
	.I0(MDSL[1]),
	.I1(BUSA[12]),
	.I2(MDSL[2]),
	.I3(\LogicDRV/BUSO_d_12_7 ),
	.F(\LogicDRV/BUSO_d_12_6 )
);
defparam \LogicDRV/BUSO_d_12_s1 .INIT=16'hF3ED;
LUT4 \LogicDRV/BUSO_d_13_s0  (
	.I0(MDSL[0]),
	.I1(BUSA[13]),
	.I2(MDSL[2]),
	.I3(BUSB[13]),
	.F(\LogicDRV/BUSO_d_13_5 )
);
defparam \LogicDRV/BUSO_d_13_s0 .INIT=16'h4B3D;
LUT4 \LogicDRV/BUSO_d_13_s1  (
	.I0(MDSL[1]),
	.I1(BUSA[13]),
	.I2(BUSB[13]),
	.I3(\LogicDRV/BUSO_d_13_7 ),
	.F(\LogicDRV/BUSO_d_13_6 )
);
defparam \LogicDRV/BUSO_d_13_s1 .INIT=16'hCFBA;
LUT4 \LogicDRV/BUSO_d_14_s0  (
	.I0(MDSL[0]),
	.I1(BUSA[14]),
	.I2(MDSL[2]),
	.I3(BUSB[14]),
	.F(\LogicDRV/BUSO_d_14_5 )
);
defparam \LogicDRV/BUSO_d_14_s0 .INIT=16'h4B3D;
LUT4 \LogicDRV/BUSO_d_14_s1  (
	.I0(MDSL[1]),
	.I1(BUSB[14]),
	.I2(BUSA[14]),
	.I3(\LogicDRV/BUSO_d_14_7 ),
	.F(\LogicDRV/BUSO_d_14_6 )
);
defparam \LogicDRV/BUSO_d_14_s1 .INIT=16'hEFB2;
LUT4 \LogicDRV/BUSO_d_15_s0  (
	.I0(MDSL[0]),
	.I1(BUSA[15]),
	.I2(MDSL[2]),
	.I3(BUSB[15]),
	.F(\LogicDRV/BUSO_d_15_5 )
);
defparam \LogicDRV/BUSO_d_15_s0 .INIT=16'h4B3D;
LUT4 \LogicDRV/BUSO_d_15_s1  (
	.I0(MDSL[1]),
	.I1(BUSB[15]),
	.I2(BUSA[15]),
	.I3(\LogicDRV/BUSO_d_15_7 ),
	.F(\LogicDRV/BUSO_d_15_6 )
);
defparam \LogicDRV/BUSO_d_15_s1 .INIT=16'hEFB2;
LUT4 \LogicDRV/BUSO_d_0_s2  (
	.I0(MDSL[0]),
	.I1(BUSA[0]),
	.I2(MDSL[1]),
	.I3(BUSB[0]),
	.F(\LogicDRV/BUSO_d_0_8 )
);
defparam \LogicDRV/BUSO_d_0_s2 .INIT=16'hB4DD;
LUT4 \LogicDRV/BUSO_d_2_s2  (
	.I0(MDSL[0]),
	.I1(BUSA[2]),
	.I2(MDSL[1]),
	.I3(BUSB[2]),
	.F(\LogicDRV/BUSO_d_2_7 )
);
defparam \LogicDRV/BUSO_d_2_s2 .INIT=16'hB4DD;
LUT4 \LogicDRV/BUSO_d_4_s2  (
	.I0(BUSA[4]),
	.I1(BUSB[4]),
	.I2(MDSL[1]),
	.I3(MDSL[0]),
	.F(\LogicDRV/BUSO_d_4_7 )
);
defparam \LogicDRV/BUSO_d_4_s2 .INIT=16'h178E;
LUT4 \LogicDRV/BUSO_d_5_s2  (
	.I0(MDSL[0]),
	.I1(BUSA[5]),
	.I2(MDSL[1]),
	.I3(BUSB[5]),
	.F(\LogicDRV/BUSO_d_5_7 )
);
defparam \LogicDRV/BUSO_d_5_s2 .INIT=16'hB4DD;
LUT4 \LogicDRV/BUSO_d_6_s2  (
	.I0(BUSA[6]),
	.I1(BUSB[6]),
	.I2(MDSL[1]),
	.I3(MDSL[0]),
	.F(\LogicDRV/BUSO_d_6_7 )
);
defparam \LogicDRV/BUSO_d_6_s2 .INIT=16'h178E;
LUT4 \LogicDRV/BUSO_d_7_s2  (
	.I0(MDSL[0]),
	.I1(BUSA[7]),
	.I2(MDSL[1]),
	.I3(BUSB[7]),
	.F(\LogicDRV/BUSO_d_7_7 )
);
defparam \LogicDRV/BUSO_d_7_s2 .INIT=16'hB4DD;
LUT4 \LogicDRV/BUSO_d_8_s2  (
	.I0(BUSA[8]),
	.I1(BUSB[8]),
	.I2(MDSL[1]),
	.I3(MDSL[0]),
	.F(\LogicDRV/BUSO_d_8_7 )
);
defparam \LogicDRV/BUSO_d_8_s2 .INIT=16'h4DD4;
LUT4 \LogicDRV/BUSO_d_9_s2  (
	.I0(BUSA[9]),
	.I1(MDSL[1]),
	.I2(MDSL[0]),
	.I3(BUSB[9]),
	.F(\LogicDRV/BUSO_d_9_7 )
);
defparam \LogicDRV/BUSO_d_9_s2 .INIT=16'h5F36;
LUT4 \LogicDRV/BUSO_d_10_s2  (
	.I0(MDSL[1]),
	.I1(MDSL[0]),
	.I2(BUSA[10]),
	.I3(BUSB[10]),
	.F(\LogicDRV/BUSO_d_10_7 )
);
defparam \LogicDRV/BUSO_d_10_s2 .INIT=16'hC5AC;
LUT4 \LogicDRV/BUSO_d_11_s2  (
	.I0(BUSA[11]),
	.I1(MDSL[1]),
	.I2(MDSL[0]),
	.I3(BUSB[11]),
	.F(\LogicDRV/BUSO_d_11_7 )
);
defparam \LogicDRV/BUSO_d_11_s2 .INIT=16'h5F36;
LUT4 \LogicDRV/BUSO_d_12_s2  (
	.I0(MDSL[1]),
	.I1(MDSL[0]),
	.I2(BUSA[12]),
	.I3(BUSB[12]),
	.F(\LogicDRV/BUSO_d_12_7 )
);
defparam \LogicDRV/BUSO_d_12_s2 .INIT=16'hC5AC;
LUT4 \LogicDRV/BUSO_d_13_s2  (
	.I0(BUSB[13]),
	.I1(BUSA[13]),
	.I2(MDSL[2]),
	.I3(MDSL[0]),
	.F(\LogicDRV/BUSO_d_13_7 )
);
defparam \LogicDRV/BUSO_d_13_s2 .INIT=16'hB5CD;
LUT4 \LogicDRV/BUSO_d_14_s2  (
	.I0(BUSA[14]),
	.I1(BUSB[14]),
	.I2(MDSL[2]),
	.I3(MDSL[0]),
	.F(\LogicDRV/BUSO_d_14_7 )
);
defparam \LogicDRV/BUSO_d_14_s2 .INIT=16'hB5CD;
LUT4 \LogicDRV/BUSO_d_15_s2  (
	.I0(BUSA[15]),
	.I1(BUSB[15]),
	.I2(MDSL[2]),
	.I3(MDSL[0]),
	.F(\LogicDRV/BUSO_d_15_7 )
);
defparam \LogicDRV/BUSO_d_15_s2 .INIT=16'hB5CD;
endmodule
