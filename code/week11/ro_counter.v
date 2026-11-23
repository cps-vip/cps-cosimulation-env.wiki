// ro_counter.v — counts rising edges of one RO.
// Clocked BY the RO itself. The RO is only enabled during the measurement window,
// so when the window ends the RO stops and this count stops changing — that makes it
// safe for the system-clock side to read it a few cycles later (simple, avoids CDC headaches).
`timescale 1ns/1ps

module ro_counter #(
    parameter integer W = 24
)(
    input  wire         ro_clk,
    input  wire         clr,      // async clear (from system clock domain, asserted while RO is stopped)
    output reg  [W-1:0] count
);
    always @(posedge ro_clk or posedge clr)
        if (clr) count <= {W{1'b0}};
        else     count <= count + 1'b1;
endmodule
