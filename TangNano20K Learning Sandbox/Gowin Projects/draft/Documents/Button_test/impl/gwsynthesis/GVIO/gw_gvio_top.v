module gw_gvio(
    \rCount[5] ,
    \rCount[4] ,
    \rCount[3] ,
    \rCount[2] ,
    \rCount[1] ,
    \rCount[0] ,
    OUT,
    TRIG_RESET,
    tms_pad_i,
    tck_pad_i,
    tdi_pad_i,
    tdo_pad_o
);

input tms_pad_i;
input tck_pad_i;
input tdi_pad_i;
output tdo_pad_o;
input \rCount[5] ;
input \rCount[4] ;
input \rCount[3] ;
input \rCount[2] ;
input \rCount[1] ;
input \rCount[0] ;
input OUT;
inout TRIG_RESET;

wire \rCount[5] ;
wire \rCount[4] ;
wire \rCount[3] ;
wire \rCount[2] ;
wire \rCount[1] ;
wire \rCount[0] ;
wire OUT;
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
    .probe_in0({\rCount[5] ,\rCount[4] ,\rCount[3] ,\rCount[2] ,\rCount[1] ,\rCount[0] ,OUT}),
    .probe_out0(TRIG_RESET)
);

endmodule
