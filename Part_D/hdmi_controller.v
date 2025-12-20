`include "tmds_encoder.v"
`include "tmds_serializer.v"
`include "TCD.v"
`include "mmcm.v"

module hdmi_controller(
    input clk,
    input rst,
    output [2:0] hdmi_tx_p,
    output [2:0] hdmi_tx_n,
    output hdmi_clk_p,
    output hdmi_clk_n);

    wire clk25, clk125, activedraw, hsync, vsync;
    wire [2:0]rgb, tmds_signal;
    wire [9:0]tmds_10b[0:2];

    mmcm mmcm(clk25, clk125, clk, rst);
    timing_and_color_driver tcd(clk25, rst, activedraw, hsync, vsync, rgb);

    tmds_encoder tmds_red(
        .clk(clk25), 
        .rst(rst), 
        .data_in({8{rgb[0]}}),
        .control_in(2'b0),
        .ve_in(activedraw), 
        .q_out(tmds_10b[2])
    );

    tmds_encoder tmds_green(
        .clk(clk25), 
        .rst(rst), 
        .data_in({8{rgb[1]}}), 
        .control_in(2'b0),
        .ve_in(activedraw), 
        .q_out(tmds_10b[1])
    );

    tmds_encoder tmds_blue(
        .clk(clk25), 
        .rst(rst), 
        .data_in({8{rgb[2]}}), 
        .control_in({vsync, hsync}), 
        .ve_in(activedraw), 
        .q_out(tmds_10b[0])
    );

    tmds_serializer red_ser(
        .clk_pixel_in(clk25), 
        .clk_5x_in(clk125), 
        .rst_in(rst), 
        .tmds_in(tmds_10b[2]),
        .tmds_out(tmds_signal[2]) 
    );

    tmds_serializer green_ser(
        .clk_pixel_in(clk25),
        .clk_5x_in(clk125), 
        .rst_in(rst), 
        .tmds_in(tmds_10b[1]),
        .tmds_out(tmds_signal[1])
    );

    tmds_serializer blue_ser(
        .clk_pixel_in(clk25), 
        .clk_5x_in(clk125), 
        .rst_in(rst), 
        .tmds_in(tmds_10b[0]),
        .tmds_out(tmds_signal[0])
    );

    OBUFDS OBUFDS_blue (.I(tmds_signal[0]), .O(hdmi_tx_p[0]), .OB(hdmi_tx_n[0]));
    OBUFDS OBUFDS_green(.I(tmds_signal[1]), .O(hdmi_tx_p[1]), .OB(hdmi_tx_n[1]));
    OBUFDS OBUFDS_red (.I(tmds_signal[2]), .O(hdmi_tx_p[2]), .OB(hdmi_tx_n[2]));
    OBUFDS OBUFDS_clock(.I(clk25), .O(hdmi_clk_p), .OB(hdmi_clk_n));
endmodule