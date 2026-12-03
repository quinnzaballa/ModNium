module gw_gvio(
    \SUM[15] ,
    \SUM[14] ,
    \SUM[13] ,
    \SUM[12] ,
    \SUM[11] ,
    \SUM[10] ,
    \SUM[9] ,
    \SUM[8] ,
    \SUM[7] ,
    \SUM[6] ,
    \SUM[5] ,
    \SUM[4] ,
    \SUM[3] ,
    \SUM[2] ,
    \SUM[1] ,
    \SUM[0] ,
    COUT,
    \INA[15] ,
    \INA[14] ,
    \INA[13] ,
    \INA[12] ,
    \INA[11] ,
    \INA[10] ,
    \INA[9] ,
    \INA[8] ,
    \INA[7] ,
    \INA[6] ,
    \INA[5] ,
    \INA[4] ,
    \INA[3] ,
    \INA[2] ,
    \INA[1] ,
    \INA[0] ,
    \INB[15] ,
    \INB[14] ,
    \INB[13] ,
    \INB[12] ,
    \INB[11] ,
    \INB[10] ,
    \INB[9] ,
    \INB[8] ,
    \INB[7] ,
    \INB[6] ,
    \INB[5] ,
    \INB[4] ,
    \INB[3] ,
    \INB[2] ,
    \INB[1] ,
    \INB[0] ,
    CIN,
    tms_pad_i,
    tck_pad_i,
    tdi_pad_i,
    tdo_pad_o
);

input tms_pad_i;
input tck_pad_i;
input tdi_pad_i;
output tdo_pad_o;
input \SUM[15] ;
input \SUM[14] ;
input \SUM[13] ;
input \SUM[12] ;
input \SUM[11] ;
input \SUM[10] ;
input \SUM[9] ;
input \SUM[8] ;
input \SUM[7] ;
input \SUM[6] ;
input \SUM[5] ;
input \SUM[4] ;
input \SUM[3] ;
input \SUM[2] ;
input \SUM[1] ;
input \SUM[0] ;
input COUT;
inout \INA[15] ;
inout \INA[14] ;
inout \INA[13] ;
inout \INA[12] ;
inout \INA[11] ;
inout \INA[10] ;
inout \INA[9] ;
inout \INA[8] ;
inout \INA[7] ;
inout \INA[6] ;
inout \INA[5] ;
inout \INA[4] ;
inout \INA[3] ;
inout \INA[2] ;
inout \INA[1] ;
inout \INA[0] ;
inout \INB[15] ;
inout \INB[14] ;
inout \INB[13] ;
inout \INB[12] ;
inout \INB[11] ;
inout \INB[10] ;
inout \INB[9] ;
inout \INB[8] ;
inout \INB[7] ;
inout \INB[6] ;
inout \INB[5] ;
inout \INB[4] ;
inout \INB[3] ;
inout \INB[2] ;
inout \INB[1] ;
inout \INB[0] ;
inout CIN;

wire \SUM[15] ;
wire \SUM[14] ;
wire \SUM[13] ;
wire \SUM[12] ;
wire \SUM[11] ;
wire \SUM[10] ;
wire \SUM[9] ;
wire \SUM[8] ;
wire \SUM[7] ;
wire \SUM[6] ;
wire \SUM[5] ;
wire \SUM[4] ;
wire \SUM[3] ;
wire \SUM[2] ;
wire \SUM[1] ;
wire \SUM[0] ;
wire COUT;
wire tms_pad_i;
wire tck_pad_i;
wire tdi_pad_i;
wire tdo_pad_o;
wire [9:0] control0;
wire gvio_jtag_tck;
wire gvio_jtag_reset;
wire run_test_idle_er1;
wire run_test_idle_er2;
wire shift_dr_capture_dr;
wire update_dr;
wire pause_dr;
wire enable_er1;
wire enable_er2;
wire gvio_jtag_tdi;
wire tdo_er1;
wire tdo_select;

GW_JTAG  u_gw_jtag(
    .tms_pad_i(tms_pad_i),
    .tck_pad_i(tck_pad_i),
    .tdi_pad_i(tdi_pad_i),
    .tdo_pad_o(tdo_pad_o),
    .tck_o(gvio_jtag_tck),
    .test_logic_reset_o(gvio_jtag_reset),
    .run_test_idle_er1_o(run_test_idle_er1),
    .run_test_idle_er2_o(run_test_idle_er2),
    .shift_dr_capture_dr_o(shift_dr_capture_dr),
    .update_dr_o(update_dr),
    .pause_dr_o(pause_dr),
    .enable_er1_o(enable_er1),
    .enable_er2_o(enable_er2),
    .tdi_o(gvio_jtag_tdi),
    .tdo_er1_i(tdo_er1),
    .tdo_er2_i(1'b0)
);

gw_gvio_con_top  u_gvio_icon_top(
    .tck_i(gvio_jtag_tck),
    .tdi_i(gvio_jtag_tdi),
    .tdo_o(tdo_er1),
    .rst_i(gvio_jtag_reset),
    .control0(control0[9:0]),
    .enable_i(enable_er1),
    .shift_dr_capture_dr_i(shift_dr_capture_dr),
    .update_dr_i(update_dr),
    .tdo_select(tdo_select)
);

gw_gvio_top_0  u_gvio0_top(
    .control(control0[9:0]),
    .probe_in0({\SUM[15] ,\SUM[14] ,\SUM[13] ,\SUM[12] ,\SUM[11] ,\SUM[10] ,\SUM[9] ,\SUM[8] ,\SUM[7] ,\SUM[6] ,\SUM[5] ,\SUM[4] ,\SUM[3] ,\SUM[2] ,\SUM[1] ,\SUM[0] ,COUT}),
    .probe_out0({\INA[15] ,\INA[14] ,\INA[13] ,\INA[12] ,\INA[11] ,\INA[10] ,\INA[9] ,\INA[8] ,\INA[7] ,\INA[6] ,\INA[5] ,\INA[4] ,\INA[3] ,\INA[2] ,\INA[1] ,\INA[0] ,\INB[15] ,\INB[14] ,\INB[13] ,\INB[12] ,\INB[11] ,\INB[10] ,\INB[9] ,\INB[8] ,\INB[7] ,\INB[6] ,\INB[5] ,\INB[4] ,\INB[3] ,\INB[2] ,\INB[1] ,\INB[0] ,CIN})
);

endmodule
