// Write pointer, write address and full flag (write clock domain).
// wq2_rptr: read pointer (Gray) synchronized into the write clock domain.
module writeside #(parameter size = 4)
(
    input  [size:0]   wq2_rptr,
    input             winc,
    input             wclk,
    input             rst,        // active low, asynchronous
    output [size-1:0] waddr,
    output reg [size:0] wptr,     // Gray pointer, crosses to the read domain
    output reg        wfull
);
    reg  [size:0] wbin;           // binary write pointer
    wire [size:0] wgray_nxt, wbin_nxt;
    wire          wfull_val;

    always @(posedge wclk or negedge rst) begin
        if (!rst) {wbin, wptr} <= 0;
        else      {wbin, wptr} <= {wbin_nxt, wgray_nxt};
    end

    assign waddr     = wbin[size-1:0];                 // memory address
    assign wbin_nxt  = wbin + (winc & ~wfull);         // advance only if not full
    assign wgray_nxt = (wbin_nxt >> 1) ^ wbin_nxt;     // binary to Gray

    // Full: next write pointer is one lap ahead of the synchronized read pointer
    assign wfull_val = (wgray_nxt == {~wq2_rptr[size:size-1], wq2_rptr[size-2:0]});

    always @(posedge wclk or negedge rst) begin
        if (!rst) wfull <= 1'b0;
        else      wfull <= wfull_val;
    end
endmodule
