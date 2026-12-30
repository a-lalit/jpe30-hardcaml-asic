`default_nettype none

// Formal verification harness for the generated JPE-3.2 Hardcaml RTL
// (src/tt_um_jpe30_hardcaml.v: jpe_pee and jpe_fifo).
// Proves directly on the synthesized Verilog netlist:
//   1. bad_exec_sticky == 0                   (SRAM data bytes are never executed as code)
//   2. pc_dbg < 9'd384                        (instruction PC stays strictly in code space)
//   3. (!run_en || soft_rst) -> pins_oe == 0  (safe Hi-Z when halted/reset)
//   4. sram_data_req -> sram_data_addr >= 384 (packet buffer never writes code space)
//   5. jpe_fifo count stays in [0, 16] with exact empty/full flags (including atomic full push+pop)
module jpe32_formal (
    input  wire        clk,
    input  wire        rst_n,
    // Symbolic PEE inputs
    input  wire        run_en,
    input  wire        soft_rst,
    input  wire [15:0] cfg_reg,
    input  wire [15:0] clkdiv_inc,
    input  wire [7:0]  codec_ext,
    input  wire [7:0]  lut_cfg,
    input  wire [7:0]  crc_width_ext,
    input  wire [31:0] crc_poly,
    input  wire [31:0] crc_seed,
    input  wire [15:0] sram_dout,
    input  wire [7:0]  tx_fifo_dout,
    input  wire        tx_fifo_empty,
    input  wire        rx_fifo_full,
    input  wire [7:0]  pins_in,
    input  wire        rx_pin_in,
    input  wire [1:0]  rx_hist_pair,
    input  wire        se0_detect,
    input  wire        bus_collision,
    input  wire [7:0]  mbox_in,
    // Symbolic FIFO inputs
    input  wire [7:0]  fifo_din,
    input  wire        fifo_push,
    input  wire        fifo_pop,
    input  wire        fifo_clear
);
    // PEE outputs
    wire        sram_ren;
    wire [8:0]  sram_addr;
    wire        sram_data_req;
    wire        sram_data_we;
    wire [8:0]  sram_data_addr;
    wire [15:0] sram_data_wdata;
    wire [5:0]  pins_out;
    wire [1:0]  pins_oe;
    wire        tx_fifo_pop;
    wire [7:0]  rx_fifo_din;
    wire        rx_fifo_push;
    wire [7:0]  mbox_out;
    wire        irq_out;
    wire        stack_ovf;
    wire        tx_underrun;
    wire        rx_overrun;
    wire        bad_exec_sticky;
    wire [8:0]  pc_dbg;

    jpe_pee u_dut_pee (
        .clk             (clk),
        .rst_n           (rst_n),
        .run_en          (run_en),
        .soft_rst        (soft_rst),
        .cfg_reg         (cfg_reg),
        .clkdiv_inc      (clkdiv_inc),
        .codec_ext       (codec_ext),
        .lut_cfg         (lut_cfg),
        .crc_width_ext   (crc_width_ext),
        .crc_poly        (crc_poly),
        .crc_seed        (crc_seed),
        .sram_dout       (sram_dout),
        .tx_fifo_dout    (tx_fifo_dout),
        .tx_fifo_empty   (tx_fifo_empty),
        .rx_fifo_full    (rx_fifo_full),
        .pins_in         (pins_in),
        .rx_pin_in       (rx_pin_in),
        .rx_hist_pair    (rx_hist_pair),
        .se0_detect      (se0_detect),
        .bus_collision   (bus_collision),
        .mbox_in         (mbox_in),
        .sram_ren        (sram_ren),
        .sram_addr       (sram_addr),
        .sram_data_req   (sram_data_req),
        .sram_data_we    (sram_data_we),
        .sram_data_addr  (sram_data_addr),
        .sram_data_wdata (sram_data_wdata),
        .pins_out        (pins_out),
        .pins_oe         (pins_oe),
        .tx_fifo_pop     (tx_fifo_pop),
        .rx_fifo_din     (rx_fifo_din),
        .rx_fifo_push    (rx_fifo_push),
        .mbox_out        (mbox_out),
        .irq_out         (irq_out),
        .stack_ovf       (stack_ovf),
        .tx_underrun     (tx_underrun),
        .rx_overrun      (rx_overrun),
        .bad_exec_sticky (bad_exec_sticky),
        .pc_dbg          (pc_dbg)
    );

    // FIFO outputs
    wire [7:0] fifo_dout;
    wire       fifo_empty;
    wire       fifo_full;

    jpe_fifo u_dut_fifo (
        .clk   (clk),
        .rst_n (rst_n),
        .din   (fifo_din),
        .push  (fifo_push),
        .pop   (fifo_pop),
        .clear (fifo_clear),
        .dout  (fifo_dout),
        .empty (fifo_empty),
        .full  (fifo_full)
    );

    // Formal initial reset assumption & shadow FIFO occupancy tracker
    reg f_past_valid = 1'b0;
    reg [5:0] f_fifo_cnt = 6'd0;
    wire f_do_pop  = fifo_pop && !fifo_empty;
    wire f_do_push = fifo_push && (!fifo_full || f_do_pop);

    always @(posedge clk) begin
        f_past_valid <= 1'b1;
        if (!rst_n || fifo_clear) begin
            f_fifo_cnt <= 6'd0;
        end else begin
            case ({f_do_push, f_do_pop})
                2'b10:   f_fifo_cnt <= f_fifo_cnt + 6'd1;
                2'b01:   f_fifo_cnt <= f_fifo_cnt - 6'd1;
                default: f_fifo_cnt <= f_fifo_cnt;
            endcase
        end
    end

    always @(*) begin
        if (!f_past_valid) begin
            assume (!rst_n);
        end
    end

    always @(posedge clk) begin
        if (f_past_valid && rst_n) begin
            // 1. SRAM data bytes are NEVER executed as instructions
            p_never_exec_sram_data: assert (bad_exec_sticky == 1'b0);

            // 2. Instruction PC is strictly confined to code partition [0, 383]
            p_pc_in_code_space:     assert (pc_dbg < 9'd384);

            // 3. Halted or soft-reset engine ALWAYS releases all output enables
            if (!run_en || soft_rst) begin
                p_halted_oe_zero:   assert (pins_oe == 2'b00);
            end

            // 4. Packet buffer data accesses ALWAYS stay in [384, 511]
            if (sram_data_req) begin
                p_data_in_pkt_buf:  assert (sram_data_addr >= 9'd384);
            end

            // 5. FIFO count never exceeds 16 and matches empty/full exactly
            p_fifo_bound:           assert (f_fifo_cnt <= 6'd16);
            p_fifo_empty_exact:     assert (fifo_empty == (f_fifo_cnt == 6'd0));
            p_fifo_full_exact:      assert (fifo_full  == (f_fifo_cnt == 6'd16));
        end
    end
endmodule
