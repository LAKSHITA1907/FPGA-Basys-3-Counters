
module decimal_up_down_counter (
    input  wire clk,
    input  wire reset,
    input  wire direction,

    output reg  [7:0] seg,
    output reg  [3:0] an

);

    
    // 1s CLOCK ENABLE

    reg [26:0] clk_count;
    wire count_tick;

    assign count_tick = (clk_count == 27'd99999999);

    always @(posedge clk) begin

        if (reset)
            clk_count <= 0;

        else if (count_tick)
            clk_count <= 0;

        else
            clk_count <= clk_count + 1'b1;

    end

    // DECIMAL UP/DOWN COUNTER


    reg [3:0] count;

    always @(posedge clk) begin

        if (reset)
            count <= 4'd0;

        else if (count_tick) begin

            if (direction == 1'b1) begin

                // UP COUNTER
                if (count == 4'd9)
                    count <= 4'd0;
                else
                    count <= count + 1'b1;

            end

            else begin

                // DOWN COUNTER
                if (count == 4'd0)
                    count <= 4'd9;
                else
                    count <= count - 1'b1;

            end

        end

    end


    // DISPLAY MULTIPLEXING CLOCK

    reg [16:0] refresh_count;
    reg [1:0] scan_sel;

    always @(posedge clk) begin

        if (reset) begin

            refresh_count <= 0;
            scan_sel <= 0;

        end

        else if (refresh_count == 17'd99999) begin

            refresh_count <= 0;
            scan_sel <= scan_sel + 1'b1;

        end

        else begin

            refresh_count <= refresh_count + 1'b1;

        end

    end


    reg [3:0] digit;

    always @(*) begin

        case (scan_sel)

            2'b00: begin
                an = 4'b1110;
                digit = count;
            end

            2'b01: begin
                an = 4'b1101;
                digit = 4'd0;
            end

            2'b10: begin
                an = 4'b1011;
                digit = 4'd0;
            end

            2'b11: begin
                an = 4'b0111;
                digit = 4'd0;
            end

            default: begin
                an = 4'b1111;
                digit = 4'd0;
            end

        endcase

    end


    // SEVEN SEGMENT DECODER

    // Active LOW segment outputs
    // seg[7:0] = DP, G, F, E, D, C, B, A

    always @(*) begin

        case (digit)

            4'd0: seg = 8'b11000000;
            4'd1: seg = 8'b11111001;
            4'd2: seg = 8'b10100100;
            4'd3: seg = 8'b10110000;
            4'd4: seg = 8'b10011001;
            4'd5: seg = 8'b10010010;
            4'd6: seg = 8'b10000010;
            4'd7: seg = 8'b11111000;
            4'd8: seg = 8'b10000000;
            4'd9: seg = 8'b10010000;

            default: seg = 8'b11111111;

        endcase

    end

endmodule
