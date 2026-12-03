module gw_gao_gvio(
    out,
    out2,
    in,
    clk,
    in0_gvio,
    tms_pad_i,
    tck_pad_i,
    tdi_pad_i,
    tdo_pad_o
);

input out;
input out2;
input in;
input clk;
inout in0_gvio;
input tms_pad_i;
input tck_pad_i;
input tdi_pad_i;
output tdo_pad_o;

wire out;
wire out2;
wire in;
wire clk;
wire tms_pad_i;
wire tck_pad_i;
wire tdi_pad_i;
wire tdo_pad_o;
wire tms_i_c;
wire tck_i_c;
wire tdi_i_c;
wire tdo_o_c;
wire [9:0] gvio_control0;
wire [9:0] gao_control0;
wire gvio_gao_jtag_tck;
wire gvio_gao_jtag_reset;
wire run_test_idle_er1;
wire run_test_idle_er2;
wire gvio_gao_shift_dr_capture_dr;
wire gvio_gao_update_dr;
wire pause_dr;
wire gvio_gao_enable_er1;
wire gvio_gao_enable_er2;
wire gvio_gao_jtag_tdi;
wire gvio_tdo_er1;
wire gao_tdo_er1;
wire tdo_er1;
wire tdo_select;

MUX2 mux2_inst(
    .O(tdo_er1),
    .I0(gvio_tdo_er1),
    .I1(gao_tdo_er1),
    .S0(tdo_select)
);

GW_JTAG  u_gw_jtag(
    .tms_pad_i(tms_pad_i),
    .tck_pad_i(tck_pad_i),
    .tdi_pad_i(tdi_pad_i),
    .tdo_pad_o(tdo_pad_o),
    .tck_o(gvio_gao_jtag_tck),
    .test_logic_reset_o(gvio_gao_jtag_reset),
    .run_test_idle_er1_o(run_test_idle_er1),
    .run_test_idle_er2_o(run_test_idle_er2),
    .shift_dr_capture_dr_o(gvio_gao_shift_dr_capture_dr),
    .update_dr_o(gvio_gao_update_dr),
    .pause_dr_o(pause_dr),
    .enable_er1_o(gvio_gao_enable_er1),
    .enable_er2_o(gvio_gao_enable_er2),
    .tdi_o(gvio_gao_jtag_tdi),
    .tdo_er1_i(tdo_er1),
    .tdo_er2_i(1'b0)
);

gw_gvio_con_top  u_gvio_icon_top(
    .tck_i(gvio_gao_jtag_tck),
    .tdi_i(gvio_gao_jtag_tdi),
    .tdo_o(gvio_tdo_er1),
    .rst_i(gvio_gao_jtag_reset),
    .control0(gvio_control0[9:0]),
    .enable_i(gvio_gao_enable_er1),
    .shift_dr_capture_dr_i(gvio_gao_shift_dr_capture_dr),
    .update_dr_i(gvio_gao_update_dr),
    .tdo_select(tdo_select)
);

gw_gvio_top_0  u_gvio0_top(
    .control(gvio_control0[9:0]),
    .probe_in0(out),
    .probe_in1(out2),
    .probe_out0(in0_gvio),
    .clk_i(clk)
);

gw_con_top  u_icon_top(
    .tck_i(gvio_gao_jtag_tck),
    .tdi_i(gvio_gao_jtag_tdi),
    .tdo_o(gao_tdo_er1),
    .rst_i(gvio_gao_jtag_reset),
    .control0(gao_control0[9:0]),
    .enable_i(gvio_gao_enable_er1),
    .shift_dr_capture_dr_i(gvio_gao_shift_dr_capture_dr),
    .update_dr_i(gvio_gao_update_dr)
);

ao_top_0  u_la0_top(
    .control(gao_control0[9:0]),
    .trig0_i(out2),
    .data_i({out,out2,in}),
    .clk_i(clk)
);

endmodule
