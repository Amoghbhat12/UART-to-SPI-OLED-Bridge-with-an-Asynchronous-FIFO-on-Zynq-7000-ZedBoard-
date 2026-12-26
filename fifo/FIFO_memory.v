// Dual-port storage: synchronous write (wclk), combinational read.
module memory #(parameter size = 8, parameter addr = 4)
(
    input  [size-1:0] wdata,
    input  [addr-1:0] waddr,
    input  [addr-1:0] raddr,
    input             wclk_en,
    input             wfull,
    input             wclk,
    output [size-1:0] rdata
);
    localparam depth = 1 << addr;
    reg [size-1:0] mem [0:depth-1];     // [word width] mem [number of words]

    assign rdata = mem[raddr];

    always @(posedge wclk) begin
        if (wclk_en && !wfull)
            mem[waddr] <= wdata;
    end
endmodule
