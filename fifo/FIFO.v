// Asynchronous FIFO: depth = 2**asize, width = dsize.
module fifo #(parameter dsize = 8, parameter asize = 4)
(
    input  [dsize-1:0] wdata,
    input              winc, wclk, w_rst,     // write side, w_rst active low
    input              rinc, rclk, r_rst,     // read side,  r_rst active low
    output [dsize-1:0] rdata,
    output             wfull, rempty
);
    wire [asize-1:0] waddr, raddr;
    wire [asize:0]   wptr, rptr, wq2_rptr, rq2_wptr;

    // read pointer -> write clock domain
    two_ff_sync #(asize + 1) sync_r2w (
        .din(rptr), .clk(wclk), .rst(w_rst), .q2(wq2_rptr)
    );

    // write pointer -> read clock domain
    two_ff_sync #(asize + 1) sync_w2r (
        .din(wptr), .clk(rclk), .rst(r_rst), .q2(rq2_wptr)
    );

    writeside #(asize) ws (
        .wq2_rptr(wq2_rptr), .winc(winc), .wclk(wclk), .rst(w_rst),
        .waddr(waddr), .wptr(wptr), .wfull(wfull)
    );

    rptr_empty #(asize) rs (
        .rq2_wptr(rq2_wptr), .rinc(rinc), .rclk(rclk), .rst(r_rst),
        .rptr(rptr), .raddr(raddr), .rempty(rempty)
    );

    memory #(dsize, asize) mem (
        .wdata(wdata), .waddr(waddr), .raddr(raddr),
        .wclk_en(winc), .wfull(wfull), .wclk(wclk), .rdata(rdata)
    );
endmodule
