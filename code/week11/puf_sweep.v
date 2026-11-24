// puf_sweep.v — runs every challenge (pair 0..N_RO/2-1) and collects a full N_RO/2-bit response.
`timescale 1ns/1ps

module puf_sweep #(
    parameter integer N_RO   = 32,
    parameter integer CW     = 24,
    parameter integer WINDOW = 10000
)(
    input  wire                  clk,
    input  wire                  rst,
    input  wire                  start,
    output reg                   done,
    output reg  [N_RO/2-1:0]     response      // bit k = result of challenge k
);
    localparam integer NP = N_RO / 2;

    reg                   core_start;
    reg  [$clog2(NP)-1:0] ch;
    wire                  core_done, core_resp, core_busy;
    wire [CW-1:0]         ca, cb;

    puf_core #(.N_RO(N_RO), .CW(CW), .WINDOW(WINDOW)) u_core (
        .clk(clk), .rst(rst), .start(core_start), .challenge(ch),
        .busy(core_busy), .done(core_done), .response(core_resp),
        .count_a(ca), .count_b(cb)
    );

    localparam S_IDLE = 2'd0, S_KICK = 2'd1, S_WAIT = 2'd2;
    reg [1:0] state;

    always @(posedge clk) begin
        if (rst) begin
            state <= S_IDLE; core_start <= 1'b0; ch <= 0; done <= 1'b0; response <= 0;
        end else begin
            core_start <= 1'b0; done <= 1'b0;
            case (state)
                S_IDLE: if (start) begin ch <= 0; state <= S_KICK; end
                S_KICK: begin core_start <= 1'b1; state <= S_WAIT; end
                S_WAIT: if (core_done) begin
                    response[ch] <= core_resp;
                    if (ch == NP - 1) begin done <= 1'b1; state <= S_IDLE; end
                    else begin ch <= ch + 1; state <= S_KICK; end
                end
                default: state <= S_IDLE;
            endcase
        end
    end
endmodule
