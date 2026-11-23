// ro.v — one ring oscillator: 1 AND (enable) + 3 inverters
//   3 inversions in the loop (odd) -> it oscillates.
//   4 LUTs total = exactly the 4 LUTs in ONE slice (one logic "site") on 7-series/Zynq.
//   Keeping the whole RO inside one slice makes every RO's routing identical (crucial for a PUF)
//   and is much more space-efficient. Placement is locked in constraints/ro_placement.tcl.
//
// Two versions:
//   SIM defined   -> behavioral model with per-instance random delay (fake "manufacturing variation")
//   SIM undefined -> real hardware version built from Xilinx LUT primitives (for Vivado)
`timescale 1ns/1ps

module ro #(
    parameter integer IDX = 0           // which RO this is (used only in sim for its random delay)
)(
    input  wire en,                     // 1 = oscillate, 0 = stop
    output wire out
);

`ifdef SIM
    // ---------------- SIMULATION MODEL ----------------
    // Each RO gets a slightly different half-period (~1.25 ns +/- ~3%) based on a "board" seed,
    // plus a tiny random jitter every toggle. This mimics real silicon so the logic can be tested.
    reg   r = 1'b0;
    real  half_ns;
    integer seed;
    integer board;
    assign out = r;

    initial begin
        if (!$value$plusargs("board=%d", board)) board = 1;
        seed    = board * 1000 + IDX;
        half_ns = 1.25 * (1.0 + ($random(seed) % 300) / 10000.0);   // +/- 3%
    end

    always begin
        if (en) begin
            #(half_ns + ($random(seed) % 10) / 10000.0);              // ~ +/- 1 ps jitter
            r = ~r;
        end else begin
            r = 1'b0;
            @(posedge en);
        end
    end

`else
    // ---------------- HARDWARE VERSION ----------------
    // LUT primitives + DONT_TOUCH stop Vivado from merging/deleting the loop.
    // Cell names (u_and, u_inv1..3) are referenced by ro_placement.tcl — don't rename them.
    (* DONT_TOUCH = "TRUE" *) wire [3:0] w;

    (* DONT_TOUCH = "TRUE" *) LUT2 #(.INIT(4'b1000)) u_and  (.O(w[0]), .I0(en),   .I1(w[3]));  // AND (enable)
    (* DONT_TOUCH = "TRUE" *) LUT1 #(.INIT(2'b01))   u_inv1 (.O(w[1]), .I0(w[0]));             // NOT
    (* DONT_TOUCH = "TRUE" *) LUT1 #(.INIT(2'b01))   u_inv2 (.O(w[2]), .I0(w[1]));             // NOT
    (* DONT_TOUCH = "TRUE" *) LUT1 #(.INIT(2'b01))   u_inv3 (.O(w[3]), .I0(w[2]));             // NOT

    assign out = w[3];
`endif

endmodule
