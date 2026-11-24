// top_basys3.v — press center button -> run all challenges -> show 16-bit response on LEDs
//                 and send it over USB-UART as 4 hex chars + CRLF (e.g. "e3e7\r\n").
// Board assumed: Digilent Basys 3. Change pins in constraints/puf.xdc for another board.
`timescale 1ns/1ps

module top_basys3 (
    input  wire        clk,        // 100 MHz
    input  wire        btnC,       // run PUF
    input  wire        btnU,       // reset
    output wire [15:0] led,
    output wire        RsTx        // UART to PC
);
    localparam integer N_RO = 32;

    // ---- reset + button sync / edge detect ----
    reg [3:0] por = 4'hF;          // power-on reset
    always @(posedge clk) por <= {por[2:0], 1'b0};
    wire rst = por[3] | btnU;

    reg [2:0] b;
    always @(posedge clk) b <= {b[1:0], btnC};
    wire btn_rise = b[1] & ~b[2];

    // ---- PUF ----
    wire              puf_done;
    wire [N_RO/2-1:0] resp;
    reg               puf_start;

    puf_sweep #(.N_RO(N_RO), .WINDOW(10000)) u_puf (
        .clk(clk), .rst(rst), .start(puf_start), .done(puf_done), .response(resp)
    );
    assign led = resp;

    // ---- UART: send response as ASCII hex ----
    function [7:0] hex(input [3:0] n);
        hex = (n < 10) ? (8'h30 + n) : (8'h61 + n - 10);   // '0'..'9', 'a'..'f'
    endfunction

    reg        send;
    reg  [7:0] ch;
    wire       tx_busy;
    uart_tx u_tx (.clk(clk), .rst(rst), .send(send), .data(ch), .tx(RsTx), .busy(tx_busy));

    // ---- control: IDLE -> RUN PUF -> SEND 6 chars -> IDLE ----
    localparam S_IDLE = 2'd0, S_PUF = 2'd1, S_SEND = 2'd2, S_GAP = 2'd3;
    reg [1:0] state;
    reg [2:0] idx;

    always @(posedge clk) begin
        send <= 1'b0; puf_start <= 1'b0;
        if (rst) begin
            state <= S_IDLE; idx <= 0;
        end else case (state)
            S_IDLE: if (btn_rise) begin puf_start <= 1'b1; state <= S_PUF; end
            S_PUF:  if (puf_done) begin idx <= 0; state <= S_SEND; end
            S_SEND: if (!tx_busy) begin
                case (idx)
                    3'd0: ch <= hex(resp[15:12]);
                    3'd1: ch <= hex(resp[11:8]);
                    3'd2: ch <= hex(resp[7:4]);
                    3'd3: ch <= hex(resp[3:0]);
                    3'd4: ch <= 8'h0D;               // \r
                    default: ch <= 8'h0A;            // \n
                endcase
                send <= 1'b1; state <= S_GAP;
            end
            S_GAP:  begin                            // 1 cycle for uart_tx to go busy
                if (idx == 5) state <= S_IDLE;
                else begin idx <= idx + 1; state <= S_SEND; end
            end
        endcase
    end
endmodule
