
module binary_counter (
    input  wire clk,
    input  wire reset,
    output reg  [3:0] led
);

    // Clock divider for 1s counting interval
    reg [26:0] clk_count;

    // Clock enable signal
    wire tick;

    // 100 MHz / 1 Hz = 100,000,000
    assign tick = (clk_count == 27'd99999999);

    //Clock divider
    always @(posedge clk) begin
        if (reset) begin
            clk_count <= 27'd0;
        end
        else if (tick) begin
            clk_count <= 27'd0;
        end
        else begin
            clk_count <= clk_count + 1'b1;
        end
    end

    // 4 bit binary up counter
    always @(posedge clk) begin
        if (reset) begin
            led <= 4'b0000;
        end
        else if (tick) begin
            led <= led + 1'b1;
        end
    end

endmodule
