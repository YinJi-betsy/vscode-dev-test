module flow_led #(
    parameter CLK_FREQ = 50_000_000,
    parameter FLOW_HZ  = 2
) (
    input            clk,
    input            rst_n,
    output reg [7:0] led
);

localparam integer CNT_MAX = CLK_FREQ / FLOW_HZ - 1;

reg [31:0] cnt;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        cnt <= 32'd0;
        led <= 8'b0000_0001;
    end else if (cnt == CNT_MAX) begin
        cnt <= 32'd0;
        if (led == 8'b1000_0000) begin
            led <= 8'b0000_0001;
        end else begin
            led <= led << 1;
        end
    end else begin
        cnt <= cnt + 1'b1;
    end
end

endmodule
