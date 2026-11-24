// tb_puf.v — simulates one "board" and prints its PUF response several times.
// Run with different +board=N to pretend you have different chips.
`timescale 1ns/1ps

module tb_puf;
    localparam integer N_RO   = 32;
    localparam integer WINDOW = 200;      // short window so sim is fast (real HW: ~10000)
    localparam integer RUNS   = 10;

    reg clk = 0, rst = 1, start = 0;
    always #5 clk = ~clk;                 // 100 MHz

    wire              done;
    wire [N_RO/2-1:0] resp;

    puf_sweep #(.N_RO(N_RO), .WINDOW(WINDOW)) dut (
        .clk(clk), .rst(rst), .start(start), .done(done), .response(resp)
    );

    integer r, board;
    initial begin
        if (!$value$plusargs("board=%d", board)) board = 1;
        repeat (5) @(negedge clk); rst = 0;
        for (r = 0; r < RUNS; r = r + 1) begin
            @(negedge clk); start = 1; @(negedge clk); start = 0;   // change on negedge = no race
            @(posedge done); @(posedge clk);
            $display("board=%0d run=%0d response=%h", board, r, resp);
        end
        $finish;
    end
endmodule
