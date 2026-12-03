module top (
    input  wire clk,
    output wire wsx0,
    input wire gaoclk
);

    localparam [24:0] ONE_SEC = 25'd27_000_000;

    reg         enable     = 1'b0;
    reg  [23:0] ws_dat24   = 24'd0;
    wire        ws_dat1    = ws_dat24[23];
    wire        shift;

    reg         shift_q    = 1'b0;
    wire        shift_rise = shift & ~shift_q;

    // 1-second power-on settle timer
    reg  [24:0] boot_cnt   = 25'd0;
    reg         boot_done  = 1'b0;

    // Repeating 1-second sequence timer + 10-cycle setup + 20-cycle enable pulse
    reg  [24:0] rDiv       = 25'd0;
    reg  [3:0]  dly_cnt    = 4'd0;
    reg         dly_active = 1'b0;
    reg  [4:0]  ena_cnt    = 5'd0;
    reg         ena_active = 1'b0;

    // 24-step rainbow color index (0..23)
    reg  [4:0]  hue_idx    = 5'd0;
    reg  [23:0] rainbow_grb;

    // GRB format: {Green[7:0], Red[7:0], Blue[7:0]} at ~75% of previous brightness
    always @(*) begin
        case (hue_idx)
            5'd0:    rainbow_grb = 24'h00_F2_00; // Red
            5'd1:    rainbow_grb = 24'h3D_F2_00; // Red-Orange
            5'd2:    rainbow_grb = 24'h79_F2_00; // Orange
            5'd3:    rainbow_grb = 24'hB6_F2_00; // Amber-Orange
            5'd4:    rainbow_grb = 24'hF2_F2_00; // Yellow
            5'd5:    rainbow_grb = 24'hF2_B6_00; // Yellow-Green
            5'd6:    rainbow_grb = 24'hF2_79_00; // Chartreuse
            5'd7:    rainbow_grb = 24'hF2_3D_00; // Lime
            5'd8:    rainbow_grb = 24'hF2_00_00; // Green
            5'd9:    rainbow_grb = 24'hF2_00_3D; // Spring Green
            5'd10:   rainbow_grb = 24'hF2_00_79; // Teal
            5'd11:   rainbow_grb = 24'hF2_00_B6; // Aqua
            5'd12:   rainbow_grb = 24'hF2_00_F2; // Cyan
            5'd13:   rainbow_grb = 24'hB6_00_F2; // Sky Blue
            5'd14:   rainbow_grb = 24'h79_00_F2; // Cerulean
            5'd15:   rainbow_grb = 24'h3D_00_F2; // Azure
            5'd16:   rainbow_grb = 24'h00_00_F2; // Blue
            5'd17:   rainbow_grb = 24'h00_3D_F2; // Indigo-Blue
            5'd18:   rainbow_grb = 24'h00_79_F2; // Indigo
            5'd19:   rainbow_grb = 24'h00_B6_F2; // Violet
            5'd20:   rainbow_grb = 24'h00_F2_F2; // Magenta
            5'd21:   rainbow_grb = 24'h00_F2_B6; // Hot Pink
            5'd22:   rainbow_grb = 24'h00_F2_79; // Rose
            5'd23:   rainbow_grb = 24'h00_F2_3D; // Crimson
            default: rainbow_grb = 24'h00_F2_00;
        endcase
    end

    always @(posedge clk) begin
        shift_q <= shift;

        if (!boot_done) begin
            enable <= 1'b0;
            if (boot_cnt == (ONE_SEC - 25'd1)) begin
                boot_cnt  <= 25'd0;
                boot_done <= 1'b1;
                rDiv      <= 25'd0;
            end else begin
                boot_cnt <= boot_cnt + 25'd1;
            end
        end else begin
            // Every 1 second: latch next rainbow color, wait 10 cycles, pulse enable for 20 cycles
            if (rDiv == (ONE_SEC - 25'd1)) begin
                rDiv       <= 25'd0;
                ws_dat24   <= rainbow_grb;
                enable     <= 1'b0;
                dly_cnt    <= 4'd0;
                dly_active <= 1'b1;
                ena_cnt    <= 5'd0;
                ena_active <= 1'b0;

                if (hue_idx == 5'd23)
                    hue_idx <= 5'd0;
                else
                    hue_idx <= hue_idx + 5'd1;
            end else begin
                rDiv <= rDiv + 25'd1;

                // 10-cycle delay after data latch
                if (dly_active) begin
                    if (dly_cnt == 4'd9) begin
                        dly_active <= 1'b0;
                        dly_cnt    <= 4'd0;
                        enable     <= 1'b1;
                        ena_active <= 1'b1;
                        ena_cnt    <= 5'd1;
                    end else begin
                        dly_cnt <= dly_cnt + 4'd1;
                    end
                end

                // 20-cycle enable pulse, then back to 0
                if (ena_active) begin
                    if (ena_cnt == 5'd20) begin
                        enable     <= 1'b0;
                        ena_active <= 1'b0;
                        ena_cnt    <= 5'd0;
                    end else begin
                        ena_cnt <= ena_cnt + 5'd1;
                    end
                end

                // Shift once on each rising edge of shift
                if (shift_rise) begin
                    ws_dat24 <= {ws_dat24[22:0], 1'b0};
                end
            end
        end
    end

    ws2812_ct controller1 (
        .clk_27m (clk),
        .d_in    (ws_dat1),
        .ena     (enable),
        .d_out   (wsx0),
        .shift   (shift),
        .eos     ()
    );

endmodule