// tb_top.v — full-system sim: press button, decode what the board would print over UART.
`timescale 1ns/1ps

module tb_top;
    reg clk = 0, btnC = 0, btnU = 0;
    always #5 clk = ~clk;
    wire [15:0] led;
    wire        tx;

    top_basys3 dut (.clk(clk), .btnC(btnC), .btnU(btnU), .led(led), .RsTx(tx));

    // ---- simple UART receiver (115200 baud) ----
    localparam real BIT_NS = 1.0e9 / 115200;
    reg [7:0] rx; integer k;
    initial forever begin
        @(negedge tx);
        #(BIT_NS * 1.5);
        for (k = 0; k < 8; k = k + 1) begin rx[k] = tx; #(BIT_NS); end
        if (rx == 8'h0A) $display("  [uart] <LF>   (leds=%h)", led);
        else if (rx == 8'h0D) $display("  [uart] <CR>");
        else $display("  [uart] '%c'", rx);
    end

    initial begin
        #200;
        btnC = 1; #1000; btnC = 0;       // press button
        #3_000_000;                      // 1.6 ms PUF + ~0.5 ms UART
        $finish;
    end
endmodule
