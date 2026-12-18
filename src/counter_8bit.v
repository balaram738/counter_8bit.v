`timescale 1ns/1ps

module counter_8bit (
    input  wire       clk,
    input  wire       rst_n,    // Active-low synchronous reset
    input  wire       enable,
    input  wire       up_down,  // 1 = count up, 0 = count down
    output reg  [7:0] count,
    output reg        wrap      // High on 8'hFF -> 8'h00 or 8'h00 -> 8'hFF
);

    always @(posedge clk) begin
        if (!rst_n) begin
            count <= 8'd0;
            wrap  <= 1'b0;
        end else if (enable) begin
            if (up_down) begin
                wrap  <= (count == 8'hFF);
                count <= count + 8'd1;
            end else begin
                wrap  <= (count == 8'h00);
                count <= count - 8'd1;
            end
        end else begin
            wrap <= 1'b0;
        end
    end

endmodule
