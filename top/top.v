`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.11.2026 10:46:32
// Design Name: 
// Module Name: top
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
/*
module top (
    inout [14:0] DDR_addr,
    inout [2:0]  DDR_ba,
    inout        DDR_cas_n,
    inout        DDR_ck_n,
    inout        DDR_ck_p,
    inout        DDR_cke,
    inout        DDR_cs_n,
    inout [3:0]  DDR_dm,
    inout [31:0] DDR_dq,
    inout [3:0]  DDR_dqs_n,
    inout [3:0]  DDR_dqs_p,
    inout        DDR_odt,
    inout        DDR_ras_n,
    inout        DDR_reset_n,
    inout        DDR_we_n,
    inout        FIXED_IO_ddr_vrn,
    inout        FIXED_IO_ddr_vrp,
    inout [53:0] FIXED_IO_mio,
    inout        FIXED_IO_ps_clk,
    inout        FIXED_IO_ps_porb,
    inout        FIXED_IO_ps_srstb,
    input        BTNC,
    output reg [7:0] LED
);
    wire clk_100;
    wire ps_txd;                       // PS UART0 transmit (from the ARM)

    design_1_wrapper design_1_i (
        .DDR_addr(DDR_addr), .DDR_ba(DDR_ba), .DDR_cas_n(DDR_cas_n),
        .DDR_ck_n(DDR_ck_n), .DDR_ck_p(DDR_ck_p), .DDR_cke(DDR_cke),
        .DDR_cs_n(DDR_cs_n), .DDR_dm(DDR_dm), .DDR_dq(DDR_dq),
        .DDR_dqs_n(DDR_dqs_n), .DDR_dqs_p(DDR_dqs_p), .DDR_odt(DDR_odt),
        .DDR_ras_n(DDR_ras_n), .DDR_reset_n(DDR_reset_n), .DDR_we_n(DDR_we_n),
        .FIXED_IO_ddr_vrn(FIXED_IO_ddr_vrn), .FIXED_IO_ddr_vrp(FIXED_IO_ddr_vrp),
        .FIXED_IO_mio(FIXED_IO_mio), .FIXED_IO_ps_clk(FIXED_IO_ps_clk),
        .FIXED_IO_ps_porb(FIXED_IO_ps_porb), .FIXED_IO_ps_srstb(FIXED_IO_ps_srstb),
        .FCLK_CLK0_0(clk_100),         // note the _0 in your design's port name
        .UART_0_0_rxd(1'b1),           // PS UART0 receive: unused, held idle
        .UART_0_0_txd(ps_txd)          // PS UART0 transmit -> your receiver
    );

    wire [7:0] rx_data;
    wire       rx_valid;

    uart_rx #(.CLK_HZ(100_000_000), .BAUD(115200)) u_rx (
        .clk(clk_100), .rst(BTNC), .rx(ps_txd),
        .data(rx_data), .valid(rx_valid)
    );

    always @(posedge clk_100)
        if (BTNC)          LED <= 8'h00;
        else if (rx_valid) LED <= rx_data;      // shows the last received ASCII code
endmodule

*/
/*

module top (
    inout [14:0] DDR_addr,
    inout [2:0]  DDR_ba,
    inout        DDR_cas_n,
    inout        DDR_ck_n,
    inout        DDR_ck_p,
    inout        DDR_cke,
    inout        DDR_cs_n,
    inout [3:0]  DDR_dm,
    inout [31:0] DDR_dq,
    inout [3:0]  DDR_dqs_n,
    inout [3:0]  DDR_dqs_p,
    inout        DDR_odt,
    inout        DDR_ras_n,
    inout        DDR_reset_n,
    inout        DDR_we_n,
    inout        FIXED_IO_ddr_vrn,
    inout        FIXED_IO_ddr_vrp,
    inout [53:0] FIXED_IO_mio,
    inout        FIXED_IO_ps_clk,
    inout        FIXED_IO_ps_porb,
    inout        FIXED_IO_ps_srstb,
    input        BTNC,
    output reg [7:0] LED,
    // OLED
    output       oled_spi_clk,
    output       oled_spi_data,
    output       oled_vdd,
    output       oled_vbat,
    output       oled_reset_n,
        output       oled_cs_n,
    output       oled_dc_n
);
    wire clk_100;
    wire ps_txd;                       // PS UART0 transmit (from the ARM)

    design_1_wrapper design_1_i (
        .DDR_addr(DDR_addr), .DDR_ba(DDR_ba), .DDR_cas_n(DDR_cas_n),
        .DDR_ck_n(DDR_ck_n), .DDR_ck_p(DDR_ck_p), .DDR_cke(DDR_cke),
        .DDR_cs_n(DDR_cs_n), .DDR_dm(DDR_dm), .DDR_dq(DDR_dq),
        .DDR_dqs_n(DDR_dqs_n), .DDR_dqs_p(DDR_dqs_p), .DDR_odt(DDR_odt),
        .DDR_ras_n(DDR_ras_n), .DDR_reset_n(DDR_reset_n), .DDR_we_n(DDR_we_n),
        .FIXED_IO_ddr_vrn(FIXED_IO_ddr_vrn), .FIXED_IO_ddr_vrp(FIXED_IO_ddr_vrp),
        .FIXED_IO_mio(FIXED_IO_mio), .FIXED_IO_ps_clk(FIXED_IO_ps_clk),
        .FIXED_IO_ps_porb(FIXED_IO_ps_porb), .FIXED_IO_ps_srstb(FIXED_IO_ps_srstb),
        .FCLK_CLK0_0(clk_100),
        .UART_0_0_rxd(1'b1),
        .UART_0_0_txd(ps_txd)
    );

    // ---------- UART receiver ----------
    wire [7:0] rx_data;
    wire       rx_valid;

    uart_rx #(.CLK_HZ(100_000_000), .BAUD(115200)) u_rx (
        .clk(clk_100), .rst(BTNC), .rx(ps_txd),
        .data(rx_data), .valid(rx_valid)
    );

    // LEDs keep showing the last received ASCII code (handy for debugging)
    always @(posedge clk_100)
        if (BTNC)          LED <= 8'h00;
        else if (rx_valid) LED <= rx_data;

    // ---------- glue: UART byte -> oledControl ----------
       // ---------- glue: UART byte -> oledControl (clears screen after reset) ----------
    wire printable = rx_valid && (rx_data >= 8'd32) && (rx_data < 8'd127);

    localparam G_IDLE = 1'b0, G_SEND = 1'b1;
    reg       g_state;
    reg [6:0] sendData;
    reg       sendDataValid;
    wire      sendDone;
    reg       clearing;
    reg [6:0] clr_cnt;

    always @(posedge clk_100) begin
        if (BTNC) begin
            g_state       <= G_IDLE;
            sendDataValid <= 1'b0;
            clearing      <= 1'b1;
            clr_cnt       <= 7'd0;
        end else begin
            case (g_state)
                G_IDLE:
                    if (clearing) begin
                        if (!sendDone) begin
                            sendData      <= 7'h20;     // space
                            sendDataValid <= 1'b1;
                            g_state       <= G_SEND;
                        end
                    end else if (printable && !sendDone) begin
                        sendData      <= rx_data[6:0];
                        sendDataValid <= 1'b1;
                        g_state       <= G_SEND;
                    end
                G_SEND:
                    if (sendDone) begin
                        sendDataValid <= 1'b0;
                        g_state       <= G_IDLE;
                        if (clearing) begin
                            clr_cnt <= clr_cnt + 1'b1;
                            if (clr_cnt == 7'd63) clearing <= 1'b0;
                        end
                    end
            endcase
        end
    end

    // ---------- your OLED code, unchanged ----------
    oledControl OC (
        .clock(clk_100),
        .reset(BTNC),
        .oled_spi_clk(oled_spi_clk),
        .oled_spi_data(oled_spi_data),
        .oled_vdd(oled_vdd),
        .oled_vbat(oled_vbat),
        .oled_reset_n(oled_reset_n),
        .oled_dc_n(oled_dc_n),
        .sendData(sendData),
        .sendDataValid(sendDataValid),
        .sendDone(sendDone)
    );
        assign oled_cs_n = 1'b0;     // OLED always selected
endmodule*/


module top (
    inout [14:0] DDR_addr,
    inout [2:0]  DDR_ba,
    inout        DDR_cas_n,
    inout        DDR_ck_n,
    inout        DDR_ck_p,
    inout        DDR_cke,
    inout        DDR_cs_n,
    inout [3:0]  DDR_dm,
    inout [31:0] DDR_dq,
    inout [3:0]  DDR_dqs_n,
    inout [3:0]  DDR_dqs_p,
    inout        DDR_odt,
    inout        DDR_ras_n,
    inout        DDR_reset_n,
    inout        DDR_we_n,
    inout        FIXED_IO_ddr_vrn,
    inout        FIXED_IO_ddr_vrp,
    inout [53:0] FIXED_IO_mio,
    inout        FIXED_IO_ps_clk,
    inout        FIXED_IO_ps_porb,
    inout        FIXED_IO_ps_srstb,
    input        BTNC,
    input        clock_osc,            // board 100 MHz oscillator (Y9) = OLED clock domain
    output reg [7:0] LED,
    output       oled_cs_n,
    output       oled_spi_clk,
    output       oled_spi_data,
    output       oled_vdd,
    output       oled_vbat,
    output       oled_reset_n,
    output       oled_dc_n
);
    wire clk_100;                      // PS clock (UART / write domain)
    wire ps_txd;

    design_1_wrapper design_1_i (
        .DDR_addr(DDR_addr), .DDR_ba(DDR_ba), .DDR_cas_n(DDR_cas_n),
        .DDR_ck_n(DDR_ck_n), .DDR_ck_p(DDR_ck_p), .DDR_cke(DDR_cke),
        .DDR_cs_n(DDR_cs_n), .DDR_dm(DDR_dm), .DDR_dq(DDR_dq),
        .DDR_dqs_n(DDR_dqs_n), .DDR_dqs_p(DDR_dqs_p), .DDR_odt(DDR_odt),
        .DDR_ras_n(DDR_ras_n), .DDR_reset_n(DDR_reset_n), .DDR_we_n(DDR_we_n),
        .FIXED_IO_ddr_vrn(FIXED_IO_ddr_vrn), .FIXED_IO_ddr_vrp(FIXED_IO_ddr_vrp),
        .FIXED_IO_mio(FIXED_IO_mio), .FIXED_IO_ps_clk(FIXED_IO_ps_clk),
        .FIXED_IO_ps_porb(FIXED_IO_ps_porb), .FIXED_IO_ps_srstb(FIXED_IO_ps_srstb),
        .FCLK_CLK0_0(clk_100),
        .UART_0_0_rxd(1'b1),
        .UART_0_0_txd(ps_txd)
    );

    assign oled_cs_n = 1'b0;

    // ---------- reset synchronized into each domain ----------
    reg [1:0] rw_s = 2'b11, rr_s = 2'b11;
    always @(posedge clk_100)   rw_s <= {rw_s[0], BTNC};
    always @(posedge clock_osc) rr_s <= {rr_s[0], BTNC};
    wire rst_w = rw_s[1];
    wire rst_r = rr_s[1];

    // ================= WRITE DOMAIN (clk_100) =================
    wire [7:0] rx_data;
    wire       rx_valid;

    uart_rx #(.CLK_HZ(100_000_000), .BAUD(115200)) u_rx (
        .clk(clk_100), .rst(rst_w), .rx(ps_txd),
        .data(rx_data), .valid(rx_valid)
    );

    always @(posedge clk_100)
        if (rst_w)         LED <= 8'h00;
        else if (rx_valid) LED <= rx_data;

    wire wr = rx_valid && (rx_data >= 8'd32) && (rx_data < 8'd127);

    // ================= FIFO (the clock domain crossing) =================
    wire [7:0] fifo_dout;
    wire       full, empty;
    reg        rd;

    FIFOO #(.depth(64), .width(8)) u_fifo (
        .data_in(rx_data),
        .clk_wr(clk_100),    .rst_wr(rst_w), .wr(wr),
        .clk_rd(clock_osc),  .rst_rd(rst_r), .rd(rd),
        .data_out(fifo_dout), .full(full), .empty(empty)
    );

    // ================= READ DOMAIN (clock_osc) =================
    localparam IDLE = 2'd0, FETCH = 2'd1, LATCH = 2'd2, SEND = 2'd3;
    reg [1:0] state;
    reg [6:0] sendData;
    reg       sendDataValid;
    wire      sendDone;
    reg       clearing;
    reg [6:0] clr_cnt;

    always @(posedge clock_osc) begin
        if (rst_r) begin
            state <= IDLE; rd <= 1'b0; sendDataValid <= 1'b0;
            clearing <= 1'b1; clr_cnt <= 7'd0;
        end else begin
            rd <= 1'b0;
            case (state)
                IDLE: if (!sendDone) begin
                    if (clearing) begin                       // wipe screen after reset
                        sendData <= 7'h20; sendDataValid <= 1'b1; state <= SEND;
                    end else if (!empty) begin
                        rd <= 1'b1; state <= FETCH;
                    end
                end
                FETCH: state <= LATCH;
                LATCH: begin
                    sendData <= fifo_dout[6:0]; sendDataValid <= 1'b1; state <= SEND;
                end
                SEND: if (sendDone) begin
                    sendDataValid <= 1'b0; state <= IDLE;
                    if (clearing) begin
                        clr_cnt <= clr_cnt + 1'b1;
                        if (clr_cnt == 7'd63) clearing <= 1'b0;
                    end
                end
            endcase
        end
    end

    oledControl OC (
        .clock(clock_osc), .reset(rst_r),
        .oled_spi_clk(oled_spi_clk), .oled_spi_data(oled_spi_data),
        .oled_vdd(oled_vdd), .oled_vbat(oled_vbat),
        .oled_reset_n(oled_reset_n), .oled_dc_n(oled_dc_n),
        .sendData(sendData), .sendDataValid(sendDataValid),
        .sendDone(sendDone)
    );
endmodule