module gw_gvio(
    \OUTx[15] ,
    \OUTx[14] ,
    \OUTx[13] ,
    \OUTx[12] ,
    \OUTx[11] ,
    \OUTx[10] ,
    \OUTx[9] ,
    \OUTx[8] ,
    \OUTx[7] ,
    \OUTx[6] ,
    \OUTx[5] ,
    \OUTx[4] ,
    \OUTx[3] ,
    \OUTx[2] ,
    \OUTx[1] ,
    \OUTx[0] ,
    \INx1[15] ,
    \INx1[14] ,
    \INx1[13] ,
    \INx1[12] ,
    \INx1[11] ,
    \INx1[10] ,
    \INx1[9] ,
    \INx1[8] ,
    \INx1[7] ,
    \INx1[6] ,
    \INx1[5] ,
    \INx1[4] ,
    \INx1[3] ,
    \INx1[2] ,
    \INx1[1] ,
    \INx1[0] ,
    \INx2[15] ,
    \INx2[14] ,
    \INx2[13] ,
    \INx2[12] ,
    \INx2[11] ,
    \INx2[10] ,
    \INx2[9] ,
    \INx2[8] ,
    \INx2[7] ,
    \INx2[6] ,
    \INx2[5] ,
    \INx2[4] ,
    \INx2[3] ,
    \INx2[2] ,
    \INx2[1] ,
    \INx2[0] ,
    \MDSL[2] ,
    \MDSL[1] ,
    \MDSL[0] ,
    tms_pad_i,
    tck_pad_i,
    tdi_pad_i,
    tdo_pad_o
);

input tms_pad_i;
input tck_pad_i;
input tdi_pad_i;
output tdo_pad_o;
input \OUTx[15] ;
input \OUTx[14] ;
input \OUTx[13] ;
input \OUTx[12] ;
input \OUTx[11] ;
input \OUTx[10] ;
input \OUTx[9] ;
input \OUTx[8] ;
input \OUTx[7] ;
input \OUTx[6] ;
input \OUTx[5] ;
input \OUTx[4] ;
input \OUTx[3] ;
input \OUTx[2] ;
input \OUTx[1] ;
input \OUTx[0] ;
inout \INx1[15] ;
inout \INx1[14] ;
inout \INx1[13] ;
inout \INx1[12] ;
inout \INx1[11] ;
inout \INx1[10] ;
inout \INx1[9] ;
inout \INx1[8] ;
inout \INx1[7] ;
inout \INx1[6] ;
inout \INx1[5] ;
inout \INx1[4] ;
inout \INx1[3] ;
inout \INx1[2] ;
inout \INx1[1] ;
inout \INx1[0] ;
inout \INx2[15] ;
inout \INx2[14] ;
inout \INx2[13] ;
inout \INx2[12] ;
inout \INx2[11] ;
inout \INx2[10] ;
inout \INx2[9] ;
inout \INx2[8] ;
inout \INx2[7] ;
inout \INx2[6] ;
inout \INx2[5] ;
inout \INx2[4] ;
inout \INx2[3] ;
inout \INx2[2] ;
inout \INx2[1] ;
inout \INx2[0] ;
inout \MDSL[2] ;
inout \MDSL[1] ;
inout \MDSL[0] ;

wire \OUTx[15] ;
wire \OUTx[14] ;
wire \OUTx[13] ;
wire \OUTx[12] ;
wire \OUTx[11] ;
wire \OUTx[10] ;
wire \OUTx[9] ;
wire \OUTx[8] ;
wire \OUTx[7] ;
wire \OUTx[6] ;
wire \OUTx[5] ;
wire \OUTx[4] ;
wire \OUTx[3] ;
wire \OUTx[2] ;
wire \OUTx[1] ;
wire \OUTx[0] ;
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
    .probe_in0({\OUTx[15] ,\OUTx[14] ,\OUTx[13] ,\OUTx[12] ,\OUTx[11] ,\OUTx[10] ,\OUTx[9] ,\OUTx[8] ,\OUTx[7] ,\OUTx[6] ,\OUTx[5] ,\OUTx[4] ,\OUTx[3] ,\OUTx[2] ,\OUTx[1] ,\OUTx[0] }),
    .probe_out0({\INx1[15] ,\INx1[14] ,\INx1[13] ,\INx1[12] ,\INx1[11] ,\INx1[10] ,\INx1[9] ,\INx1[8] ,\INx1[7] ,\INx1[6] ,\INx1[5] ,\INx1[4] ,\INx1[3] ,\INx1[2] ,\INx1[1] ,\INx1[0] ,\INx2[15] ,\INx2[14] ,\INx2[13] ,\INx2[12] ,\INx2[11] ,\INx2[10] ,\INx2[9] ,\INx2[8] ,\INx2[7] ,\INx2[6] ,\INx2[5] ,\INx2[4] ,\INx2[3] ,\INx2[2] ,\INx2[1] ,\INx2[0] ,\MDSL[2] ,\MDSL[1] ,\MDSL[0] })
);

endmodule
