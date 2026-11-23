// puf_core.v — N_RO ring oscillators, one counter each.
// Challenge k races RO[2k] vs RO[2k+1]  (non-overlapping pairs -> independent bits)
//   response = 1 if RO[2k] counted more edges than RO[2k+1]
//
// Sequence per challenge (all in the system clock domain):
//   CLEAR  : clear the two counters (ROs are off)
//   RUN    : enable just the selected pair for WINDOW sys-clk cycles
//   SETTLE : disable ROs, wait a few cycles so the counts are frozen/stable
//   DONE   : compare counts, raise done for 1 cycle
`timescale 1ns/1ps

module puf_core #(
    parameter integer N_RO   = 32,
    parameter integer CW     = 24,       // counter width
    parameter integer WINDOW = 10000     // sys-clk cycles to let the ROs run (100 us @ 100 MHz)
)(
    input  wire                      clk,
    input  wire                      rst,
    input  wire                      start,
    input  wire [$clog2(N_RO/2)-1:0] challenge,   // pair index 0 .. N_RO/2-1
    output reg                       busy,
    output reg                       done,
    output reg                       response,
    output reg  [CW-1:0]             count_a,     // exposed for debugging / logging
    output reg  [CW-1:0]             count_b
);
    localparam integer NP = N_RO / 2;

    // ---------------- RO array + counters ----------------
    reg  [NP-1:0]   pair_en;               // one enable per pair
    reg             clr;
    // CLOCK_BUFFER_TYPE NONE: stop Vivado putting 32 RO "clocks" on global buffers (there aren't enough)
    (* CLOCK_BUFFER_TYPE = "NONE" *) wire [N_RO-1:0] ro_out;
    wire [CW-1:0]   cnt [0:N_RO-1];

    genvar i;
    generate
        for (i = 0; i < N_RO; i = i + 1) begin : g_ro
            (* DONT_TOUCH = "TRUE" *) ro #(.IDX(i)) u_ro (.en(pair_en[i/2]), .out(ro_out[i]));
            ro_counter #(.W(CW)) u_cnt (.ro_clk(ro_out[i]), .clr(clr), .count(cnt[i]));
        end
    endgenerate

    // ---------------- control FSM ----------------
    localparam [2:0] S_IDLE = 3'd0, S_CLEAR = 3'd1, S_RUN = 3'd2, S_SETTLE = 3'd3, S_DONE = 3'd4;
    reg [2:0]  state;
    reg [31:0] timer;
    reg [$clog2(NP)-1:0] ch;

    always @(posedge clk) begin
        if (rst) begin
            state <= S_IDLE; pair_en <= 0; clr <= 1'b1;
            busy <= 1'b0; done <= 1'b0; response <= 1'b0;
            count_a <= 0; count_b <= 0; timer <= 0; ch <= 0;
        end else begin
            done <= 1'b0;
            case (state)
                S_IDLE: begin
                    clr <= 1'b0;
                    if (start) begin
                        ch <= challenge; busy <= 1'b1;
                        clr <= 1'b1; timer <= 0; state <= S_CLEAR;
                    end
                end
                S_CLEAR: begin                       // hold clear a few cycles
                    timer <= timer + 1;
                    if (timer == 3) begin
                        clr <= 1'b0; timer <= 0;
                        pair_en[ch] <= 1'b1; state <= S_RUN;
                    end
                end
                S_RUN: begin
                    timer <= timer + 1;
                    if (timer == WINDOW - 1) begin
                        pair_en <= 0; timer <= 0; state <= S_SETTLE;
                    end
                end
                S_SETTLE: begin                      // let RO stop + counts go stable
                    timer <= timer + 1;
                    if (timer == 15) begin
                        count_a  <= cnt[2*ch];
                        count_b  <= cnt[2*ch+1];
                        response <= (cnt[2*ch] > cnt[2*ch+1]);
                        state    <= S_DONE;
                    end
                end
                S_DONE: begin
                    done <= 1'b1; busy <= 1'b0; state <= S_IDLE;
                end
                default: state <= S_IDLE;
            endcase
        end
    end
endmodule
