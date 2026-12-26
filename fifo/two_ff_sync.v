// Two-flip-flop synchronizer for a Gray-coded pointer.
// din is launched in another clock domain; q2 is stable in the clk domain.
module two_ff_sync #(parameter size = 5)
(
    input  [size-1:0] din,
    input             clk,
    input             rst,        // active low, asynchronous
    output [size-1:0] q2
);
    (* ASYNC_REG = "TRUE" *) reg [size-1:0] q1;
    (* ASYNC_REG = "TRUE" *) reg [size-1:0] q2_r;

    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            q1   <= 0;
            q2_r <= 0;
        end else begin
            q1   <= din;
            q2_r <= q1;
        end
    end

    assign q2 = q2_r;
endmodule
