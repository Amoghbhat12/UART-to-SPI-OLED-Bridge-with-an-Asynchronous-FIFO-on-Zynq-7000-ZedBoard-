// Read pointer, read address and empty flag (read clock domain).
// rq2_wptr: write pointer (Gray) synchronized into the read clock domain.
module rptr_empty #(parameter size = 4)
(
    input  [size:0]   rq2_wptr,
    input             rinc,
    input             rclk,
    input             rst,        // active low, asynchronous
    output reg [size:0] rptr,     // Gray pointer, crosses to the write domain
    output [size-1:0] raddr,
    output reg        rempty
);
    reg  [size:0] rbin;           // binary read pointer
    wire [size:0] rgray_nxt, rbin_nxt;
    wire          rempty_val;

    always @(posedge rclk or negedge rst) begin
        if (!rst) {rbin, rptr} <= 0;
        else      {rbin, rptr} <= {rbin_nxt, rgray_nxt};
    end

    assign raddr      = rbin[size-1:0];                // memory address
    assign rbin_nxt   = rbin + (rinc & ~rempty);       // advance only if not empty
    assign rgray_nxt  = (rbin_nxt >> 1) ^ rbin_nxt;    // binary to Gray

    // Empty: next read pointer equals the synchronized write pointer
    assign rempty_val = (rgray_nxt == rq2_wptr);

    always @(posedge rclk or negedge rst) begin
        if (!rst) rempty <= 1'b1;
        else      rempty <= rempty_val;
    end
endmodule
