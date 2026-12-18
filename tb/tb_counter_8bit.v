`timescale 1ns/1ps

module tb_counter_8bit;
    reg        clk = 0;
    reg        rst_n;
    reg        enable;
    reg        up_down;
    wire [7:0] count;
    wire       wrap;

    integer errors = 0;
    integer i;
    reg [7:0] exp_c;
    reg       exp_w;

    counter_8bit dut (
        .clk(clk),
        .rst_n(rst_n),
        .enable(enable),
        .up_down(up_down),
        .count(count),
        .wrap(wrap)
    );

    always #5 clk = ~clk; // 100 MHz clock (10 ns period)

    task check_expect(input [7:0] exp_count, input exp_wrap, input [8*24-1:0] tag);
        begin
            @(negedge clk);
            if (count !== exp_count || wrap !== exp_wrap) begin
                $display("FAIL [%0t] %0s: got count=%h wrap=%b, expected count=%h wrap=%b",
                         $time, tag, count, wrap, exp_count, exp_wrap);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        $dumpfile("sim/dump.vcd");
        $dumpvars(0, tb_counter_8bit);

        // 1. Reset hold check
        rst_n   = 0;
        enable  = 0;
        up_down = 1;
        repeat (2) @(posedge clk);
        check_expect(8'h00, 1'b0, "reset_hold");

        // 2. Count up through 8'hFF -> 8'h00 wrap
        @(negedge clk);
        rst_n   = 1;
        enable  = 1;
        up_down = 1;
        exp_c   = 8'h00;
        for (i = 0; i < 260; i = i + 1) begin
            exp_w = (exp_c == 8'hFF);
            exp_c = exp_c + 8'd1;
            @(posedge clk);
            check_expect(exp_c, exp_w, "count_up");
        end

// 3. Pause check (enable = 0 holds count, clears wrap)
        @(negedge clk);
        enable = 0;
        @(posedge clk);
        check_expect(8'h05, 1'b0, "pause_check");
        

        // 4. Count down through 8'h00 -> 8'hFF wrap
        @(negedge clk);
        enable  = 1;
        up_down = 0;
        exp_c   = count; // Sync directly to DUT after pause
        for (i = 0; i < 12; i = i + 1) begin
            exp_w = (exp_c == 8'h00);
            exp_c = exp_c - 8'd1;
            @(posedge clk);
            check_expect(exp_c, exp_w, "count_down");
        end

        // 5. Mid-run synchronous reset check
        @(negedge clk);
        rst_n = 0;
        @(posedge clk);
        check_expect(8'h00, 1'b0, "mid_reset");

        if (errors == 0)
            $display("PASS: All counter_8bit checks passed.");
        else
            $display("FAIL: %0d errors detected.", errors);

        $finish;
    end
endmodule