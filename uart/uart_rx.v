`timescale 1 ps / 1 ps


module uart_rx #(
    parameter CLK_HZ = 100_000_000,
    parameter BAUD   = 115200
)(
    input  wire       clk,
    input  wire       rst,
    input  wire       rx,
    output reg  [7:0] data,
    output reg        valid
);
    localparam CPB = CLK_HZ / BAUD;          // clocks per bit (868)
    localparam IDLE = 2'd0, START = 2'd1, DATA = 2'd2, STOP = 2'd3;

    reg [1:0]  state;
    reg [15:0] cnt;
    reg [2:0]  idx;
    reg rx_s1, rx_s2;                        // 2-FF synchronizer

    always @(posedge clk) begin
        rx_s1 <= rx;
        rx_s2 <= rx_s1;
    end

    always @(posedge clk) begin
        if (rst) begin
            state <= IDLE; cnt <= 0; idx <= 0; data <= 0; valid <= 0;
        end else begin
            valid <= 0;
            case (state)
                IDLE: begin
                    cnt <= 0; idx <= 0;
                    if (!rx_s2) state <= START;
                end
                START: begin
                    if (cnt == CPB/2 - 1) begin
                        cnt <= 0;
                        state <= rx_s2 ? IDLE : DATA;
                    end else cnt <= cnt + 1;
                end
                DATA: begin
                    if (cnt == CPB - 1) begin
                        cnt <= 0;
                        data[idx] <= rx_s2;
                        if (idx == 7) state <= STOP;
                        else idx <= idx + 1;
                    end else cnt <= cnt + 1;
                end
                STOP: begin
                    if (cnt == CPB - 1) begin
                        cnt <= 0;
                        valid <= 1;
                        state <= IDLE;
                    end else cnt <= cnt + 1;
                end
            endcase
        end
    end
endmodule