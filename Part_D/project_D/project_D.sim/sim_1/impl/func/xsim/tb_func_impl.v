// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.3 (win64) Build 2405991 Thu Dec  6 23:38:27 MST 2018
// Date        : Fri Dec 19 17:01:52 2025
// Host        : Dimitris running 64-bit major release  (build 9200)
// Command     : write_verilog -mode funcsim -nolib -force -file
//               C:/Users/dimit/Documents/GitHub/Digital-circuits-Lab3/Part_D/project_D/project_D.sim/sim_1/impl/func/xsim/tb_func_impl.v
// Design      : hdmi_controller
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7s50csga324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* ECO_CHECKSUM = "a2cb92a7" *) (* POWER_OPT_BRAM_CDC = "0" *) (* POWER_OPT_BRAM_SR_ADDR = "3" *) 
(* POWER_OPT_LOOPED_NET_PERCENTAGE = "0" *) 
(* NotValidForBitStream *)
module hdmi_controller
   (clk,
    rst,
    hdmi_tx_p,
    hdmi_tx_n,
    hdmi_clk_p,
    hdmi_clk_n);
  input clk;
  input rst;
  output [2:0]hdmi_tx_p;
  output [2:0]hdmi_tx_n;
  output hdmi_clk_p;
  output hdmi_clk_n;

  wire RST0;
  wire clk;
  wire clk125;
  wire clk25;
  wire clk25_BUFG;
  wire clk_IBUF;
  wire hdmi_clk_n;
  wire hdmi_clk_p;
  wire [2:0]hdmi_tx_n;
  wire [2:0]hdmi_tx_p;
  wire [2:0]rgb;
  wire rst;
  wire rst_IBUF;
  wire [4:4]tally;
  wire tcd_n_0;
  wire tcd_n_1;
  wire tcd_n_10;
  wire tcd_n_11;
  wire tcd_n_12;
  wire tcd_n_13;
  wire tcd_n_14;
  wire tcd_n_15;
  wire tcd_n_2;
  wire tcd_n_3;
  wire tcd_n_7;
  wire tcd_n_8;
  wire tcd_n_9;
  wire [9:0]\tmds_10b[0] ;
  wire [9:0]\tmds_10b[1] ;
  wire [9:0]\tmds_10b[2] ;
  wire tmds_blue_n_0;
  wire tmds_green_n_0;
  wire tmds_signal_0;
  wire tmds_signal_1;
  wire tmds_signal_2;

  (* BOX_TYPE = "PRIMITIVE" *) 
  (* CAPACITANCE = "DONT_CARE" *) 
  (* XILINX_LEGACY_PRIM = "OBUFDS" *) 
  OBUFDS #(
    .IOSTANDARD("DEFAULT")) 
    OBUFDS_blue
       (.I(tmds_signal_0),
        .O(hdmi_tx_p[0]),
        .OB(hdmi_tx_n[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* CAPACITANCE = "DONT_CARE" *) 
  (* XILINX_LEGACY_PRIM = "OBUFDS" *) 
  OBUFDS #(
    .IOSTANDARD("DEFAULT")) 
    OBUFDS_clock
       (.I(clk25_BUFG),
        .O(hdmi_clk_p),
        .OB(hdmi_clk_n));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* CAPACITANCE = "DONT_CARE" *) 
  (* XILINX_LEGACY_PRIM = "OBUFDS" *) 
  OBUFDS #(
    .IOSTANDARD("DEFAULT")) 
    OBUFDS_green
       (.I(tmds_signal_1),
        .O(hdmi_tx_p[1]),
        .OB(hdmi_tx_n[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* CAPACITANCE = "DONT_CARE" *) 
  (* XILINX_LEGACY_PRIM = "OBUFDS" *) 
  OBUFDS #(
    .IOSTANDARD("DEFAULT")) 
    OBUFDS_red
       (.I(tmds_signal_2),
        .O(hdmi_tx_p[2]),
        .OB(hdmi_tx_n[2]));
  tmds_serializer blue_ser
       (.CLK(clk25_BUFG),
        .Q({\tmds_10b[0] [9:8],\tmds_10b[0] [2],\tmds_10b[0] [0]}),
        .RST0(RST0),
        .clk125(clk125),
        .tmds_signal_0(tmds_signal_0));
  (* SPLIT_LOADS_ON_BUFG *) 
  BUFG clk25_BUFG_inst
       (.I(clk25),
        .O(clk25_BUFG));
  IBUF clk_IBUF_inst
       (.I(clk),
        .O(clk_IBUF));
  tmds_serializer_0 green_ser
       (.CLK(clk25_BUFG),
        .Q({\tmds_10b[1] [9:8],\tmds_10b[1] [2],\tmds_10b[1] [0]}),
        .RST0(RST0),
        .clk125(clk125),
        .tmds_signal_1(tmds_signal_1));
  mmcm mmcm
       (.AR(rst_IBUF),
        .clk125(clk125),
        .clk25(clk25),
        .clk_IBUF(clk_IBUF));
  tmds_serializer_1 red_ser
       (.AR(rst_IBUF),
        .CLK(clk25_BUFG),
        .Q({\tmds_10b[2] [9:8],\tmds_10b[2] [2],\tmds_10b[2] [0]}),
        .RST0(RST0),
        .clk125(clk125),
        .tmds_signal_2(tmds_signal_2));
  IBUF rst_IBUF_inst
       (.I(rst),
        .O(rst_IBUF));
  timing_and_color_driver tcd
       (.AR(rst_IBUF),
        .CLK(clk25_BUFG),
        .D({tcd_n_0,tcd_n_1,tcd_n_2,tcd_n_3}),
        .\FSM_sequential_state_reg[0]_0 (tcd_n_15),
        .Q(tmds_blue_n_0),
        .\q_out_reg[9] (tmds_green_n_0),
        .\q_out_reg[9]_0 (tally),
        .rgb(rgb),
        .\tally_reg[4] ({tcd_n_7,tcd_n_8,tcd_n_9,tcd_n_10}),
        .\tally_reg[4]_0 ({tcd_n_11,tcd_n_12,tcd_n_13,tcd_n_14}));
  tmds_encoder tmds_blue
       (.AR(rst_IBUF),
        .CLK(clk25_BUFG),
        .D({tcd_n_0,tcd_n_1,tcd_n_2,tcd_n_3}),
        .Q(tmds_blue_n_0),
        .\q_out_reg[9]_0 ({\tmds_10b[0] [9:8],\tmds_10b[0] [2],\tmds_10b[0] [0]}),
        .rgb(rgb[2]),
        .\tally_reg[3]_0 (tcd_n_15));
  tmds_encoder_2 tmds_green
       (.AR(rst_IBUF),
        .CLK(clk25_BUFG),
        .D({tcd_n_7,tcd_n_8,tcd_n_9,tcd_n_10}),
        .Q(tmds_green_n_0),
        .\q_out_reg[9]_0 ({\tmds_10b[1] [9:8],\tmds_10b[1] [2],\tmds_10b[1] [0]}),
        .rgb(rgb[1]),
        .\tally_reg[3]_0 (tcd_n_15));
  tmds_encoder_3 tmds_red
       (.AR(rst_IBUF),
        .CLK(clk25_BUFG),
        .D({tcd_n_11,tcd_n_12,tcd_n_13,tcd_n_14}),
        .Q(tally),
        .\q_out_reg[9]_0 ({\tmds_10b[2] [9:8],\tmds_10b[2] [2],\tmds_10b[2] [0]}),
        .rgb(rgb[0]),
        .\tally_reg[3]_0 (tcd_n_15));
endmodule

module mmcm
   (clk25,
    clk125,
    clk_IBUF,
    AR);
  output clk25;
  output clk125;
  input clk_IBUF;
  input [0:0]AR;

  wire [0:0]AR;
  wire clk0;
  wire clk0_BUFG;
  wire clk1;
  wire clk125;
  wire clk1_BUFG;
  wire clk25;
  wire clk_IBUF;
  wire fb;
  wire locked;
  wire NLW_MMCME_CLKFBOUTB_UNCONNECTED;
  wire NLW_MMCME_CLKFBSTOPPED_UNCONNECTED;
  wire NLW_MMCME_CLKINSTOPPED_UNCONNECTED;
  wire NLW_MMCME_CLKOUT0B_UNCONNECTED;
  wire NLW_MMCME_CLKOUT1B_UNCONNECTED;
  wire NLW_MMCME_CLKOUT2_UNCONNECTED;
  wire NLW_MMCME_CLKOUT2B_UNCONNECTED;
  wire NLW_MMCME_CLKOUT3_UNCONNECTED;
  wire NLW_MMCME_CLKOUT3B_UNCONNECTED;
  wire NLW_MMCME_CLKOUT4_UNCONNECTED;
  wire NLW_MMCME_CLKOUT5_UNCONNECTED;
  wire NLW_MMCME_CLKOUT6_UNCONNECTED;
  wire NLW_MMCME_DRDY_UNCONNECTED;
  wire NLW_MMCME_PSDONE_UNCONNECTED;
  wire [15:0]NLW_MMCME_DO_UNCONNECTED;

  (* BOX_TYPE = "PRIMITIVE" *) 
  (* OPT_MODIFIED = "BUFG_OPT POST_PROCESS_NETLIST " *) 
  (* XILINX_LEGACY_PRIM = "MMCME2_BASE" *) 
  MMCME2_ADV #(
    .BANDWIDTH("OPTIMIZED"),
    .CLKFBOUT_MULT_F(35.250000),
    .CLKFBOUT_PHASE(0.000000),
    .CLKFBOUT_USE_FINE_PS("FALSE"),
    .CLKIN1_PERIOD(10.000000),
    .CLKIN2_PERIOD(10.000000),
    .CLKOUT0_DIVIDE_F(35.000000),
    .CLKOUT0_DUTY_CYCLE(0.500000),
    .CLKOUT0_PHASE(0.000000),
    .CLKOUT0_USE_FINE_PS("FALSE"),
    .CLKOUT1_DIVIDE(7),
    .CLKOUT1_DUTY_CYCLE(0.500000),
    .CLKOUT1_PHASE(0.000000),
    .CLKOUT1_USE_FINE_PS("FALSE"),
    .CLKOUT2_DIVIDE(1),
    .CLKOUT2_DUTY_CYCLE(0.500000),
    .CLKOUT2_PHASE(0.000000),
    .CLKOUT2_USE_FINE_PS("FALSE"),
    .CLKOUT3_DIVIDE(1),
    .CLKOUT3_DUTY_CYCLE(0.500000),
    .CLKOUT3_PHASE(0.000000),
    .CLKOUT3_USE_FINE_PS("FALSE"),
    .CLKOUT4_CASCADE("FALSE"),
    .CLKOUT4_DIVIDE(1),
    .CLKOUT4_DUTY_CYCLE(0.500000),
    .CLKOUT4_PHASE(0.000000),
    .CLKOUT4_USE_FINE_PS("FALSE"),
    .CLKOUT5_DIVIDE(1),
    .CLKOUT5_DUTY_CYCLE(0.500000),
    .CLKOUT5_PHASE(0.000000),
    .CLKOUT5_USE_FINE_PS("FALSE"),
    .CLKOUT6_DIVIDE(1),
    .CLKOUT6_DUTY_CYCLE(0.500000),
    .CLKOUT6_PHASE(0.000000),
    .CLKOUT6_USE_FINE_PS("FALSE"),
    .COMPENSATION("INTERNAL"),
    .DIVCLK_DIVIDE(4),
    .REF_JITTER1(0.000000),
    .REF_JITTER2(0.010000),
    .SS_EN("FALSE"),
    .SS_MODE("CENTER_HIGH"),
    .SS_MOD_PERIOD(10000),
    .STARTUP_WAIT("FALSE")) 
    MMCME
       (.CLKFBIN(fb),
        .CLKFBOUT(fb),
        .CLKFBOUTB(NLW_MMCME_CLKFBOUTB_UNCONNECTED),
        .CLKFBSTOPPED(NLW_MMCME_CLKFBSTOPPED_UNCONNECTED),
        .CLKIN1(clk_IBUF),
        .CLKIN2(1'b0),
        .CLKINSEL(1'b1),
        .CLKINSTOPPED(NLW_MMCME_CLKINSTOPPED_UNCONNECTED),
        .CLKOUT0(clk0),
        .CLKOUT0B(NLW_MMCME_CLKOUT0B_UNCONNECTED),
        .CLKOUT1(clk1),
        .CLKOUT1B(NLW_MMCME_CLKOUT1B_UNCONNECTED),
        .CLKOUT2(NLW_MMCME_CLKOUT2_UNCONNECTED),
        .CLKOUT2B(NLW_MMCME_CLKOUT2B_UNCONNECTED),
        .CLKOUT3(NLW_MMCME_CLKOUT3_UNCONNECTED),
        .CLKOUT3B(NLW_MMCME_CLKOUT3B_UNCONNECTED),
        .CLKOUT4(NLW_MMCME_CLKOUT4_UNCONNECTED),
        .CLKOUT5(NLW_MMCME_CLKOUT5_UNCONNECTED),
        .CLKOUT6(NLW_MMCME_CLKOUT6_UNCONNECTED),
        .DADDR({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DCLK(1'b0),
        .DEN(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DO(NLW_MMCME_DO_UNCONNECTED[15:0]),
        .DRDY(NLW_MMCME_DRDY_UNCONNECTED),
        .DWE(1'b0),
        .LOCKED(locked),
        .PSCLK(1'b0),
        .PSDONE(NLW_MMCME_PSDONE_UNCONNECTED),
        .PSEN(1'b0),
        .PSINCDEC(1'b0),
        .PWRDWN(1'b0),
        .RST(AR));
  (* LOPT_BUFG_CLOCK *) 
  (* OPT_MODIFIED = "BUFG_OPT POST_PROCESS_NETLIST " *) 
  BUFG clk0_BUFG_inst
       (.I(clk0),
        .O(clk0_BUFG));
  (* LOPT_BUFG_CLOCK *) 
  (* OPT_MODIFIED = "BUFG_OPT POST_PROCESS_NETLIST " *) 
  BUFG clk1_BUFG_inst
       (.I(clk1),
        .O(clk1_BUFG));
  LUT2 #(
    .INIT(4'h8)) 
    clk25_BUFG_inst_i_1
       (.I0(locked),
        .I1(clk0_BUFG),
        .O(clk25));
  LUT2 #(
    .INIT(4'h8)) 
    primary_i_1
       (.I0(locked),
        .I1(clk1_BUFG),
        .O(clk125));
endmodule

module timing_and_color_driver
   (D,
    rgb,
    \tally_reg[4] ,
    \tally_reg[4]_0 ,
    \FSM_sequential_state_reg[0]_0 ,
    Q,
    \q_out_reg[9] ,
    \q_out_reg[9]_0 ,
    CLK,
    AR);
  output [3:0]D;
  output [2:0]rgb;
  output [3:0]\tally_reg[4] ;
  output [3:0]\tally_reg[4]_0 ;
  output \FSM_sequential_state_reg[0]_0 ;
  input [0:0]Q;
  input [0:0]\q_out_reg[9] ;
  input [0:0]\q_out_reg[9]_0 ;
  input CLK;
  input [0:0]AR;

  wire [0:0]AR;
  wire CLK;
  wire [3:0]D;
  wire \FSM_sequential_state[0]_i_1_n_0 ;
  wire \FSM_sequential_state[0]_i_3_n_0 ;
  wire \FSM_sequential_state[1]_i_10_n_0 ;
  wire \FSM_sequential_state[1]_i_11_n_0 ;
  wire \FSM_sequential_state[1]_i_12_n_0 ;
  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_2_n_0 ;
  wire \FSM_sequential_state[1]_i_3_n_0 ;
  wire \FSM_sequential_state[1]_i_4_n_0 ;
  wire \FSM_sequential_state[1]_i_5_n_0 ;
  wire \FSM_sequential_state[1]_i_6_n_0 ;
  wire \FSM_sequential_state[1]_i_7_n_0 ;
  wire \FSM_sequential_state[1]_i_8_n_0 ;
  wire \FSM_sequential_state[1]_i_9_n_0 ;
  wire \FSM_sequential_state[2]_i_10_n_0 ;
  wire \FSM_sequential_state[2]_i_11_n_0 ;
  wire \FSM_sequential_state[2]_i_12_n_0 ;
  wire \FSM_sequential_state[2]_i_1_n_0 ;
  wire \FSM_sequential_state[2]_i_3_n_0 ;
  wire \FSM_sequential_state[2]_i_4_n_0 ;
  wire \FSM_sequential_state[2]_i_5_n_0 ;
  wire \FSM_sequential_state[2]_i_6_n_0 ;
  wire \FSM_sequential_state[2]_i_7_n_0 ;
  wire \FSM_sequential_state[2]_i_8_n_0 ;
  wire \FSM_sequential_state[2]_i_9_n_0 ;
  wire \FSM_sequential_state_reg[0]_0 ;
  wire [0:0]Q;
  wire [13:1]address_m0;
  wire address_m0_carry__0_n_0;
  wire address_m0_carry__1_n_0;
  wire address_m0_carry_n_0;
  wire \address_m[0]_i_1_n_0 ;
  wire \address_m[10]_i_1_n_0 ;
  wire \address_m[11]_i_1_n_0 ;
  wire \address_m[12]_i_1_n_0 ;
  wire \address_m[13]_i_1_n_0 ;
  wire \address_m[13]_i_2_n_0 ;
  wire \address_m[13]_i_3_n_0 ;
  wire \address_m[13]_i_4_n_0 ;
  wire \address_m[1]_i_1_n_0 ;
  wire \address_m[2]_i_1_n_0 ;
  wire \address_m[3]_i_1_n_0 ;
  wire \address_m[4]_i_1_n_0 ;
  wire \address_m[5]_i_1_n_0 ;
  wire \address_m[6]_i_1_n_0 ;
  wire \address_m[7]_i_1_n_0 ;
  wire \address_m[8]_i_1_n_0 ;
  wire \address_m[9]_i_1_n_0 ;
  wire \address_m_reg_n_0_[0] ;
  wire \address_m_reg_n_0_[10] ;
  wire \address_m_reg_n_0_[11] ;
  wire \address_m_reg_n_0_[12] ;
  wire \address_m_reg_n_0_[13] ;
  wire \address_m_reg_n_0_[1] ;
  wire \address_m_reg_n_0_[2] ;
  wire \address_m_reg_n_0_[3] ;
  wire \address_m_reg_n_0_[4] ;
  wire \address_m_reg_n_0_[5] ;
  wire \address_m_reg_n_0_[6] ;
  wire \address_m_reg_n_0_[7] ;
  wire \address_m_reg_n_0_[8] ;
  wire \address_m_reg_n_0_[9] ;
  wire \h_scale[0]_i_1_n_0 ;
  wire \h_scale[1]_i_1_n_0 ;
  wire \h_scale[1]_i_2_n_0 ;
  wire \h_scale[1]_i_3_n_0 ;
  wire \h_scale[1]_i_4_n_0 ;
  wire \h_scale[2]_i_1_n_0 ;
  wire \h_scale[2]_i_3_n_0 ;
  wire \h_scale[2]_i_4_n_0 ;
  wire \h_scale[2]_i_5_n_0 ;
  wire \h_scale_reg_n_0_[0] ;
  wire \h_scale_reg_n_0_[1] ;
  wire \h_scale_reg_n_0_[2] ;
  wire \hcounter[0]_i_1_n_0 ;
  wire \hcounter[1]_i_1_n_0 ;
  wire \hcounter[2]_i_1_n_0 ;
  wire \hcounter[3]_i_1_n_0 ;
  wire \hcounter[4]_i_1_n_0 ;
  wire \hcounter[5]_i_1_n_0 ;
  wire \hcounter[5]_i_2_n_0 ;
  wire \hcounter[5]_i_3_n_0 ;
  wire \hcounter[5]_i_4_n_0 ;
  wire \hcounter[5]_i_5_n_0 ;
  wire \hcounter[5]_i_6_n_0 ;
  wire \hcounter[6]_i_1_n_0 ;
  wire \hcounter[7]_i_1_n_0 ;
  wire \hcounter[7]_i_2_n_0 ;
  wire \hcounter[8]_i_1_n_0 ;
  wire \hcounter[8]_i_2_n_0 ;
  wire \hcounter[9]_i_1_n_0 ;
  wire \hcounter[9]_i_2_n_0 ;
  wire \hcounter_reg_n_0_[0] ;
  wire \hcounter_reg_n_0_[1] ;
  wire \hcounter_reg_n_0_[2] ;
  wire \hcounter_reg_n_0_[3] ;
  wire \hcounter_reg_n_0_[4] ;
  wire \hcounter_reg_n_0_[5] ;
  wire \hcounter_reg_n_0_[6] ;
  wire \hcounter_reg_n_0_[7] ;
  wire \hcounter_reg_n_0_[8] ;
  wire \hcounter_reg_n_0_[9] ;
  wire [2:0]next_state__0;
  wire [9:0]p_0_in;
  wire [0:0]\q_out_reg[9] ;
  wire [0:0]\q_out_reg[9]_0 ;
  wire [2:0]rgb;
  wire [13:0]row_start;
  wire \row_start[0]_i_1_n_0 ;
  wire \row_start[10]_i_1_n_0 ;
  wire \row_start[11]_i_1_n_0 ;
  wire \row_start[12]_i_1_n_0 ;
  wire \row_start[13]_i_1_n_0 ;
  wire \row_start[1]_i_1_n_0 ;
  wire \row_start[2]_i_1_n_0 ;
  wire \row_start[3]_i_1_n_0 ;
  wire \row_start[4]_i_1_n_0 ;
  wire \row_start[5]_i_1_n_0 ;
  wire \row_start[6]_i_1_n_0 ;
  wire \row_start[7]_i_1_n_0 ;
  wire \row_start[8]_i_1_n_0 ;
  wire \row_start[9]_i_1_n_0 ;
  wire [2:0]state;
  wire [3:0]\tally_reg[4] ;
  wire [3:0]\tally_reg[4]_0 ;
  wire \v_scale[0]_i_1_n_0 ;
  wire \v_scale[1]_i_1_n_0 ;
  wire \v_scale[2]_i_1_n_0 ;
  wire \v_scale[2]_i_2_n_0 ;
  wire \v_scale_reg_n_0_[0] ;
  wire \v_scale_reg_n_0_[1] ;
  wire \v_scale_reg_n_0_[2] ;
  wire \vcounter[4]_i_1_n_0 ;
  wire \vcounter[9]_i_1_n_0 ;
  wire \vcounter[9]_i_3_n_0 ;
  wire [9:0]vcounter_reg__0;
  wire [2:0]NLW_address_m0_carry_CO_UNCONNECTED;
  wire [2:0]NLW_address_m0_carry__0_CO_UNCONNECTED;
  wire [2:0]NLW_address_m0_carry__1_CO_UNCONNECTED;
  wire [3:0]NLW_address_m0_carry__2_CO_UNCONNECTED;
  wire [3:1]NLW_address_m0_carry__2_O_UNCONNECTED;

  LUT6 #(
    .INIT(64'hAAAABBABAAAA88A8)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(next_state__0[0]),
        .I1(\FSM_sequential_state[1]_i_4_n_0 ),
        .I2(\FSM_sequential_state[0]_i_3_n_0 ),
        .I3(\FSM_sequential_state[2]_i_4_n_0 ),
        .I4(\FSM_sequential_state[2]_i_5_n_0 ),
        .I5(state[0]),
        .O(\FSM_sequential_state[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h000F257F)) 
    \FSM_sequential_state[0]_i_2 
       (.I0(state[1]),
        .I1(\FSM_sequential_state[1]_i_6_n_0 ),
        .I2(state[0]),
        .I3(\FSM_sequential_state[2]_i_6_n_0 ),
        .I4(state[2]),
        .O(next_state__0[0]));
  LUT2 #(
    .INIT(4'h1)) 
    \FSM_sequential_state[0]_i_3 
       (.I0(state[2]),
        .I1(state[1]),
        .O(\FSM_sequential_state[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h2222222F22222220)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(\FSM_sequential_state[1]_i_2_n_0 ),
        .I1(\FSM_sequential_state[1]_i_3_n_0 ),
        .I2(\FSM_sequential_state[1]_i_4_n_0 ),
        .I3(\FSM_sequential_state[1]_i_5_n_0 ),
        .I4(\FSM_sequential_state[2]_i_5_n_0 ),
        .I5(state[1]),
        .O(\FSM_sequential_state[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEFFF)) 
    \FSM_sequential_state[1]_i_10 
       (.I0(\hcounter_reg_n_0_[4] ),
        .I1(\hcounter_reg_n_0_[8] ),
        .I2(\hcounter_reg_n_0_[5] ),
        .I3(\hcounter_reg_n_0_[6] ),
        .O(\FSM_sequential_state[1]_i_10_n_0 ));
  LUT3 #(
    .INIT(8'h7F)) 
    \FSM_sequential_state[1]_i_11 
       (.I0(vcounter_reg__0[8]),
        .I1(vcounter_reg__0[7]),
        .I2(vcounter_reg__0[6]),
        .O(\FSM_sequential_state[1]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \FSM_sequential_state[1]_i_12 
       (.I0(vcounter_reg__0[4]),
        .I1(vcounter_reg__0[0]),
        .I2(vcounter_reg__0[1]),
        .I3(vcounter_reg__0[2]),
        .I4(vcounter_reg__0[3]),
        .O(\FSM_sequential_state[1]_i_12_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFF377)) 
    \FSM_sequential_state[1]_i_2 
       (.I0(\FSM_sequential_state[2]_i_6_n_0 ),
        .I1(state[1]),
        .I2(\FSM_sequential_state[1]_i_6_n_0 ),
        .I3(state[0]),
        .I4(state[2]),
        .O(\FSM_sequential_state[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCCFF0000CCFF7F33)) 
    \FSM_sequential_state[1]_i_3 
       (.I0(\vcounter[9]_i_1_n_0 ),
        .I1(state[0]),
        .I2(\FSM_sequential_state[1]_i_7_n_0 ),
        .I3(\FSM_sequential_state[2]_i_6_n_0 ),
        .I4(state[2]),
        .I5(state[1]),
        .O(\FSM_sequential_state[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000055757777)) 
    \FSM_sequential_state[1]_i_4 
       (.I0(\FSM_sequential_state[2]_i_8_n_0 ),
        .I1(state[0]),
        .I2(\FSM_sequential_state[2]_i_7_n_0 ),
        .I3(vcounter_reg__0[1]),
        .I4(\hcounter[5]_i_3_n_0 ),
        .I5(\FSM_sequential_state[1]_i_8_n_0 ),
        .O(\FSM_sequential_state[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h1000101011111111)) 
    \FSM_sequential_state[1]_i_5 
       (.I0(state[1]),
        .I1(state[2]),
        .I2(state[0]),
        .I3(\vcounter[9]_i_1_n_0 ),
        .I4(\FSM_sequential_state[2]_i_6_n_0 ),
        .I5(\FSM_sequential_state[1]_i_9_n_0 ),
        .O(\FSM_sequential_state[1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h1111111100000100)) 
    \FSM_sequential_state[1]_i_6 
       (.I0(\FSM_sequential_state[1]_i_10_n_0 ),
        .I1(\FSM_sequential_state[2]_i_10_n_0 ),
        .I2(\FSM_sequential_state[1]_i_11_n_0 ),
        .I3(vcounter_reg__0[5]),
        .I4(\FSM_sequential_state[1]_i_12_n_0 ),
        .I5(vcounter_reg__0[9]),
        .O(\FSM_sequential_state[1]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h20000000)) 
    \FSM_sequential_state[1]_i_7 
       (.I0(\FSM_sequential_state[2]_i_12_n_0 ),
        .I1(vcounter_reg__0[5]),
        .I2(vcounter_reg__0[4]),
        .I3(vcounter_reg__0[1]),
        .I4(vcounter_reg__0[2]),
        .O(\FSM_sequential_state[1]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \FSM_sequential_state[1]_i_8 
       (.I0(state[2]),
        .I1(state[1]),
        .O(\FSM_sequential_state[1]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFF7F)) 
    \FSM_sequential_state[1]_i_9 
       (.I0(\hcounter_reg_n_0_[6] ),
        .I1(\hcounter_reg_n_0_[5] ),
        .I2(\hcounter[8]_i_2_n_0 ),
        .I3(\hcounter_reg_n_0_[8] ),
        .I4(state[0]),
        .I5(\FSM_sequential_state[2]_i_9_n_0 ),
        .O(\FSM_sequential_state[1]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAFF80FF8A)) 
    \FSM_sequential_state[2]_i_1 
       (.I0(next_state__0[2]),
        .I1(\FSM_sequential_state[2]_i_3_n_0 ),
        .I2(state[1]),
        .I3(state[2]),
        .I4(\FSM_sequential_state[2]_i_4_n_0 ),
        .I5(\FSM_sequential_state[2]_i_5_n_0 ),
        .O(\FSM_sequential_state[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \FSM_sequential_state[2]_i_10 
       (.I0(\hcounter_reg_n_0_[3] ),
        .I1(\hcounter_reg_n_0_[1] ),
        .I2(\hcounter_reg_n_0_[0] ),
        .I3(\hcounter_reg_n_0_[2] ),
        .I4(\hcounter_reg_n_0_[7] ),
        .I5(\hcounter_reg_n_0_[9] ),
        .O(\FSM_sequential_state[2]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF7FFFFFFFFFFF)) 
    \FSM_sequential_state[2]_i_11 
       (.I0(\hcounter_reg_n_0_[2] ),
        .I1(\hcounter_reg_n_0_[0] ),
        .I2(\hcounter_reg_n_0_[1] ),
        .I3(\hcounter_reg_n_0_[3] ),
        .I4(\hcounter_reg_n_0_[5] ),
        .I5(\hcounter_reg_n_0_[4] ),
        .O(\FSM_sequential_state[2]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h0000000080000000)) 
    \FSM_sequential_state[2]_i_12 
       (.I0(vcounter_reg__0[6]),
        .I1(vcounter_reg__0[7]),
        .I2(vcounter_reg__0[8]),
        .I3(vcounter_reg__0[0]),
        .I4(vcounter_reg__0[3]),
        .I5(vcounter_reg__0[9]),
        .O(\FSM_sequential_state[2]_i_12_n_0 ));
  LUT5 #(
    .INIT(32'hBBBB4000)) 
    \FSM_sequential_state[2]_i_2 
       (.I0(state[0]),
        .I1(\FSM_sequential_state[2]_i_6_n_0 ),
        .I2(\hcounter[5]_i_3_n_0 ),
        .I3(state[1]),
        .I4(state[2]),
        .O(next_state__0[2]));
  LUT5 #(
    .INIT(32'h0075FFFF)) 
    \FSM_sequential_state[2]_i_3 
       (.I0(\hcounter[5]_i_3_n_0 ),
        .I1(vcounter_reg__0[1]),
        .I2(\FSM_sequential_state[2]_i_7_n_0 ),
        .I3(state[0]),
        .I4(\FSM_sequential_state[2]_i_8_n_0 ),
        .O(\FSM_sequential_state[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000FF00EFEFEFEF)) 
    \FSM_sequential_state[2]_i_4 
       (.I0(\FSM_sequential_state[2]_i_9_n_0 ),
        .I1(\hcounter_reg_n_0_[8] ),
        .I2(\hcounter[9]_i_2_n_0 ),
        .I3(\FSM_sequential_state[2]_i_6_n_0 ),
        .I4(\vcounter[9]_i_1_n_0 ),
        .I5(state[0]),
        .O(\FSM_sequential_state[2]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h0080AAAA)) 
    \FSM_sequential_state[2]_i_5 
       (.I0(state[2]),
        .I1(\FSM_sequential_state[2]_i_7_n_0 ),
        .I2(vcounter_reg__0[1]),
        .I3(state[0]),
        .I4(\FSM_sequential_state[2]_i_8_n_0 ),
        .O(\FSM_sequential_state[2]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \FSM_sequential_state[2]_i_6 
       (.I0(\FSM_sequential_state[2]_i_10_n_0 ),
        .I1(\hcounter_reg_n_0_[8] ),
        .I2(\hcounter_reg_n_0_[4] ),
        .I3(\hcounter_reg_n_0_[6] ),
        .I4(\hcounter_reg_n_0_[5] ),
        .O(\FSM_sequential_state[2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h0000040000000000)) 
    \FSM_sequential_state[2]_i_7 
       (.I0(\FSM_sequential_state[2]_i_11_n_0 ),
        .I1(\hcounter[5]_i_2_n_0 ),
        .I2(vcounter_reg__0[4]),
        .I3(vcounter_reg__0[5]),
        .I4(vcounter_reg__0[2]),
        .I5(\FSM_sequential_state[2]_i_12_n_0 ),
        .O(\FSM_sequential_state[2]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFFFDFFFFFFFFFFFE)) 
    \FSM_sequential_state[2]_i_8 
       (.I0(state[0]),
        .I1(\FSM_sequential_state[2]_i_10_n_0 ),
        .I2(\hcounter_reg_n_0_[8] ),
        .I3(\hcounter_reg_n_0_[4] ),
        .I4(\hcounter_reg_n_0_[6] ),
        .I5(\hcounter_reg_n_0_[5] ),
        .O(\FSM_sequential_state[2]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \FSM_sequential_state[2]_i_9 
       (.I0(\hcounter_reg_n_0_[7] ),
        .I1(\hcounter_reg_n_0_[9] ),
        .O(\FSM_sequential_state[2]_i_9_n_0 ));
  (* FSM_ENCODED_STATES = "H_P:001,AD:000,VS:100,HS:011,V_P:010,HS_VS:101" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\FSM_sequential_state[0]_i_1_n_0 ),
        .Q(state[0]));
  (* FSM_ENCODED_STATES = "H_P:001,AD:000,VS:100,HS:011,V_P:010,HS_VS:101" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\FSM_sequential_state[1]_i_1_n_0 ),
        .Q(state[1]));
  (* FSM_ENCODED_STATES = "H_P:001,AD:000,VS:100,HS:011,V_P:010,HS_VS:101" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\FSM_sequential_state[2]_i_1_n_0 ),
        .Q(state[2]));
  (* OPT_MODIFIED = "SWEEP " *) 
  CARRY4 address_m0_carry
       (.CI(1'b0),
        .CO({address_m0_carry_n_0,NLW_address_m0_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(\address_m_reg_n_0_[0] ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(address_m0[4:1]),
        .S({\address_m_reg_n_0_[4] ,\address_m_reg_n_0_[3] ,\address_m_reg_n_0_[2] ,\address_m_reg_n_0_[1] }));
  (* OPT_MODIFIED = "SWEEP " *) 
  CARRY4 address_m0_carry__0
       (.CI(address_m0_carry_n_0),
        .CO({address_m0_carry__0_n_0,NLW_address_m0_carry__0_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(address_m0[8:5]),
        .S({\address_m_reg_n_0_[8] ,\address_m_reg_n_0_[7] ,\address_m_reg_n_0_[6] ,\address_m_reg_n_0_[5] }));
  (* OPT_MODIFIED = "SWEEP " *) 
  CARRY4 address_m0_carry__1
       (.CI(address_m0_carry__0_n_0),
        .CO({address_m0_carry__1_n_0,NLW_address_m0_carry__1_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(address_m0[12:9]),
        .S({\address_m_reg_n_0_[12] ,\address_m_reg_n_0_[11] ,\address_m_reg_n_0_[10] ,\address_m_reg_n_0_[9] }));
  CARRY4 address_m0_carry__2
       (.CI(address_m0_carry__1_n_0),
        .CO(NLW_address_m0_carry__2_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_address_m0_carry__2_O_UNCONNECTED[3:1],address_m0[13]}),
        .S({1'b0,1'b0,1'b0,\address_m_reg_n_0_[13] }));
  LUT5 #(
    .INIT(32'h00AAA808)) 
    \address_m[0]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[0]),
        .I2(\address_m[13]_i_4_n_0 ),
        .I3(\address_m_reg_n_0_[0] ),
        .I4(\FSM_sequential_state_reg[0]_0 ),
        .O(\address_m[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA0000A808A808)) 
    \address_m[10]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[10]),
        .I2(\address_m[13]_i_4_n_0 ),
        .I3(\address_m_reg_n_0_[10] ),
        .I4(address_m0[10]),
        .I5(\FSM_sequential_state_reg[0]_0 ),
        .O(\address_m[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA0000A808A808)) 
    \address_m[11]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[11]),
        .I2(\address_m[13]_i_4_n_0 ),
        .I3(\address_m_reg_n_0_[11] ),
        .I4(address_m0[11]),
        .I5(\FSM_sequential_state_reg[0]_0 ),
        .O(\address_m[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA0000A808A808)) 
    \address_m[12]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[12]),
        .I2(\address_m[13]_i_4_n_0 ),
        .I3(\address_m_reg_n_0_[12] ),
        .I4(address_m0[12]),
        .I5(\FSM_sequential_state_reg[0]_0 ),
        .O(\address_m[12]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF5555D555D555)) 
    \address_m[13]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(\hcounter_reg_n_0_[9] ),
        .I2(\hcounter_reg_n_0_[7] ),
        .I3(\h_scale[1]_i_2_n_0 ),
        .I4(\address_m[13]_i_3_n_0 ),
        .I5(\FSM_sequential_state_reg[0]_0 ),
        .O(\address_m[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA0000A808A808)) 
    \address_m[13]_i_2 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[13]),
        .I2(\address_m[13]_i_4_n_0 ),
        .I3(\address_m_reg_n_0_[13] ),
        .I4(address_m0[13]),
        .I5(\FSM_sequential_state_reg[0]_0 ),
        .O(\address_m[13]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h02)) 
    \address_m[13]_i_3 
       (.I0(\h_scale_reg_n_0_[2] ),
        .I1(\h_scale_reg_n_0_[1] ),
        .I2(\h_scale_reg_n_0_[0] ),
        .O(\address_m[13]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h02)) 
    \address_m[13]_i_4 
       (.I0(\v_scale_reg_n_0_[2] ),
        .I1(\v_scale_reg_n_0_[1] ),
        .I2(\v_scale_reg_n_0_[0] ),
        .O(\address_m[13]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA0000A808A808)) 
    \address_m[1]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[1]),
        .I2(\address_m[13]_i_4_n_0 ),
        .I3(\address_m_reg_n_0_[1] ),
        .I4(address_m0[1]),
        .I5(\FSM_sequential_state_reg[0]_0 ),
        .O(\address_m[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA0000A808A808)) 
    \address_m[2]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[2]),
        .I2(\address_m[13]_i_4_n_0 ),
        .I3(\address_m_reg_n_0_[2] ),
        .I4(address_m0[2]),
        .I5(\FSM_sequential_state_reg[0]_0 ),
        .O(\address_m[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA0000A808A808)) 
    \address_m[3]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[3]),
        .I2(\address_m[13]_i_4_n_0 ),
        .I3(\address_m_reg_n_0_[3] ),
        .I4(address_m0[3]),
        .I5(\FSM_sequential_state_reg[0]_0 ),
        .O(\address_m[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA0000A808A808)) 
    \address_m[4]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[4]),
        .I2(\address_m[13]_i_4_n_0 ),
        .I3(\address_m_reg_n_0_[4] ),
        .I4(address_m0[4]),
        .I5(\FSM_sequential_state_reg[0]_0 ),
        .O(\address_m[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA0000A808A808)) 
    \address_m[5]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[5]),
        .I2(\address_m[13]_i_4_n_0 ),
        .I3(\address_m_reg_n_0_[5] ),
        .I4(address_m0[5]),
        .I5(\FSM_sequential_state_reg[0]_0 ),
        .O(\address_m[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA0000A808A808)) 
    \address_m[6]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[6]),
        .I2(\address_m[13]_i_4_n_0 ),
        .I3(\address_m_reg_n_0_[6] ),
        .I4(address_m0[6]),
        .I5(\FSM_sequential_state_reg[0]_0 ),
        .O(\address_m[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA0000A808A808)) 
    \address_m[7]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[7]),
        .I2(\address_m[13]_i_4_n_0 ),
        .I3(\address_m_reg_n_0_[7] ),
        .I4(address_m0[7]),
        .I5(\FSM_sequential_state_reg[0]_0 ),
        .O(\address_m[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA0000A808A808)) 
    \address_m[8]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[8]),
        .I2(\address_m[13]_i_4_n_0 ),
        .I3(\address_m_reg_n_0_[8] ),
        .I4(address_m0[8]),
        .I5(\FSM_sequential_state_reg[0]_0 ),
        .O(\address_m[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA0000A808A808)) 
    \address_m[9]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[9]),
        .I2(\address_m[13]_i_4_n_0 ),
        .I3(\address_m_reg_n_0_[9] ),
        .I4(address_m0[9]),
        .I5(\FSM_sequential_state_reg[0]_0 ),
        .O(\address_m[9]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \address_m_reg[0] 
       (.C(CLK),
        .CE(\address_m[13]_i_1_n_0 ),
        .CLR(AR),
        .D(\address_m[0]_i_1_n_0 ),
        .Q(\address_m_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \address_m_reg[10] 
       (.C(CLK),
        .CE(\address_m[13]_i_1_n_0 ),
        .CLR(AR),
        .D(\address_m[10]_i_1_n_0 ),
        .Q(\address_m_reg_n_0_[10] ));
  FDCE #(
    .INIT(1'b0)) 
    \address_m_reg[11] 
       (.C(CLK),
        .CE(\address_m[13]_i_1_n_0 ),
        .CLR(AR),
        .D(\address_m[11]_i_1_n_0 ),
        .Q(\address_m_reg_n_0_[11] ));
  FDCE #(
    .INIT(1'b0)) 
    \address_m_reg[12] 
       (.C(CLK),
        .CE(\address_m[13]_i_1_n_0 ),
        .CLR(AR),
        .D(\address_m[12]_i_1_n_0 ),
        .Q(\address_m_reg_n_0_[12] ));
  FDCE #(
    .INIT(1'b0)) 
    \address_m_reg[13] 
       (.C(CLK),
        .CE(\address_m[13]_i_1_n_0 ),
        .CLR(AR),
        .D(\address_m[13]_i_2_n_0 ),
        .Q(\address_m_reg_n_0_[13] ));
  FDCE #(
    .INIT(1'b0)) 
    \address_m_reg[1] 
       (.C(CLK),
        .CE(\address_m[13]_i_1_n_0 ),
        .CLR(AR),
        .D(\address_m[1]_i_1_n_0 ),
        .Q(\address_m_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \address_m_reg[2] 
       (.C(CLK),
        .CE(\address_m[13]_i_1_n_0 ),
        .CLR(AR),
        .D(\address_m[2]_i_1_n_0 ),
        .Q(\address_m_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \address_m_reg[3] 
       (.C(CLK),
        .CE(\address_m[13]_i_1_n_0 ),
        .CLR(AR),
        .D(\address_m[3]_i_1_n_0 ),
        .Q(\address_m_reg_n_0_[3] ));
  FDCE #(
    .INIT(1'b0)) 
    \address_m_reg[4] 
       (.C(CLK),
        .CE(\address_m[13]_i_1_n_0 ),
        .CLR(AR),
        .D(\address_m[4]_i_1_n_0 ),
        .Q(\address_m_reg_n_0_[4] ));
  FDCE #(
    .INIT(1'b0)) 
    \address_m_reg[5] 
       (.C(CLK),
        .CE(\address_m[13]_i_1_n_0 ),
        .CLR(AR),
        .D(\address_m[5]_i_1_n_0 ),
        .Q(\address_m_reg_n_0_[5] ));
  FDCE #(
    .INIT(1'b0)) 
    \address_m_reg[6] 
       (.C(CLK),
        .CE(\address_m[13]_i_1_n_0 ),
        .CLR(AR),
        .D(\address_m[6]_i_1_n_0 ),
        .Q(\address_m_reg_n_0_[6] ));
  FDCE #(
    .INIT(1'b0)) 
    \address_m_reg[7] 
       (.C(CLK),
        .CE(\address_m[13]_i_1_n_0 ),
        .CLR(AR),
        .D(\address_m[7]_i_1_n_0 ),
        .Q(\address_m_reg_n_0_[7] ));
  FDCE #(
    .INIT(1'b0)) 
    \address_m_reg[8] 
       (.C(CLK),
        .CE(\address_m[13]_i_1_n_0 ),
        .CLR(AR),
        .D(\address_m[8]_i_1_n_0 ),
        .Q(\address_m_reg_n_0_[8] ));
  FDCE #(
    .INIT(1'b0)) 
    \address_m_reg[9] 
       (.C(CLK),
        .CE(\address_m[13]_i_1_n_0 ),
        .CLR(AR),
        .D(\address_m[9]_i_1_n_0 ),
        .Q(\address_m_reg_n_0_[9] ));
  LUT6 #(
    .INIT(64'h00000F00D000D000)) 
    \h_scale[0]_i_1 
       (.I0(\h_scale_reg_n_0_[2] ),
        .I1(\h_scale_reg_n_0_[1] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\h_scale[2]_i_3_n_0 ),
        .I4(\h_scale[2]_i_4_n_0 ),
        .I5(\h_scale_reg_n_0_[0] ),
        .O(\h_scale[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7070407080808080)) 
    \h_scale[1]_i_1 
       (.I0(\h_scale_reg_n_0_[0] ),
        .I1(\FSM_sequential_state_reg[0]_0 ),
        .I2(\h_scale[2]_i_3_n_0 ),
        .I3(\h_scale[1]_i_2_n_0 ),
        .I4(\h_scale[1]_i_3_n_0 ),
        .I5(\h_scale_reg_n_0_[1] ),
        .O(\h_scale[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000002)) 
    \h_scale[1]_i_2 
       (.I0(\h_scale[1]_i_4_n_0 ),
        .I1(\hcounter_reg_n_0_[0] ),
        .I2(\hcounter_reg_n_0_[1] ),
        .I3(\hcounter_reg_n_0_[2] ),
        .I4(\hcounter_reg_n_0_[3] ),
        .O(\h_scale[1]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \h_scale[1]_i_3 
       (.I0(\hcounter_reg_n_0_[9] ),
        .I1(\hcounter_reg_n_0_[7] ),
        .O(\h_scale[1]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h0001)) 
    \h_scale[1]_i_4 
       (.I0(\hcounter_reg_n_0_[5] ),
        .I1(\hcounter_reg_n_0_[6] ),
        .I2(\hcounter_reg_n_0_[4] ),
        .I3(\hcounter_reg_n_0_[8] ),
        .O(\h_scale[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h60006F0080008000)) 
    \h_scale[2]_i_1 
       (.I0(\h_scale_reg_n_0_[1] ),
        .I1(\h_scale_reg_n_0_[0] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\h_scale[2]_i_3_n_0 ),
        .I4(\h_scale[2]_i_4_n_0 ),
        .I5(\h_scale_reg_n_0_[2] ),
        .O(\h_scale[2]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h01)) 
    \h_scale[2]_i_2 
       (.I0(state[0]),
        .I1(state[1]),
        .I2(state[2]),
        .O(\FSM_sequential_state_reg[0]_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFEFFFFFFFF)) 
    \h_scale[2]_i_3 
       (.I0(vcounter_reg__0[4]),
        .I1(\hcounter_reg_n_0_[7] ),
        .I2(vcounter_reg__0[9]),
        .I3(\h_scale[2]_i_5_n_0 ),
        .I4(\hcounter[5]_i_5_n_0 ),
        .I5(\h_scale[1]_i_2_n_0 ),
        .O(\h_scale[2]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h80)) 
    \h_scale[2]_i_4 
       (.I0(\h_scale[1]_i_2_n_0 ),
        .I1(\hcounter_reg_n_0_[7] ),
        .I2(\hcounter_reg_n_0_[9] ),
        .O(\h_scale[2]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \h_scale[2]_i_5 
       (.I0(vcounter_reg__0[3]),
        .I1(vcounter_reg__0[2]),
        .I2(\hcounter_reg_n_0_[9] ),
        .I3(vcounter_reg__0[1]),
        .O(\h_scale[2]_i_5_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \h_scale_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\h_scale[0]_i_1_n_0 ),
        .Q(\h_scale_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \h_scale_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\h_scale[1]_i_1_n_0 ),
        .Q(\h_scale_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \h_scale_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\h_scale[2]_i_1_n_0 ),
        .Q(\h_scale_reg_n_0_[2] ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \hcounter[0]_i_1 
       (.I0(\hcounter_reg_n_0_[0] ),
        .O(\hcounter[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \hcounter[1]_i_1 
       (.I0(\hcounter_reg_n_0_[0] ),
        .I1(\hcounter_reg_n_0_[1] ),
        .O(\hcounter[1]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \hcounter[2]_i_1 
       (.I0(\hcounter_reg_n_0_[2] ),
        .I1(\hcounter_reg_n_0_[0] ),
        .I2(\hcounter_reg_n_0_[1] ),
        .O(\hcounter[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h6AAA)) 
    \hcounter[3]_i_1 
       (.I0(\hcounter_reg_n_0_[3] ),
        .I1(\hcounter_reg_n_0_[2] ),
        .I2(\hcounter_reg_n_0_[0] ),
        .I3(\hcounter_reg_n_0_[1] ),
        .O(\hcounter[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \hcounter[4]_i_1 
       (.I0(\hcounter_reg_n_0_[4] ),
        .I1(\hcounter_reg_n_0_[2] ),
        .I2(\hcounter_reg_n_0_[0] ),
        .I3(\hcounter_reg_n_0_[1] ),
        .I4(\hcounter_reg_n_0_[3] ),
        .O(\hcounter[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hC004C0C0C0C0C0C0)) 
    \hcounter[5]_i_1 
       (.I0(\hcounter[5]_i_2_n_0 ),
        .I1(\hcounter[5]_i_3_n_0 ),
        .I2(\hcounter_reg_n_0_[5] ),
        .I3(\hcounter[7]_i_2_n_0 ),
        .I4(\hcounter_reg_n_0_[3] ),
        .I5(\hcounter_reg_n_0_[4] ),
        .O(\hcounter[5]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0020)) 
    \hcounter[5]_i_2 
       (.I0(\hcounter_reg_n_0_[9] ),
        .I1(\hcounter_reg_n_0_[7] ),
        .I2(\hcounter_reg_n_0_[8] ),
        .I3(\hcounter_reg_n_0_[6] ),
        .O(\hcounter[5]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFEFFFF)) 
    \hcounter[5]_i_3 
       (.I0(\hcounter[5]_i_4_n_0 ),
        .I1(\hcounter[5]_i_5_n_0 ),
        .I2(\hcounter[7]_i_2_n_0 ),
        .I3(\hcounter[5]_i_6_n_0 ),
        .I4(\hcounter[5]_i_2_n_0 ),
        .O(\hcounter[5]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFDFFFFF)) 
    \hcounter[5]_i_4 
       (.I0(vcounter_reg__0[2]),
        .I1(vcounter_reg__0[1]),
        .I2(vcounter_reg__0[9]),
        .I3(vcounter_reg__0[4]),
        .I4(vcounter_reg__0[3]),
        .O(\hcounter[5]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \hcounter[5]_i_5 
       (.I0(vcounter_reg__0[5]),
        .I1(vcounter_reg__0[0]),
        .I2(vcounter_reg__0[6]),
        .I3(vcounter_reg__0[7]),
        .I4(vcounter_reg__0[8]),
        .O(\hcounter[5]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hDF)) 
    \hcounter[5]_i_6 
       (.I0(\hcounter_reg_n_0_[4] ),
        .I1(\hcounter_reg_n_0_[5] ),
        .I2(\hcounter_reg_n_0_[3] ),
        .O(\hcounter[5]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hAA6AAAAA)) 
    \hcounter[6]_i_1 
       (.I0(\hcounter_reg_n_0_[6] ),
        .I1(\hcounter_reg_n_0_[4] ),
        .I2(\hcounter_reg_n_0_[3] ),
        .I3(\hcounter[7]_i_2_n_0 ),
        .I4(\hcounter_reg_n_0_[5] ),
        .O(\hcounter[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA6AAAAAAA)) 
    \hcounter[7]_i_1 
       (.I0(\hcounter_reg_n_0_[7] ),
        .I1(\hcounter_reg_n_0_[6] ),
        .I2(\hcounter_reg_n_0_[5] ),
        .I3(\hcounter_reg_n_0_[4] ),
        .I4(\hcounter_reg_n_0_[3] ),
        .I5(\hcounter[7]_i_2_n_0 ),
        .O(\hcounter[7]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h7F)) 
    \hcounter[7]_i_2 
       (.I0(\hcounter_reg_n_0_[1] ),
        .I1(\hcounter_reg_n_0_[0] ),
        .I2(\hcounter_reg_n_0_[2] ),
        .O(\hcounter[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h000000007FFF8000)) 
    \hcounter[8]_i_1 
       (.I0(\hcounter[8]_i_2_n_0 ),
        .I1(\hcounter_reg_n_0_[5] ),
        .I2(\hcounter_reg_n_0_[6] ),
        .I3(\hcounter_reg_n_0_[7] ),
        .I4(\hcounter_reg_n_0_[8] ),
        .I5(\vcounter[9]_i_1_n_0 ),
        .O(\hcounter[8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    \hcounter[8]_i_2 
       (.I0(\hcounter_reg_n_0_[4] ),
        .I1(\hcounter_reg_n_0_[3] ),
        .I2(\hcounter_reg_n_0_[1] ),
        .I3(\hcounter_reg_n_0_[0] ),
        .I4(\hcounter_reg_n_0_[2] ),
        .O(\hcounter[8]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00006AAA)) 
    \hcounter[9]_i_1 
       (.I0(\hcounter_reg_n_0_[9] ),
        .I1(\hcounter_reg_n_0_[8] ),
        .I2(\hcounter_reg_n_0_[7] ),
        .I3(\hcounter[9]_i_2_n_0 ),
        .I4(\vcounter[9]_i_1_n_0 ),
        .O(\hcounter[9]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h40000000)) 
    \hcounter[9]_i_2 
       (.I0(\hcounter[7]_i_2_n_0 ),
        .I1(\hcounter_reg_n_0_[3] ),
        .I2(\hcounter_reg_n_0_[4] ),
        .I3(\hcounter_reg_n_0_[5] ),
        .I4(\hcounter_reg_n_0_[6] ),
        .O(\hcounter[9]_i_2_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \hcounter_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\hcounter[0]_i_1_n_0 ),
        .Q(\hcounter_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \hcounter_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\hcounter[1]_i_1_n_0 ),
        .Q(\hcounter_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \hcounter_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\hcounter[2]_i_1_n_0 ),
        .Q(\hcounter_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \hcounter_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\hcounter[3]_i_1_n_0 ),
        .Q(\hcounter_reg_n_0_[3] ));
  FDCE #(
    .INIT(1'b0)) 
    \hcounter_reg[4] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\hcounter[4]_i_1_n_0 ),
        .Q(\hcounter_reg_n_0_[4] ));
  FDCE #(
    .INIT(1'b0)) 
    \hcounter_reg[5] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\hcounter[5]_i_1_n_0 ),
        .Q(\hcounter_reg_n_0_[5] ));
  FDCE #(
    .INIT(1'b0)) 
    \hcounter_reg[6] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\hcounter[6]_i_1_n_0 ),
        .Q(\hcounter_reg_n_0_[6] ));
  FDCE #(
    .INIT(1'b0)) 
    \hcounter_reg[7] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\hcounter[7]_i_1_n_0 ),
        .Q(\hcounter_reg_n_0_[7] ));
  FDCE #(
    .INIT(1'b0)) 
    \hcounter_reg[8] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\hcounter[8]_i_1_n_0 ),
        .Q(\hcounter_reg_n_0_[8] ));
  FDCE #(
    .INIT(1'b0)) 
    \hcounter_reg[9] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\hcounter[9]_i_1_n_0 ),
        .Q(\hcounter_reg_n_0_[9] ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'h2928)) 
    \q_out[0]_i_1 
       (.I0(state[0]),
        .I1(state[1]),
        .I2(state[2]),
        .I3(Q),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'h0002)) 
    \q_out[0]_i_1__0 
       (.I0(\q_out_reg[9] ),
        .I1(state[2]),
        .I2(state[1]),
        .I3(state[0]),
        .O(\tally_reg[4] [0]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'h0002)) 
    \q_out[0]_i_1__1 
       (.I0(\q_out_reg[9]_0 ),
        .I1(state[2]),
        .I2(state[1]),
        .I3(state[0]),
        .O(\tally_reg[4]_0 [0]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'hD7D6)) 
    \q_out[2]_i_1 
       (.I0(state[0]),
        .I1(state[1]),
        .I2(state[2]),
        .I3(Q),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \q_out[2]_i_1__0 
       (.I0(\q_out_reg[9] ),
        .I1(state[2]),
        .I2(state[1]),
        .I3(state[0]),
        .O(\tally_reg[4] [1]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \q_out[2]_i_1__1 
       (.I0(\q_out_reg[9]_0 ),
        .I1(state[2]),
        .I2(state[1]),
        .I3(state[0]),
        .O(\tally_reg[4]_0 [1]));
  LUT6 #(
    .INIT(64'h888A888888808888)) 
    \row_start[0]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[0]),
        .I2(\v_scale_reg_n_0_[0] ),
        .I3(\v_scale_reg_n_0_[1] ),
        .I4(\v_scale_reg_n_0_[2] ),
        .I5(\address_m_reg_n_0_[0] ),
        .O(\row_start[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h888A888888808888)) 
    \row_start[10]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[10]),
        .I2(\v_scale_reg_n_0_[0] ),
        .I3(\v_scale_reg_n_0_[1] ),
        .I4(\v_scale_reg_n_0_[2] ),
        .I5(\address_m_reg_n_0_[10] ),
        .O(\row_start[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h888A888888808888)) 
    \row_start[11]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[11]),
        .I2(\v_scale_reg_n_0_[0] ),
        .I3(\v_scale_reg_n_0_[1] ),
        .I4(\v_scale_reg_n_0_[2] ),
        .I5(\address_m_reg_n_0_[11] ),
        .O(\row_start[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h888A888888808888)) 
    \row_start[12]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[12]),
        .I2(\v_scale_reg_n_0_[0] ),
        .I3(\v_scale_reg_n_0_[1] ),
        .I4(\v_scale_reg_n_0_[2] ),
        .I5(\address_m_reg_n_0_[12] ),
        .O(\row_start[12]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h888A888888808888)) 
    \row_start[13]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[13]),
        .I2(\v_scale_reg_n_0_[0] ),
        .I3(\v_scale_reg_n_0_[1] ),
        .I4(\v_scale_reg_n_0_[2] ),
        .I5(\address_m_reg_n_0_[13] ),
        .O(\row_start[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h888A888888808888)) 
    \row_start[1]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[1]),
        .I2(\v_scale_reg_n_0_[0] ),
        .I3(\v_scale_reg_n_0_[1] ),
        .I4(\v_scale_reg_n_0_[2] ),
        .I5(\address_m_reg_n_0_[1] ),
        .O(\row_start[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h888A888888808888)) 
    \row_start[2]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[2]),
        .I2(\v_scale_reg_n_0_[0] ),
        .I3(\v_scale_reg_n_0_[1] ),
        .I4(\v_scale_reg_n_0_[2] ),
        .I5(\address_m_reg_n_0_[2] ),
        .O(\row_start[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h888A888888808888)) 
    \row_start[3]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[3]),
        .I2(\v_scale_reg_n_0_[0] ),
        .I3(\v_scale_reg_n_0_[1] ),
        .I4(\v_scale_reg_n_0_[2] ),
        .I5(\address_m_reg_n_0_[3] ),
        .O(\row_start[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h888A888888808888)) 
    \row_start[4]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[4]),
        .I2(\v_scale_reg_n_0_[0] ),
        .I3(\v_scale_reg_n_0_[1] ),
        .I4(\v_scale_reg_n_0_[2] ),
        .I5(\address_m_reg_n_0_[4] ),
        .O(\row_start[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h888A888888808888)) 
    \row_start[5]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[5]),
        .I2(\v_scale_reg_n_0_[0] ),
        .I3(\v_scale_reg_n_0_[1] ),
        .I4(\v_scale_reg_n_0_[2] ),
        .I5(\address_m_reg_n_0_[5] ),
        .O(\row_start[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h888A888888808888)) 
    \row_start[6]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[6]),
        .I2(\v_scale_reg_n_0_[0] ),
        .I3(\v_scale_reg_n_0_[1] ),
        .I4(\v_scale_reg_n_0_[2] ),
        .I5(\address_m_reg_n_0_[6] ),
        .O(\row_start[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h888A888888808888)) 
    \row_start[7]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[7]),
        .I2(\v_scale_reg_n_0_[0] ),
        .I3(\v_scale_reg_n_0_[1] ),
        .I4(\v_scale_reg_n_0_[2] ),
        .I5(\address_m_reg_n_0_[7] ),
        .O(\row_start[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h888A888888808888)) 
    \row_start[8]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[8]),
        .I2(\v_scale_reg_n_0_[0] ),
        .I3(\v_scale_reg_n_0_[1] ),
        .I4(\v_scale_reg_n_0_[2] ),
        .I5(\address_m_reg_n_0_[8] ),
        .O(\row_start[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h888A888888808888)) 
    \row_start[9]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(row_start[9]),
        .I2(\v_scale_reg_n_0_[0] ),
        .I3(\v_scale_reg_n_0_[1] ),
        .I4(\v_scale_reg_n_0_[2] ),
        .I5(\address_m_reg_n_0_[9] ),
        .O(\row_start[9]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \row_start_reg[0] 
       (.C(CLK),
        .CE(\v_scale[2]_i_1_n_0 ),
        .CLR(AR),
        .D(\row_start[0]_i_1_n_0 ),
        .Q(row_start[0]));
  FDCE #(
    .INIT(1'b0)) 
    \row_start_reg[10] 
       (.C(CLK),
        .CE(\v_scale[2]_i_1_n_0 ),
        .CLR(AR),
        .D(\row_start[10]_i_1_n_0 ),
        .Q(row_start[10]));
  FDCE #(
    .INIT(1'b0)) 
    \row_start_reg[11] 
       (.C(CLK),
        .CE(\v_scale[2]_i_1_n_0 ),
        .CLR(AR),
        .D(\row_start[11]_i_1_n_0 ),
        .Q(row_start[11]));
  FDCE #(
    .INIT(1'b0)) 
    \row_start_reg[12] 
       (.C(CLK),
        .CE(\v_scale[2]_i_1_n_0 ),
        .CLR(AR),
        .D(\row_start[12]_i_1_n_0 ),
        .Q(row_start[12]));
  FDCE #(
    .INIT(1'b0)) 
    \row_start_reg[13] 
       (.C(CLK),
        .CE(\v_scale[2]_i_1_n_0 ),
        .CLR(AR),
        .D(\row_start[13]_i_1_n_0 ),
        .Q(row_start[13]));
  FDCE #(
    .INIT(1'b0)) 
    \row_start_reg[1] 
       (.C(CLK),
        .CE(\v_scale[2]_i_1_n_0 ),
        .CLR(AR),
        .D(\row_start[1]_i_1_n_0 ),
        .Q(row_start[1]));
  FDCE #(
    .INIT(1'b0)) 
    \row_start_reg[2] 
       (.C(CLK),
        .CE(\v_scale[2]_i_1_n_0 ),
        .CLR(AR),
        .D(\row_start[2]_i_1_n_0 ),
        .Q(row_start[2]));
  FDCE #(
    .INIT(1'b0)) 
    \row_start_reg[3] 
       (.C(CLK),
        .CE(\v_scale[2]_i_1_n_0 ),
        .CLR(AR),
        .D(\row_start[3]_i_1_n_0 ),
        .Q(row_start[3]));
  FDCE #(
    .INIT(1'b0)) 
    \row_start_reg[4] 
       (.C(CLK),
        .CE(\v_scale[2]_i_1_n_0 ),
        .CLR(AR),
        .D(\row_start[4]_i_1_n_0 ),
        .Q(row_start[4]));
  FDCE #(
    .INIT(1'b0)) 
    \row_start_reg[5] 
       (.C(CLK),
        .CE(\v_scale[2]_i_1_n_0 ),
        .CLR(AR),
        .D(\row_start[5]_i_1_n_0 ),
        .Q(row_start[5]));
  FDCE #(
    .INIT(1'b0)) 
    \row_start_reg[6] 
       (.C(CLK),
        .CE(\v_scale[2]_i_1_n_0 ),
        .CLR(AR),
        .D(\row_start[6]_i_1_n_0 ),
        .Q(row_start[6]));
  FDCE #(
    .INIT(1'b0)) 
    \row_start_reg[7] 
       (.C(CLK),
        .CE(\v_scale[2]_i_1_n_0 ),
        .CLR(AR),
        .D(\row_start[7]_i_1_n_0 ),
        .Q(row_start[7]));
  FDCE #(
    .INIT(1'b0)) 
    \row_start_reg[8] 
       (.C(CLK),
        .CE(\v_scale[2]_i_1_n_0 ),
        .CLR(AR),
        .D(\row_start[8]_i_1_n_0 ),
        .Q(row_start[8]));
  FDCE #(
    .INIT(1'b0)) 
    \row_start_reg[9] 
       (.C(CLK),
        .CE(\v_scale[2]_i_1_n_0 ),
        .CLR(AR),
        .D(\row_start[9]_i_1_n_0 ),
        .Q(row_start[9]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'h00A2)) 
    \v_scale[0]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(\v_scale_reg_n_0_[2] ),
        .I2(\v_scale_reg_n_0_[1] ),
        .I3(\v_scale_reg_n_0_[0] ),
        .O(\v_scale[0]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h28)) 
    \v_scale[1]_i_1 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(\v_scale_reg_n_0_[0] ),
        .I2(\v_scale_reg_n_0_[1] ),
        .O(\v_scale[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h0080FFFF)) 
    \v_scale[2]_i_1 
       (.I0(\h_scale[1]_i_2_n_0 ),
        .I1(\hcounter_reg_n_0_[7] ),
        .I2(\hcounter_reg_n_0_[9] ),
        .I3(\FSM_sequential_state_reg[0]_0 ),
        .I4(\h_scale[2]_i_3_n_0 ),
        .O(\v_scale[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'h2880)) 
    \v_scale[2]_i_2 
       (.I0(\h_scale[2]_i_3_n_0 ),
        .I1(\v_scale_reg_n_0_[2] ),
        .I2(\v_scale_reg_n_0_[1] ),
        .I3(\v_scale_reg_n_0_[0] ),
        .O(\v_scale[2]_i_2_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \v_scale_reg[0] 
       (.C(CLK),
        .CE(\v_scale[2]_i_1_n_0 ),
        .CLR(AR),
        .D(\v_scale[0]_i_1_n_0 ),
        .Q(\v_scale_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \v_scale_reg[1] 
       (.C(CLK),
        .CE(\v_scale[2]_i_1_n_0 ),
        .CLR(AR),
        .D(\v_scale[1]_i_1_n_0 ),
        .Q(\v_scale_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \v_scale_reg[2] 
       (.C(CLK),
        .CE(\v_scale[2]_i_1_n_0 ),
        .CLR(AR),
        .D(\v_scale[2]_i_2_n_0 ),
        .Q(\v_scale_reg_n_0_[2] ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \vcounter[0]_i_1 
       (.I0(\hcounter[5]_i_3_n_0 ),
        .I1(vcounter_reg__0[0]),
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \vcounter[1]_i_1 
       (.I0(vcounter_reg__0[0]),
        .I1(vcounter_reg__0[1]),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h2A80)) 
    \vcounter[2]_i_1 
       (.I0(\hcounter[5]_i_3_n_0 ),
        .I1(vcounter_reg__0[0]),
        .I2(vcounter_reg__0[1]),
        .I3(vcounter_reg__0[2]),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h2AAA8000)) 
    \vcounter[3]_i_1 
       (.I0(\hcounter[5]_i_3_n_0 ),
        .I1(vcounter_reg__0[2]),
        .I2(vcounter_reg__0[1]),
        .I3(vcounter_reg__0[0]),
        .I4(vcounter_reg__0[3]),
        .O(p_0_in[3]));
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \vcounter[4]_i_1 
       (.I0(vcounter_reg__0[4]),
        .I1(vcounter_reg__0[3]),
        .I2(vcounter_reg__0[2]),
        .I3(vcounter_reg__0[1]),
        .I4(vcounter_reg__0[0]),
        .O(\vcounter[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \vcounter[5]_i_1 
       (.I0(vcounter_reg__0[5]),
        .I1(vcounter_reg__0[3]),
        .I2(vcounter_reg__0[2]),
        .I3(vcounter_reg__0[1]),
        .I4(vcounter_reg__0[0]),
        .I5(vcounter_reg__0[4]),
        .O(p_0_in[5]));
  LUT2 #(
    .INIT(4'h9)) 
    \vcounter[6]_i_1 
       (.I0(\vcounter[9]_i_3_n_0 ),
        .I1(vcounter_reg__0[6]),
        .O(p_0_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h9A)) 
    \vcounter[7]_i_1 
       (.I0(vcounter_reg__0[7]),
        .I1(\vcounter[9]_i_3_n_0 ),
        .I2(vcounter_reg__0[6]),
        .O(p_0_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'hA6AA)) 
    \vcounter[8]_i_1 
       (.I0(vcounter_reg__0[8]),
        .I1(vcounter_reg__0[6]),
        .I2(\vcounter[9]_i_3_n_0 ),
        .I3(vcounter_reg__0[7]),
        .O(p_0_in[8]));
  LUT5 #(
    .INIT(32'h00000800)) 
    \vcounter[9]_i_1 
       (.I0(\hcounter[5]_i_2_n_0 ),
        .I1(\hcounter_reg_n_0_[4] ),
        .I2(\hcounter_reg_n_0_[5] ),
        .I3(\hcounter_reg_n_0_[3] ),
        .I4(\hcounter[7]_i_2_n_0 ),
        .O(\vcounter[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA2AAA00008000)) 
    \vcounter[9]_i_2 
       (.I0(\hcounter[5]_i_3_n_0 ),
        .I1(vcounter_reg__0[8]),
        .I2(vcounter_reg__0[7]),
        .I3(vcounter_reg__0[6]),
        .I4(\vcounter[9]_i_3_n_0 ),
        .I5(vcounter_reg__0[9]),
        .O(p_0_in[9]));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \vcounter[9]_i_3 
       (.I0(vcounter_reg__0[4]),
        .I1(vcounter_reg__0[0]),
        .I2(vcounter_reg__0[1]),
        .I3(vcounter_reg__0[2]),
        .I4(vcounter_reg__0[3]),
        .I5(vcounter_reg__0[5]),
        .O(\vcounter[9]_i_3_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \vcounter_reg[0] 
       (.C(CLK),
        .CE(\vcounter[9]_i_1_n_0 ),
        .CLR(AR),
        .D(p_0_in[0]),
        .Q(vcounter_reg__0[0]));
  FDCE #(
    .INIT(1'b0)) 
    \vcounter_reg[1] 
       (.C(CLK),
        .CE(\vcounter[9]_i_1_n_0 ),
        .CLR(AR),
        .D(p_0_in[1]),
        .Q(vcounter_reg__0[1]));
  FDCE #(
    .INIT(1'b0)) 
    \vcounter_reg[2] 
       (.C(CLK),
        .CE(\vcounter[9]_i_1_n_0 ),
        .CLR(AR),
        .D(p_0_in[2]),
        .Q(vcounter_reg__0[2]));
  FDCE #(
    .INIT(1'b0)) 
    \vcounter_reg[3] 
       (.C(CLK),
        .CE(\vcounter[9]_i_1_n_0 ),
        .CLR(AR),
        .D(p_0_in[3]),
        .Q(vcounter_reg__0[3]));
  FDCE #(
    .INIT(1'b0)) 
    \vcounter_reg[4] 
       (.C(CLK),
        .CE(\vcounter[9]_i_1_n_0 ),
        .CLR(AR),
        .D(\vcounter[4]_i_1_n_0 ),
        .Q(vcounter_reg__0[4]));
  FDCE #(
    .INIT(1'b0)) 
    \vcounter_reg[5] 
       (.C(CLK),
        .CE(\vcounter[9]_i_1_n_0 ),
        .CLR(AR),
        .D(p_0_in[5]),
        .Q(vcounter_reg__0[5]));
  FDCE #(
    .INIT(1'b0)) 
    \vcounter_reg[6] 
       (.C(CLK),
        .CE(\vcounter[9]_i_1_n_0 ),
        .CLR(AR),
        .D(p_0_in[6]),
        .Q(vcounter_reg__0[6]));
  FDCE #(
    .INIT(1'b0)) 
    \vcounter_reg[7] 
       (.C(CLK),
        .CE(\vcounter[9]_i_1_n_0 ),
        .CLR(AR),
        .D(p_0_in[7]),
        .Q(vcounter_reg__0[7]));
  FDCE #(
    .INIT(1'b0)) 
    \vcounter_reg[8] 
       (.C(CLK),
        .CE(\vcounter[9]_i_1_n_0 ),
        .CLR(AR),
        .D(p_0_in[8]),
        .Q(vcounter_reg__0[8]));
  FDCE #(
    .INIT(1'b0)) 
    \vcounter_reg[9] 
       (.C(CLK),
        .CE(\vcounter[9]_i_1_n_0 ),
        .CLR(AR),
        .D(p_0_in[9]),
        .Q(vcounter_reg__0[9]));
  vram vram
       (.CLK(CLK),
        .D(D[3:2]),
        .Q(Q),
        .RAMB18E1_Blue_0({\address_m_reg_n_0_[13] ,\address_m_reg_n_0_[12] ,\address_m_reg_n_0_[11] ,\address_m_reg_n_0_[10] ,\address_m_reg_n_0_[9] ,\address_m_reg_n_0_[8] ,\address_m_reg_n_0_[7] ,\address_m_reg_n_0_[6] ,\address_m_reg_n_0_[5] ,\address_m_reg_n_0_[4] ,\address_m_reg_n_0_[3] ,\address_m_reg_n_0_[2] ,\address_m_reg_n_0_[1] ,\address_m_reg_n_0_[0] }),
        .pwropt(\address_m[13]_i_1_n_0 ),
        .pwropt_1(AR),
        .\q_out_reg[9] (\q_out_reg[9] ),
        .\q_out_reg[9]_0 (\q_out_reg[9]_0 ),
        .rgb(rgb),
        .state(state),
        .\tally_reg[4] (\tally_reg[4] [3:2]),
        .\tally_reg[4]_0 (\tally_reg[4]_0 [3:2]));
endmodule

module tmds_encoder
   (Q,
    \q_out_reg[9]_0 ,
    \tally_reg[3]_0 ,
    rgb,
    CLK,
    AR,
    D);
  output [0:0]Q;
  output [3:0]\q_out_reg[9]_0 ;
  input \tally_reg[3]_0 ;
  input [0:0]rgb;
  input CLK;
  input [0:0]AR;
  input [3:0]D;

  wire [0:0]AR;
  wire CLK;
  wire [3:0]D;
  wire [0:0]Q;
  wire [3:0]\q_out_reg[9]_0 ;
  wire [0:0]rgb;
  wire \tally[1]_i_1_n_0 ;
  wire \tally[2]_i_1_n_0 ;
  wire \tally[3]_i_1_n_0 ;
  wire \tally[4]_i_1_n_0 ;
  wire \tally_reg[3]_0 ;
  wire \tally_reg_n_0_[1] ;
  wire \tally_reg_n_0_[2] ;
  wire \tally_reg_n_0_[3] ;

  FDCE #(
    .INIT(1'b0)) 
    \q_out_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(D[0]),
        .Q(\q_out_reg[9]_0 [0]));
  FDCE #(
    .INIT(1'b0)) 
    \q_out_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(D[1]),
        .Q(\q_out_reg[9]_0 [1]));
  FDCE #(
    .INIT(1'b0)) 
    \q_out_reg[8] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(D[2]),
        .Q(\q_out_reg[9]_0 [2]));
  FDCE #(
    .INIT(1'b0)) 
    \q_out_reg[9] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(D[3]),
        .Q(\q_out_reg[9]_0 [3]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \tally[1]_i_1 
       (.I0(\tally_reg[3]_0 ),
        .I1(Q),
        .I2(\tally_reg_n_0_[1] ),
        .O(\tally[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT5 #(
    .INIT(32'h82882888)) 
    \tally[2]_i_1 
       (.I0(\tally_reg[3]_0 ),
        .I1(\tally_reg_n_0_[2] ),
        .I2(\tally_reg_n_0_[1] ),
        .I3(Q),
        .I4(rgb),
        .O(\tally[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2228222282222222)) 
    \tally[3]_i_1 
       (.I0(\tally_reg[3]_0 ),
        .I1(\tally_reg_n_0_[3] ),
        .I2(\tally_reg_n_0_[2] ),
        .I3(\tally_reg_n_0_[1] ),
        .I4(Q),
        .I5(rgb),
        .O(\tally[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h202222A222222222)) 
    \tally[4]_i_1 
       (.I0(\tally_reg[3]_0 ),
        .I1(\tally_reg_n_0_[3] ),
        .I2(rgb),
        .I3(\tally_reg_n_0_[1] ),
        .I4(\tally_reg_n_0_[2] ),
        .I5(Q),
        .O(\tally[4]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \tally_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\tally[1]_i_1_n_0 ),
        .Q(\tally_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \tally_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\tally[2]_i_1_n_0 ),
        .Q(\tally_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \tally_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\tally[3]_i_1_n_0 ),
        .Q(\tally_reg_n_0_[3] ));
  FDCE #(
    .INIT(1'b0)) 
    \tally_reg[4] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\tally[4]_i_1_n_0 ),
        .Q(Q));
endmodule

(* ORIG_REF_NAME = "tmds_encoder" *) 
module tmds_encoder_2
   (Q,
    \q_out_reg[9]_0 ,
    \tally_reg[3]_0 ,
    rgb,
    CLK,
    AR,
    D);
  output [0:0]Q;
  output [3:0]\q_out_reg[9]_0 ;
  input \tally_reg[3]_0 ;
  input [0:0]rgb;
  input CLK;
  input [0:0]AR;
  input [3:0]D;

  wire [0:0]AR;
  wire CLK;
  wire [3:0]D;
  wire [0:0]Q;
  wire [3:0]\q_out_reg[9]_0 ;
  wire [0:0]rgb;
  wire \tally[1]_i_1__0_n_0 ;
  wire \tally[2]_i_1__0_n_0 ;
  wire \tally[3]_i_1__0_n_0 ;
  wire \tally[4]_i_1__0_n_0 ;
  wire \tally_reg[3]_0 ;
  wire \tally_reg_n_0_[1] ;
  wire \tally_reg_n_0_[2] ;
  wire \tally_reg_n_0_[3] ;

  FDCE #(
    .INIT(1'b0)) 
    \q_out_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(D[0]),
        .Q(\q_out_reg[9]_0 [0]));
  FDCE #(
    .INIT(1'b0)) 
    \q_out_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(D[1]),
        .Q(\q_out_reg[9]_0 [1]));
  FDCE #(
    .INIT(1'b0)) 
    \q_out_reg[8] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(D[2]),
        .Q(\q_out_reg[9]_0 [2]));
  FDCE #(
    .INIT(1'b0)) 
    \q_out_reg[9] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(D[3]),
        .Q(\q_out_reg[9]_0 [3]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \tally[1]_i_1__0 
       (.I0(\tally_reg[3]_0 ),
        .I1(Q),
        .I2(\tally_reg_n_0_[1] ),
        .O(\tally[1]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT5 #(
    .INIT(32'h82882888)) 
    \tally[2]_i_1__0 
       (.I0(\tally_reg[3]_0 ),
        .I1(\tally_reg_n_0_[2] ),
        .I2(\tally_reg_n_0_[1] ),
        .I3(Q),
        .I4(rgb),
        .O(\tally[2]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h2228222282222222)) 
    \tally[3]_i_1__0 
       (.I0(\tally_reg[3]_0 ),
        .I1(\tally_reg_n_0_[3] ),
        .I2(\tally_reg_n_0_[2] ),
        .I3(\tally_reg_n_0_[1] ),
        .I4(Q),
        .I5(rgb),
        .O(\tally[3]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h008A00AA00AA80AA)) 
    \tally[4]_i_1__0 
       (.I0(\tally_reg[3]_0 ),
        .I1(rgb),
        .I2(Q),
        .I3(\tally_reg_n_0_[3] ),
        .I4(\tally_reg_n_0_[2] ),
        .I5(\tally_reg_n_0_[1] ),
        .O(\tally[4]_i_1__0_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \tally_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\tally[1]_i_1__0_n_0 ),
        .Q(\tally_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \tally_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\tally[2]_i_1__0_n_0 ),
        .Q(\tally_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \tally_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\tally[3]_i_1__0_n_0 ),
        .Q(\tally_reg_n_0_[3] ));
  FDCE #(
    .INIT(1'b0)) 
    \tally_reg[4] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\tally[4]_i_1__0_n_0 ),
        .Q(Q));
endmodule

(* ORIG_REF_NAME = "tmds_encoder" *) 
module tmds_encoder_3
   (Q,
    \q_out_reg[9]_0 ,
    \tally_reg[3]_0 ,
    rgb,
    CLK,
    AR,
    D);
  output [0:0]Q;
  output [3:0]\q_out_reg[9]_0 ;
  input \tally_reg[3]_0 ;
  input [0:0]rgb;
  input CLK;
  input [0:0]AR;
  input [3:0]D;

  wire [0:0]AR;
  wire CLK;
  wire [3:0]D;
  wire [0:0]Q;
  wire [3:0]\q_out_reg[9]_0 ;
  wire [0:0]rgb;
  wire [3:1]tally;
  wire \tally[1]_i_1__1_n_0 ;
  wire \tally[2]_i_1__1_n_0 ;
  wire \tally[3]_i_1__1_n_0 ;
  wire \tally[4]_i_1__1_n_0 ;
  wire \tally_reg[3]_0 ;

  FDCE #(
    .INIT(1'b0)) 
    \q_out_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(D[0]),
        .Q(\q_out_reg[9]_0 [0]));
  FDCE #(
    .INIT(1'b0)) 
    \q_out_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(D[1]),
        .Q(\q_out_reg[9]_0 [1]));
  FDCE #(
    .INIT(1'b0)) 
    \q_out_reg[8] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(D[2]),
        .Q(\q_out_reg[9]_0 [2]));
  FDCE #(
    .INIT(1'b0)) 
    \q_out_reg[9] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(D[3]),
        .Q(\q_out_reg[9]_0 [3]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \tally[1]_i_1__1 
       (.I0(\tally_reg[3]_0 ),
        .I1(tally[1]),
        .I2(Q),
        .O(\tally[1]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT5 #(
    .INIT(32'h82882888)) 
    \tally[2]_i_1__1 
       (.I0(\tally_reg[3]_0 ),
        .I1(tally[2]),
        .I2(tally[1]),
        .I3(Q),
        .I4(rgb),
        .O(\tally[2]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'h2228222282222222)) 
    \tally[3]_i_1__1 
       (.I0(\tally_reg[3]_0 ),
        .I1(tally[3]),
        .I2(tally[2]),
        .I3(tally[1]),
        .I4(Q),
        .I5(rgb),
        .O(\tally[3]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'h008A00AA00AA80AA)) 
    \tally[4]_i_1__1 
       (.I0(\tally_reg[3]_0 ),
        .I1(rgb),
        .I2(Q),
        .I3(tally[3]),
        .I4(tally[2]),
        .I5(tally[1]),
        .O(\tally[4]_i_1__1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \tally_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\tally[1]_i_1__1_n_0 ),
        .Q(tally[1]));
  FDCE #(
    .INIT(1'b0)) 
    \tally_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\tally[2]_i_1__1_n_0 ),
        .Q(tally[2]));
  FDCE #(
    .INIT(1'b0)) 
    \tally_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\tally[3]_i_1__1_n_0 ),
        .Q(tally[3]));
  FDCE #(
    .INIT(1'b0)) 
    \tally_reg[4] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(AR),
        .D(\tally[4]_i_1__1_n_0 ),
        .Q(Q));
endmodule

module tmds_serializer
   (tmds_signal_0,
    clk125,
    CLK,
    Q,
    RST0);
  output tmds_signal_0;
  input clk125;
  input CLK;
  input [3:0]Q;
  input RST0;

  wire CLK;
  wire [3:0]Q;
  wire RST0;
  wire clk125;
  wire linker_0;
  wire linker_1;
  wire tmds_signal_0;
  wire NLW_primary_OFB_UNCONNECTED;
  wire NLW_primary_SHIFTOUT1_UNCONNECTED;
  wire NLW_primary_SHIFTOUT2_UNCONNECTED;
  wire NLW_primary_TBYTEOUT_UNCONNECTED;
  wire NLW_primary_TFB_UNCONNECTED;
  wire NLW_primary_TQ_UNCONNECTED;
  wire NLW_secondary_OFB_UNCONNECTED;
  wire NLW_secondary_OQ_UNCONNECTED;
  wire NLW_secondary_TBYTEOUT_UNCONNECTED;
  wire NLW_secondary_TFB_UNCONNECTED;
  wire NLW_secondary_TQ_UNCONNECTED;

  (* BOX_TYPE = "PRIMITIVE" *) 
  OSERDESE2 #(
    .DATA_RATE_OQ("DDR"),
    .DATA_RATE_TQ("SDR"),
    .DATA_WIDTH(10),
    .INIT_OQ(1'b0),
    .INIT_TQ(1'b0),
    .IS_CLKDIV_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_D1_INVERTED(1'b0),
    .IS_D2_INVERTED(1'b0),
    .IS_D3_INVERTED(1'b0),
    .IS_D4_INVERTED(1'b0),
    .IS_D5_INVERTED(1'b0),
    .IS_D6_INVERTED(1'b0),
    .IS_D7_INVERTED(1'b0),
    .IS_D8_INVERTED(1'b0),
    .IS_T1_INVERTED(1'b0),
    .IS_T2_INVERTED(1'b0),
    .IS_T3_INVERTED(1'b0),
    .IS_T4_INVERTED(1'b0),
    .SERDES_MODE("MASTER"),
    .SRVAL_OQ(1'b0),
    .SRVAL_TQ(1'b0),
    .TBYTE_CTL("FALSE"),
    .TBYTE_SRC("FALSE"),
    .TRISTATE_WIDTH(1)) 
    primary
       (.CLK(clk125),
        .CLKDIV(CLK),
        .D1(Q[0]),
        .D2(Q[0]),
        .D3(Q[1]),
        .D4(Q[0]),
        .D5(Q[1]),
        .D6(Q[0]),
        .D7(Q[1]),
        .D8(Q[0]),
        .OCE(1'b1),
        .OFB(NLW_primary_OFB_UNCONNECTED),
        .OQ(tmds_signal_0),
        .RST(RST0),
        .SHIFTIN1(linker_0),
        .SHIFTIN2(linker_1),
        .SHIFTOUT1(NLW_primary_SHIFTOUT1_UNCONNECTED),
        .SHIFTOUT2(NLW_primary_SHIFTOUT2_UNCONNECTED),
        .T1(1'b0),
        .T2(1'b0),
        .T3(1'b0),
        .T4(1'b0),
        .TBYTEIN(1'b0),
        .TBYTEOUT(NLW_primary_TBYTEOUT_UNCONNECTED),
        .TCE(1'b0),
        .TFB(NLW_primary_TFB_UNCONNECTED),
        .TQ(NLW_primary_TQ_UNCONNECTED));
  (* BOX_TYPE = "PRIMITIVE" *) 
  OSERDESE2 #(
    .DATA_RATE_OQ("DDR"),
    .DATA_RATE_TQ("SDR"),
    .DATA_WIDTH(10),
    .INIT_OQ(1'b0),
    .INIT_TQ(1'b0),
    .IS_CLKDIV_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_D1_INVERTED(1'b0),
    .IS_D2_INVERTED(1'b0),
    .IS_D3_INVERTED(1'b0),
    .IS_D4_INVERTED(1'b0),
    .IS_D5_INVERTED(1'b0),
    .IS_D6_INVERTED(1'b0),
    .IS_D7_INVERTED(1'b0),
    .IS_D8_INVERTED(1'b0),
    .IS_T1_INVERTED(1'b0),
    .IS_T2_INVERTED(1'b0),
    .IS_T3_INVERTED(1'b0),
    .IS_T4_INVERTED(1'b0),
    .SERDES_MODE("SLAVE"),
    .SRVAL_OQ(1'b0),
    .SRVAL_TQ(1'b0),
    .TBYTE_CTL("FALSE"),
    .TBYTE_SRC("FALSE"),
    .TRISTATE_WIDTH(1)) 
    secondary
       (.CLK(clk125),
        .CLKDIV(CLK),
        .D1(1'b0),
        .D2(1'b0),
        .D3(Q[2]),
        .D4(Q[3]),
        .D5(1'b0),
        .D6(1'b0),
        .D7(1'b0),
        .D8(1'b0),
        .OCE(1'b1),
        .OFB(NLW_secondary_OFB_UNCONNECTED),
        .OQ(NLW_secondary_OQ_UNCONNECTED),
        .RST(RST0),
        .SHIFTIN1(1'b0),
        .SHIFTIN2(1'b0),
        .SHIFTOUT1(linker_0),
        .SHIFTOUT2(linker_1),
        .T1(1'b0),
        .T2(1'b0),
        .T3(1'b0),
        .T4(1'b0),
        .TBYTEIN(1'b0),
        .TBYTEOUT(NLW_secondary_TBYTEOUT_UNCONNECTED),
        .TCE(1'b0),
        .TFB(NLW_secondary_TFB_UNCONNECTED),
        .TQ(NLW_secondary_TQ_UNCONNECTED));
endmodule

(* ORIG_REF_NAME = "tmds_serializer" *) 
module tmds_serializer_0
   (tmds_signal_1,
    clk125,
    CLK,
    Q,
    RST0);
  output tmds_signal_1;
  input clk125;
  input CLK;
  input [3:0]Q;
  input RST0;

  wire CLK;
  wire [3:0]Q;
  wire RST0;
  wire clk125;
  wire linker_0;
  wire linker_1;
  wire tmds_signal_1;
  wire NLW_primary_OFB_UNCONNECTED;
  wire NLW_primary_SHIFTOUT1_UNCONNECTED;
  wire NLW_primary_SHIFTOUT2_UNCONNECTED;
  wire NLW_primary_TBYTEOUT_UNCONNECTED;
  wire NLW_primary_TFB_UNCONNECTED;
  wire NLW_primary_TQ_UNCONNECTED;
  wire NLW_secondary_OFB_UNCONNECTED;
  wire NLW_secondary_OQ_UNCONNECTED;
  wire NLW_secondary_TBYTEOUT_UNCONNECTED;
  wire NLW_secondary_TFB_UNCONNECTED;
  wire NLW_secondary_TQ_UNCONNECTED;

  (* BOX_TYPE = "PRIMITIVE" *) 
  OSERDESE2 #(
    .DATA_RATE_OQ("DDR"),
    .DATA_RATE_TQ("SDR"),
    .DATA_WIDTH(10),
    .INIT_OQ(1'b0),
    .INIT_TQ(1'b0),
    .IS_CLKDIV_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_D1_INVERTED(1'b0),
    .IS_D2_INVERTED(1'b0),
    .IS_D3_INVERTED(1'b0),
    .IS_D4_INVERTED(1'b0),
    .IS_D5_INVERTED(1'b0),
    .IS_D6_INVERTED(1'b0),
    .IS_D7_INVERTED(1'b0),
    .IS_D8_INVERTED(1'b0),
    .IS_T1_INVERTED(1'b0),
    .IS_T2_INVERTED(1'b0),
    .IS_T3_INVERTED(1'b0),
    .IS_T4_INVERTED(1'b0),
    .SERDES_MODE("MASTER"),
    .SRVAL_OQ(1'b0),
    .SRVAL_TQ(1'b0),
    .TBYTE_CTL("FALSE"),
    .TBYTE_SRC("FALSE"),
    .TRISTATE_WIDTH(1)) 
    primary
       (.CLK(clk125),
        .CLKDIV(CLK),
        .D1(Q[0]),
        .D2(Q[0]),
        .D3(Q[1]),
        .D4(Q[0]),
        .D5(Q[1]),
        .D6(Q[0]),
        .D7(Q[1]),
        .D8(Q[0]),
        .OCE(1'b1),
        .OFB(NLW_primary_OFB_UNCONNECTED),
        .OQ(tmds_signal_1),
        .RST(RST0),
        .SHIFTIN1(linker_0),
        .SHIFTIN2(linker_1),
        .SHIFTOUT1(NLW_primary_SHIFTOUT1_UNCONNECTED),
        .SHIFTOUT2(NLW_primary_SHIFTOUT2_UNCONNECTED),
        .T1(1'b0),
        .T2(1'b0),
        .T3(1'b0),
        .T4(1'b0),
        .TBYTEIN(1'b0),
        .TBYTEOUT(NLW_primary_TBYTEOUT_UNCONNECTED),
        .TCE(1'b0),
        .TFB(NLW_primary_TFB_UNCONNECTED),
        .TQ(NLW_primary_TQ_UNCONNECTED));
  (* BOX_TYPE = "PRIMITIVE" *) 
  OSERDESE2 #(
    .DATA_RATE_OQ("DDR"),
    .DATA_RATE_TQ("SDR"),
    .DATA_WIDTH(10),
    .INIT_OQ(1'b0),
    .INIT_TQ(1'b0),
    .IS_CLKDIV_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_D1_INVERTED(1'b0),
    .IS_D2_INVERTED(1'b0),
    .IS_D3_INVERTED(1'b0),
    .IS_D4_INVERTED(1'b0),
    .IS_D5_INVERTED(1'b0),
    .IS_D6_INVERTED(1'b0),
    .IS_D7_INVERTED(1'b0),
    .IS_D8_INVERTED(1'b0),
    .IS_T1_INVERTED(1'b0),
    .IS_T2_INVERTED(1'b0),
    .IS_T3_INVERTED(1'b0),
    .IS_T4_INVERTED(1'b0),
    .SERDES_MODE("SLAVE"),
    .SRVAL_OQ(1'b0),
    .SRVAL_TQ(1'b0),
    .TBYTE_CTL("FALSE"),
    .TBYTE_SRC("FALSE"),
    .TRISTATE_WIDTH(1)) 
    secondary
       (.CLK(clk125),
        .CLKDIV(CLK),
        .D1(1'b0),
        .D2(1'b0),
        .D3(Q[2]),
        .D4(Q[3]),
        .D5(1'b0),
        .D6(1'b0),
        .D7(1'b0),
        .D8(1'b0),
        .OCE(1'b1),
        .OFB(NLW_secondary_OFB_UNCONNECTED),
        .OQ(NLW_secondary_OQ_UNCONNECTED),
        .RST(RST0),
        .SHIFTIN1(1'b0),
        .SHIFTIN2(1'b0),
        .SHIFTOUT1(linker_0),
        .SHIFTOUT2(linker_1),
        .T1(1'b0),
        .T2(1'b0),
        .T3(1'b0),
        .T4(1'b0),
        .TBYTEIN(1'b0),
        .TBYTEOUT(NLW_secondary_TBYTEOUT_UNCONNECTED),
        .TCE(1'b0),
        .TFB(NLW_secondary_TFB_UNCONNECTED),
        .TQ(NLW_secondary_TQ_UNCONNECTED));
endmodule

(* ORIG_REF_NAME = "tmds_serializer" *) 
module tmds_serializer_1
   (tmds_signal_2,
    RST0,
    clk125,
    CLK,
    Q,
    AR);
  output tmds_signal_2;
  output RST0;
  input clk125;
  input CLK;
  input [3:0]Q;
  input [0:0]AR;

  wire [0:0]AR;
  wire CLK;
  wire [3:0]Q;
  wire RST0;
  wire \blue_ser/pwup_rst ;
  wire clk125;
  wire linker_0;
  wire linker_1;
  wire tmds_signal_2;
  wire NLW_primary_OFB_UNCONNECTED;
  wire NLW_primary_SHIFTOUT1_UNCONNECTED;
  wire NLW_primary_SHIFTOUT2_UNCONNECTED;
  wire NLW_primary_TBYTEOUT_UNCONNECTED;
  wire NLW_primary_TFB_UNCONNECTED;
  wire NLW_primary_TQ_UNCONNECTED;
  wire NLW_secondary_OFB_UNCONNECTED;
  wire NLW_secondary_OQ_UNCONNECTED;
  wire NLW_secondary_TBYTEOUT_UNCONNECTED;
  wire NLW_secondary_TFB_UNCONNECTED;
  wire NLW_secondary_TQ_UNCONNECTED;

  (* BOX_TYPE = "PRIMITIVE" *) 
  OSERDESE2 #(
    .DATA_RATE_OQ("DDR"),
    .DATA_RATE_TQ("SDR"),
    .DATA_WIDTH(10),
    .INIT_OQ(1'b0),
    .INIT_TQ(1'b0),
    .IS_CLKDIV_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_D1_INVERTED(1'b0),
    .IS_D2_INVERTED(1'b0),
    .IS_D3_INVERTED(1'b0),
    .IS_D4_INVERTED(1'b0),
    .IS_D5_INVERTED(1'b0),
    .IS_D6_INVERTED(1'b0),
    .IS_D7_INVERTED(1'b0),
    .IS_D8_INVERTED(1'b0),
    .IS_T1_INVERTED(1'b0),
    .IS_T2_INVERTED(1'b0),
    .IS_T3_INVERTED(1'b0),
    .IS_T4_INVERTED(1'b0),
    .SERDES_MODE("MASTER"),
    .SRVAL_OQ(1'b0),
    .SRVAL_TQ(1'b0),
    .TBYTE_CTL("FALSE"),
    .TBYTE_SRC("FALSE"),
    .TRISTATE_WIDTH(1)) 
    primary
       (.CLK(clk125),
        .CLKDIV(CLK),
        .D1(Q[0]),
        .D2(Q[0]),
        .D3(Q[1]),
        .D4(Q[0]),
        .D5(Q[1]),
        .D6(Q[0]),
        .D7(Q[1]),
        .D8(Q[0]),
        .OCE(1'b1),
        .OFB(NLW_primary_OFB_UNCONNECTED),
        .OQ(tmds_signal_2),
        .RST(RST0),
        .SHIFTIN1(linker_0),
        .SHIFTIN2(linker_1),
        .SHIFTOUT1(NLW_primary_SHIFTOUT1_UNCONNECTED),
        .SHIFTOUT2(NLW_primary_SHIFTOUT2_UNCONNECTED),
        .T1(1'b0),
        .T2(1'b0),
        .T3(1'b0),
        .T4(1'b0),
        .TBYTEIN(1'b0),
        .TBYTEOUT(NLW_primary_TBYTEOUT_UNCONNECTED),
        .TCE(1'b0),
        .TFB(NLW_primary_TFB_UNCONNECTED),
        .TQ(NLW_primary_TQ_UNCONNECTED));
  LUT2 #(
    .INIT(4'hE)) 
    primary_i_2
       (.I0(\blue_ser/pwup_rst ),
        .I1(AR),
        .O(RST0));
  FDRE #(
    .INIT(1'b1)) 
    pwup_rst_reg
       (.C(CLK),
        .CE(1'b1),
        .D(1'b0),
        .Q(\blue_ser/pwup_rst ),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  OSERDESE2 #(
    .DATA_RATE_OQ("DDR"),
    .DATA_RATE_TQ("SDR"),
    .DATA_WIDTH(10),
    .INIT_OQ(1'b0),
    .INIT_TQ(1'b0),
    .IS_CLKDIV_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_D1_INVERTED(1'b0),
    .IS_D2_INVERTED(1'b0),
    .IS_D3_INVERTED(1'b0),
    .IS_D4_INVERTED(1'b0),
    .IS_D5_INVERTED(1'b0),
    .IS_D6_INVERTED(1'b0),
    .IS_D7_INVERTED(1'b0),
    .IS_D8_INVERTED(1'b0),
    .IS_T1_INVERTED(1'b0),
    .IS_T2_INVERTED(1'b0),
    .IS_T3_INVERTED(1'b0),
    .IS_T4_INVERTED(1'b0),
    .SERDES_MODE("SLAVE"),
    .SRVAL_OQ(1'b0),
    .SRVAL_TQ(1'b0),
    .TBYTE_CTL("FALSE"),
    .TBYTE_SRC("FALSE"),
    .TRISTATE_WIDTH(1)) 
    secondary
       (.CLK(clk125),
        .CLKDIV(CLK),
        .D1(1'b0),
        .D2(1'b0),
        .D3(Q[2]),
        .D4(Q[3]),
        .D5(1'b0),
        .D6(1'b0),
        .D7(1'b0),
        .D8(1'b0),
        .OCE(1'b1),
        .OFB(NLW_secondary_OFB_UNCONNECTED),
        .OQ(NLW_secondary_OQ_UNCONNECTED),
        .RST(RST0),
        .SHIFTIN1(1'b0),
        .SHIFTIN2(1'b0),
        .SHIFTOUT1(linker_0),
        .SHIFTOUT2(linker_1),
        .T1(1'b0),
        .T2(1'b0),
        .T3(1'b0),
        .T4(1'b0),
        .TBYTEIN(1'b0),
        .TBYTEOUT(NLW_secondary_TBYTEOUT_UNCONNECTED),
        .TCE(1'b0),
        .TFB(NLW_secondary_TFB_UNCONNECTED),
        .TQ(NLW_secondary_TQ_UNCONNECTED));
endmodule

module vram
   (D,
    rgb,
    \tally_reg[4] ,
    \tally_reg[4]_0 ,
    Q,
    state,
    \q_out_reg[9] ,
    \q_out_reg[9]_0 ,
    CLK,
    RAMB18E1_Blue_0,
    pwropt,
    pwropt_1);
  output [1:0]D;
  output [2:0]rgb;
  output [1:0]\tally_reg[4] ;
  output [1:0]\tally_reg[4]_0 ;
  input [0:0]Q;
  input [2:0]state;
  input [0:0]\q_out_reg[9] ;
  input [0:0]\q_out_reg[9]_0 ;
  input CLK;
  input [13:0]RAMB18E1_Blue_0;
  input pwropt;
  input pwropt_1;

  wire CLK;
  wire [1:0]D;
  wire [0:0]Q;
  wire [13:0]RAMB18E1_Blue_0;
  wire RAMB18E1_Blue_ENARDEN_cooolgate_en_sig_2;
  wire RAMB18E1_Green_ENARDEN_cooolgate_en_sig_3;
  wire RAMB18E1_Red_ENARDEN_cooolgate_en_sig_4;
  wire pwropt;
  wire pwropt_1;
  wire [0:0]\q_out_reg[9] ;
  wire [0:0]\q_out_reg[9]_0 ;
  wire [2:0]rgb;
  wire [2:0]state;
  wire [1:0]\tally_reg[4] ;
  wire [1:0]\tally_reg[4]_0 ;
  wire \tcd/vram/RAMB18E1_Blue_cooolgate_en_sig_1 ;
  wire [15:1]NLW_RAMB18E1_Blue_DOADO_UNCONNECTED;
  wire [15:0]NLW_RAMB18E1_Blue_DOBDO_UNCONNECTED;
  wire [1:0]NLW_RAMB18E1_Blue_DOPADOP_UNCONNECTED;
  wire [1:0]NLW_RAMB18E1_Blue_DOPBDOP_UNCONNECTED;
  wire [15:1]NLW_RAMB18E1_Green_DOADO_UNCONNECTED;
  wire [15:0]NLW_RAMB18E1_Green_DOBDO_UNCONNECTED;
  wire [1:0]NLW_RAMB18E1_Green_DOPADOP_UNCONNECTED;
  wire [1:0]NLW_RAMB18E1_Green_DOPBDOP_UNCONNECTED;
  wire [15:1]NLW_RAMB18E1_Red_DOADO_UNCONNECTED;
  wire [15:0]NLW_RAMB18E1_Red_DOBDO_UNCONNECTED;
  wire [1:0]NLW_RAMB18E1_Red_DOPADOP_UNCONNECTED;
  wire [1:0]NLW_RAMB18E1_Red_DOPBDOP_UNCONNECTED;

  (* BOX_TYPE = "PRIMITIVE" *) 
  (* IS_CLOCK_GATED *) 
  (* POWER_OPTED_CE = "ENARDEN=NEW" *) 
  RAMB18E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000),
    .INIT_01(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_02(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_03(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_04(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_05(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_06(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_07(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_08(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_09(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_0A(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_0B(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_0C(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_0D(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_0E(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_0F(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_10(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_11(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_12(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_13(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_14(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_15(256'h00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_16(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_17(256'h00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_18(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_19(256'h00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_1A(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_1B(256'h00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_1C(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_1D(256'h00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_1E(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_1F(256'h00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_20(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_21(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_22(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_23(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_24(256'hAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA00000000000000000000000000000000),
    .INIT_25(256'hAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA),
    .INIT_26(256'hAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA),
    .INIT_27(256'hAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA),
    .INIT_28(256'hAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA),
    .INIT_29(256'hAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA),
    .INIT_2A(256'hAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA),
    .INIT_2B(256'hAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA),
    .INIT_2C(256'hAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA),
    .INIT_2D(256'hAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA),
    .INIT_2E(256'hAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA),
    .INIT_2F(256'h00000000000000000000000000000000AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(18'h00000),
    .INIT_B(18'h00000),
    .INIT_FILE("NONE"),
    .IS_CLKARDCLK_INVERTED(1'b0),
    .IS_CLKBWRCLK_INVERTED(1'b0),
    .IS_ENARDEN_INVERTED(1'b0),
    .IS_ENBWREN_INVERTED(1'b0),
    .IS_RSTRAMARSTRAM_INVERTED(1'b0),
    .IS_RSTRAMB_INVERTED(1'b0),
    .IS_RSTREGARSTREG_INVERTED(1'b0),
    .IS_RSTREGB_INVERTED(1'b0),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("DELAYED_WRITE"),
    .READ_WIDTH_A(1),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(18'h00000),
    .SRVAL_B(18'h00000),
    .WRITE_MODE_A("WRITE_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(0),
    .WRITE_WIDTH_B(0)) 
    RAMB18E1_Blue
       (.ADDRARDADDR(RAMB18E1_Blue_0),
        .ADDRBWRADDR({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CLKARDCLK(CLK),
        .CLKBWRCLK(1'b0),
        .DIADI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIBDI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIPADIP({1'b0,1'b0}),
        .DIPBDIP({1'b0,1'b0}),
        .DOADO({NLW_RAMB18E1_Blue_DOADO_UNCONNECTED[15:1],rgb[0]}),
        .DOBDO(NLW_RAMB18E1_Blue_DOBDO_UNCONNECTED[15:0]),
        .DOPADOP(NLW_RAMB18E1_Blue_DOPADOP_UNCONNECTED[1:0]),
        .DOPBDOP(NLW_RAMB18E1_Blue_DOPBDOP_UNCONNECTED[1:0]),
        .ENARDEN(RAMB18E1_Blue_ENARDEN_cooolgate_en_sig_2),
        .ENBWREN(1'b0),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .WEA({1'b0,1'b0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0}));
  LUT2 #(
    .INIT(4'he)) 
    RAMB18E1_Blue_ENARDEN_cooolgate_en_gate_2
       (.I0(\tcd/vram/RAMB18E1_Blue_cooolgate_en_sig_1 ),
        .I1(pwropt_1),
        .O(RAMB18E1_Blue_ENARDEN_cooolgate_en_sig_2));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* IS_CLOCK_GATED *) 
  (* POWER_OPTED_CE = "ENARDEN=NEW" *) 
  RAMB18E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000),
    .INIT_01(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_02(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_03(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_04(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_05(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_06(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_07(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_08(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_09(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_0A(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_0B(256'h00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_0C(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_0D(256'h00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_0E(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_0F(256'h00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_10(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_11(256'h00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_12(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_13(256'h00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'hCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC00000000000000000000000000000000),
    .INIT_25(256'hCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC),
    .INIT_26(256'hCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC),
    .INIT_27(256'hCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC),
    .INIT_28(256'hCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC),
    .INIT_29(256'hCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC),
    .INIT_2A(256'hCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC),
    .INIT_2B(256'hCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC),
    .INIT_2C(256'hCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC),
    .INIT_2D(256'hCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC),
    .INIT_2E(256'hCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC),
    .INIT_2F(256'h00000000000000000000000000000000CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(18'h00000),
    .INIT_B(18'h00000),
    .INIT_FILE("NONE"),
    .IS_CLKARDCLK_INVERTED(1'b0),
    .IS_CLKBWRCLK_INVERTED(1'b0),
    .IS_ENARDEN_INVERTED(1'b0),
    .IS_ENBWREN_INVERTED(1'b0),
    .IS_RSTRAMARSTRAM_INVERTED(1'b0),
    .IS_RSTRAMB_INVERTED(1'b0),
    .IS_RSTREGARSTREG_INVERTED(1'b0),
    .IS_RSTREGB_INVERTED(1'b0),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("DELAYED_WRITE"),
    .READ_WIDTH_A(1),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(18'h00000),
    .SRVAL_B(18'h00000),
    .WRITE_MODE_A("WRITE_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(0),
    .WRITE_WIDTH_B(0)) 
    RAMB18E1_Green
       (.ADDRARDADDR(RAMB18E1_Blue_0),
        .ADDRBWRADDR({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CLKARDCLK(CLK),
        .CLKBWRCLK(1'b0),
        .DIADI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIBDI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIPADIP({1'b0,1'b0}),
        .DIPBDIP({1'b0,1'b0}),
        .DOADO({NLW_RAMB18E1_Green_DOADO_UNCONNECTED[15:1],rgb[1]}),
        .DOBDO(NLW_RAMB18E1_Green_DOBDO_UNCONNECTED[15:0]),
        .DOPADOP(NLW_RAMB18E1_Green_DOPADOP_UNCONNECTED[1:0]),
        .DOPBDOP(NLW_RAMB18E1_Green_DOPBDOP_UNCONNECTED[1:0]),
        .ENARDEN(RAMB18E1_Green_ENARDEN_cooolgate_en_sig_3),
        .ENBWREN(1'b0),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .WEA({1'b0,1'b0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0}));
  LUT2 #(
    .INIT(4'he)) 
    RAMB18E1_Green_ENARDEN_cooolgate_en_gate_4
       (.I0(\tcd/vram/RAMB18E1_Blue_cooolgate_en_sig_1 ),
        .I1(pwropt_1),
        .O(RAMB18E1_Green_ENARDEN_cooolgate_en_sig_3));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* IS_CLOCK_GATED *) 
  (* POWER_OPTED_CE = "ENARDEN=NEW" *) 
  RAMB18E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000),
    .INIT_01(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_02(256'h00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_03(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_04(256'h00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_05(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_06(256'h00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_07(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_08(256'h00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_09(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_0A(256'h00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_0B(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_0C(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_0D(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_0E(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_0F(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_10(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_11(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_12(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_13(256'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'hF0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F000000000000000000000000000000000),
    .INIT_25(256'hF0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0),
    .INIT_26(256'hF0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0),
    .INIT_27(256'hF0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0),
    .INIT_28(256'hF0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0),
    .INIT_29(256'hF0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0),
    .INIT_2A(256'hF0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0),
    .INIT_2B(256'hF0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0),
    .INIT_2C(256'hF0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0),
    .INIT_2D(256'hF0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0),
    .INIT_2E(256'hF0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0),
    .INIT_2F(256'h00000000000000000000000000000000F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(18'h00000),
    .INIT_B(18'h00000),
    .INIT_FILE("NONE"),
    .IS_CLKARDCLK_INVERTED(1'b0),
    .IS_CLKBWRCLK_INVERTED(1'b0),
    .IS_ENARDEN_INVERTED(1'b0),
    .IS_ENBWREN_INVERTED(1'b0),
    .IS_RSTRAMARSTRAM_INVERTED(1'b0),
    .IS_RSTRAMB_INVERTED(1'b0),
    .IS_RSTREGARSTREG_INVERTED(1'b0),
    .IS_RSTREGB_INVERTED(1'b0),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("DELAYED_WRITE"),
    .READ_WIDTH_A(1),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(18'h00000),
    .SRVAL_B(18'h00000),
    .WRITE_MODE_A("WRITE_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(0),
    .WRITE_WIDTH_B(0)) 
    RAMB18E1_Red
       (.ADDRARDADDR(RAMB18E1_Blue_0),
        .ADDRBWRADDR({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CLKARDCLK(CLK),
        .CLKBWRCLK(1'b0),
        .DIADI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIBDI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIPADIP({1'b0,1'b0}),
        .DIPBDIP({1'b0,1'b0}),
        .DOADO({NLW_RAMB18E1_Red_DOADO_UNCONNECTED[15:1],rgb[2]}),
        .DOBDO(NLW_RAMB18E1_Red_DOBDO_UNCONNECTED[15:0]),
        .DOPADOP(NLW_RAMB18E1_Red_DOPADOP_UNCONNECTED[1:0]),
        .DOPBDOP(NLW_RAMB18E1_Red_DOPBDOP_UNCONNECTED[1:0]),
        .ENARDEN(RAMB18E1_Red_ENARDEN_cooolgate_en_sig_4),
        .ENBWREN(1'b0),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .WEA({1'b0,1'b0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0}));
  LUT2 #(
    .INIT(4'he)) 
    RAMB18E1_Red_ENARDEN_cooolgate_en_gate_6
       (.I0(\tcd/vram/RAMB18E1_Blue_cooolgate_en_sig_1 ),
        .I1(pwropt_1),
        .O(RAMB18E1_Red_ENARDEN_cooolgate_en_sig_4));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hF33D)) 
    \q_out[8]_i_1 
       (.I0(rgb[2]),
        .I1(state[0]),
        .I2(state[1]),
        .I3(state[2]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hFFFD)) 
    \q_out[8]_i_1__0 
       (.I0(rgb[1]),
        .I1(state[2]),
        .I2(state[1]),
        .I3(state[0]),
        .O(\tally_reg[4] [0]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hFFFD)) 
    \q_out[8]_i_1__1 
       (.I0(rgb[0]),
        .I1(state[2]),
        .I2(state[1]),
        .I3(state[0]),
        .O(\tally_reg[4]_0 [0]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hF0FFFF06)) 
    \q_out[9]_i_1 
       (.I0(Q),
        .I1(rgb[2]),
        .I2(state[2]),
        .I3(state[1]),
        .I4(state[0]),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hFFFFFFF6)) 
    \q_out[9]_i_1__0 
       (.I0(\q_out_reg[9] ),
        .I1(rgb[1]),
        .I2(state[2]),
        .I3(state[1]),
        .I4(state[0]),
        .O(\tally_reg[4] [1]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFFFFFFF6)) 
    \q_out[9]_i_1__1 
       (.I0(\q_out_reg[9]_0 ),
        .I1(rgb[0]),
        .I2(state[2]),
        .I3(state[1]),
        .I4(state[0]),
        .O(\tally_reg[4]_0 [1]));
  FDCE #(
    .INIT(1'b1)) 
    \tcd/vram/RAMB18E1_Blue_cooolgate_en_gate_1_cooolDelFlop 
       (.C(CLK),
        .CE(1'b1),
        .CLR(1'b0),
        .D(pwropt),
        .Q(\tcd/vram/RAMB18E1_Blue_cooolgate_en_sig_1 ));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

endmodule
`endif
