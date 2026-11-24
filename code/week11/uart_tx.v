// uart_tx.v — minimal 8N1 UART transmitter (115200 baud @ 100 MHz by default)
`timescale 1ns/1ps

module uart_tx #(
    parameter integer CLK_HZ = 100_000_000,
    parameter integer BAUD   = 115_200
)(
    input  wire       clk,
    input  wire       rst,
    input  wire       send,       // 1-cycle pulse to send `data` (ignored while busy)
    input  wire [7:0] data,
    output reg        tx,
    output reg        busy
);
    localparam integer DIV = CLK_HZ / BAUD;
    reg [8:0]  shreg;             // {stop bit, data[7:0]} shifted out LSB first
    reg [3:0]  bits;              // bits left after the current one
    reg [31:0] cnt;

    always @(posedge clk) begin
        if (rst) begin
            tx <= 1'b1; busy <= 1'b0; bits <= 0; cnt <= 0; shreg <= 9'h1FF;
        end else if (!busy) begin
            tx <= 1'b1;
            if (send) begin
                tx <= 1'b0;                      // start bit
                shreg <= {1'b1, data};
                bits <= 9; cnt <= 0; busy <= 1'b1;
            end
        end else if (cnt == DIV - 1) begin
            cnt <= 0;
            if (bits == 0) busy <= 1'b0;         // stop bit finished
            else begin
                tx <= shreg[0]; shreg <= {1'b1, shreg[8:1]}; bits <= bits - 1;
            end
        end else
            cnt <= cnt + 1;
    end
endmodule
