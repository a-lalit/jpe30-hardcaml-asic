open Hardcaml
open Signal

module Fifo8x16 = Jpe_fifo.Make (struct
    let width = 8
    let depth = 16
  end)

module I = struct
  type 'a t =
    { ui_in : 'a [@bits 8]
    ; uio_in : 'a [@bits 8]
    ; ena : 'a
    ; clk : 'a
    ; rst_n : 'a
    }
  [@@deriving sexp_of, hardcaml]
end

module O = struct
  type 'a t =
    { uo_out : 'a [@bits 8]
    ; uio_out : 'a [@bits 8]
    ; uio_oe : 'a [@bits 8]
    }
  [@@deriving sexp_of, hardcaml]
end

module Make (Sram : Jpe_sram.S) = struct
  let create scope (i : _ I.t) =
    (* JPE-3.1 (RT-13): qualify host CS_N and engine run_en with Tiny Tapeout ena *)
    let ena_n = ~:(i.ena) in

    (* 2-FF Async-Assert, Sync-Deassert Reset Synchronizer *)
    let rst_spec = Jpe_crc.reg_spec_active_low ~clock:i.clk ~rst_n:i.rst_n () in
    let rst_sync_ff =
      reg_fb rst_spec ~width:2 ~f:(fun d -> bit d 0 @: vdd)
    in
    let rst_sync_n = bit rst_sync_ff 1 in
    let sync_spec = Jpe_crc.reg_spec_active_low ~clock:i.clk ~rst_n:rst_sync_n () in

    (* 2-FF synchronized per-engine protocol inputs & oversampled edge-history pairs *)
    let proto_in_s1 = reg sync_spec (select i.ui_in 7 2) in
    let proto_in_s2 = reg sync_spec proto_in_s1 in
    let bidir_in_s1 = reg sync_spec (select i.uio_in 7 4) in
    let bidir_in_s2 = reg sync_spec bidir_in_s1 in
    let rx0_prev = reg sync_spec (bit proto_in_s2 0) in
    let rx1_prev = reg sync_spec (bit proto_in_s2 3) in

    let pee0_rx_hist = bit proto_in_s2 0 @: rx0_prev in
    let pee1_rx_hist = bit proto_in_s2 3 @: rx1_prev in
    let pee0_se0 = select bidir_in_s2 1 0 ==:. 0 in
    let pee1_se0 = select bidir_in_s2 3 2 ==:. 0 in

    (* Feedback wires to break mutual dependencies between host, FIFOs, SRAMs, and PEEs *)
    let pee0_mbox_w = wire 8 in
    let pee1_mbox_w = wire 8 in
    let pee0_irq_w = wire 1 in
    let pee1_irq_w = wire 1 in
    let pee0_stack_ovf_w = wire 1 in
    let pee1_stack_ovf_w = wire 1 in
    let pee0_pc_w = wire 9 in
    let pee1_pc_w = wire 9 in
    let pee0_status_w = wire 8 in
    let pee1_status_w = wire 8 in
    let pee0_tx_pop_w = wire 1 in
    let pee0_rx_din_w = wire 8 in
    let pee0_rx_push_w = wire 1 in
    let pee1_tx_pop_w = wire 1 in
    let pee1_rx_din_w = wire 8 in
    let pee1_rx_push_w = wire 1 in
    let pee0_sram_ren_w = wire 1 in
    let pee0_sram_addr_w = wire 9 in
    let pee1_sram_ren_w = wire 1 in
    let pee1_sram_addr_w = wire 9 in
    let pee0_sram_data_req_w = wire 1 in
    let pee0_sram_data_we_w = wire 1 in
    let pee0_sram_data_addr_w = wire 9 in
    let pee0_sram_data_wdata_w = wire 16 in
    let pee1_sram_data_req_w = wire 1 in
    let pee1_sram_data_we_w = wire 1 in
    let pee1_sram_data_addr_w = wire 9 in
    let pee1_sram_data_wdata_w = wire 16 in
    let sram0_dout_w = wire 16 in
    let sram1_dout_w = wire 16 in
    let pee0_tx_full_w = wire 1 in
    let pee0_rx_empty_w = wire 1 in
    let pee1_tx_full_w = wire 1 in
    let pee1_rx_empty_w = wire 1 in
    let pee0_rx_dout_w = wire 8 in
    let pee1_rx_dout_w = wire 8 in

    let sys_status =
      concat_msb
        [ pee1_irq_w
        ; pee0_irq_w
        ; pee0_stack_ovf_w |: pee1_stack_ovf_w
        ; pee0_se0 |: pee1_se0
        ; ~:pee1_rx_empty_w
        ; ~:pee0_rx_empty_w
        ; pee1_tx_full_w
        ; pee0_tx_full_w
        ]
    in

    (* Host SPI / QSPI controller *)
    let host =
      Jpe_host.hierarchical
        scope
        { Jpe_host.I.clk = i.clk
        ; rst_n = rst_sync_n
        ; host_cs_n = bit i.ui_in 0 |: ena_n
        ; host_sclk = bit i.ui_in 1
        ; host_io_in = select i.uio_in 3 0
        ; sys_status
        ; pee0_pc = pee0_pc_w
        ; pee1_pc = pee1_pc_w
        ; pee0_status = pee0_status_w
        ; pee1_status = pee1_status_w
        ; sram0_rdata = sram0_dout_w
        ; sram1_rdata = sram1_dout_w
        ; pee0_rx_dout = pee0_rx_dout_w
        ; pee1_rx_dout = pee1_rx_dout_w
        }
    in

    let sys_ctrl = host.sys_ctrl in
    let xbar_rst_free = ~:(bit sys_ctrl 2) &: ~:(bit sys_ctrl 3) in
    let xbar_0to1_xfer =
      bit sys_ctrl 6 &: ~:pee0_rx_empty_w &: ~:pee1_tx_full_w
      &: ~:(host.pee1_tx_push) &: ~:(host.pee0_rx_pop) &: xbar_rst_free
    in
    let xbar_1to0_xfer =
      bit sys_ctrl 7 &: ~:pee1_rx_empty_w &: ~:pee0_tx_full_w
      &: ~:(host.pee0_tx_push) &: ~:(host.pee1_rx_pop) &: xbar_rst_free
    in
    let sram_load_mode = bit sys_ctrl 4 in

    (* 4x 16-Byte atomic FIFOs *)
    let pee0_tx_fifo =
      Fifo8x16.hierarchical
        ~instance:"u_pee0_tx_fifo"
        scope
        { Fifo8x16.I.clk = i.clk
        ; rst_n = rst_sync_n
        ; clear = bit sys_ctrl 2
        ; push = host.pee0_tx_push |: xbar_1to0_xfer
        ; din = mux2 xbar_1to0_xfer pee1_rx_dout_w host.pee0_tx_din
        ; pop = pee0_tx_pop_w
        }
    in
    let pee0_rx_fifo =
      Fifo8x16.hierarchical
        ~instance:"u_pee0_rx_fifo"
        scope
        { Fifo8x16.I.clk = i.clk
        ; rst_n = rst_sync_n
        ; clear = bit sys_ctrl 2
        ; push = pee0_rx_push_w
        ; din = pee0_rx_din_w
        ; pop = host.pee0_rx_pop |: xbar_0to1_xfer
        }
    in
    let pee1_tx_fifo =
      Fifo8x16.hierarchical
        ~instance:"u_pee1_tx_fifo"
        scope
        { Fifo8x16.I.clk = i.clk
        ; rst_n = rst_sync_n
        ; clear = bit sys_ctrl 3
        ; push = host.pee1_tx_push |: xbar_0to1_xfer
        ; din = mux2 xbar_0to1_xfer pee0_rx_dout_w host.pee1_tx_din
        ; pop = pee1_tx_pop_w
        }
    in
    let pee1_rx_fifo =
      Fifo8x16.hierarchical
        ~instance:"u_pee1_rx_fifo"
        scope
        { Fifo8x16.I.clk = i.clk
        ; rst_n = rst_sync_n
        ; clear = bit sys_ctrl 3
        ; push = pee1_rx_push_w
        ; din = pee1_rx_din_w
        ; pop = host.pee1_rx_pop |: xbar_1to0_xfer
        }
    in

    pee0_tx_full_w <== pee0_tx_fifo.full;
    pee0_rx_empty_w <== pee0_rx_fifo.empty;
    pee1_tx_full_w <== pee1_tx_fifo.full;
    pee1_rx_empty_w <== pee1_rx_fifo.empty;
    pee0_rx_dout_w <== pee0_rx_fifo.dout;
    pee1_rx_dout_w <== pee1_rx_fifo.dout;

    (* Dual 512x16 SRAM Macros (Functor-parameterized: IHP hard macro vs Cyclesim RAM) *)
    let s0_wen = mux2 sram_load_mode host.sram0_we (pee0_sram_data_req_w &: pee0_sram_data_we_w) in
    let s0_ren =
      mux2
        sram_load_mode
        host.sram0_re
        (mux2 pee0_sram_data_req_w (~:pee0_sram_data_we_w) pee0_sram_ren_w)
    in
    let s0_addr =
      mux2
        sram_load_mode
        host.sram_addr
        (mux2 pee0_sram_data_req_w pee0_sram_data_addr_w pee0_sram_addr_w)
    in
    let s0_din = mux2 sram_load_mode host.sram_wdata pee0_sram_data_wdata_w in

    let s1_wen = mux2 sram_load_mode host.sram1_we (pee1_sram_data_req_w &: pee1_sram_data_we_w) in
    let s1_ren =
      mux2
        sram_load_mode
        host.sram1_re
        (mux2 pee1_sram_data_req_w (~:pee1_sram_data_we_w) pee1_sram_ren_w)
    in
    let s1_addr =
      mux2
        sram_load_mode
        host.sram_addr
        (mux2 pee1_sram_data_req_w pee1_sram_data_addr_w pee1_sram_addr_w)
    in
    let s1_din = mux2 sram_load_mode host.sram_wdata pee1_sram_data_wdata_w in

    let sram0_dout =
      Sram.create
        ~instance:"u_sram0"
        ~clk:i.clk
        ~wen:s0_wen
        ~ren:s0_ren
        ~addr:s0_addr
        ~din:s0_din
    in
    let sram1_dout =
      Sram.create
        ~instance:"u_sram1"
        ~clk:i.clk
        ~wen:s1_wen
        ~ren:s1_ren
        ~addr:s1_addr
        ~din:s1_din
    in
    sram0_dout_w <== sram0_dout;
    sram1_dout_w <== sram1_dout;

    (* Independent per-engine bus collision wires *)
    let pee0_pins_oe_w = wire 2 in
    let pee1_pins_oe_w = wire 2 in
    let pee0_coll = ~:(bit pee0_pins_oe_w 0) &: ~:(bit bidir_in_s2 0) in
    let pee1_coll = ~:(bit pee1_pins_oe_w 0) &: ~:(bit bidir_in_s2 2) in

    (* 10-pin selectable RX input mux per engine (allows decoded IN from ui[2:7] or uio[4:7], e.g. USB D+ on uio[4]) *)
    let pee0_rx_pins =
      [ bit proto_in_s2 0; bit proto_in_s2 1; bit proto_in_s2 2
      ; bit proto_in_s2 3; bit proto_in_s2 4; bit proto_in_s2 5
      ; bit bidir_in_s2 0; bit bidir_in_s2 1; bit bidir_in_s2 2; bit bidir_in_s2 3
      ; gnd; gnd; gnd; gnd; gnd; gnd
      ]
    in
    let pee1_rx_pins =
      [ bit proto_in_s2 3; bit proto_in_s2 4; bit proto_in_s2 5
      ; bit proto_in_s2 0; bit proto_in_s2 1; bit proto_in_s2 2
      ; bit bidir_in_s2 2; bit bidir_in_s2 3; bit bidir_in_s2 0; bit bidir_in_s2 1
      ; gnd; gnd; gnd; gnd; gnd; gnd
      ]
    in
    let pee0_rx_pin_in = mux (select host.pee0_io_ext 3 0) pee0_rx_pins in
    let pee1_rx_pin_in = mux (select host.pee1_io_ext 3 0) pee1_rx_pins in

    (* Protocol Execution Engines 0 and 1 *)
    let pee0 =
      Jpe_pee.hierarchical
        ~instance:"u_pee0"
        scope
        { Jpe_pee.I.clk = i.clk
        ; rst_n = rst_sync_n
        ; run_en = i.ena &: bit sys_ctrl 0 &: ~:sram_load_mode
        ; soft_rst = bit sys_ctrl 2
        ; cfg_reg = host.pee0_cfg
        ; clkdiv_inc = host.pee0_clkdiv
        ; lut_cfg = host.pee0_lut_cfg
        ; codec_ext = host.pee0_codec_ext
        ; crc_width_ext = host.pee0_crc_width_ext
        ; crc_poly = host.pee0_crc_poly
        ; crc_seed = host.pee0_crc_seed
        ; sram_dout = sram0_dout
        ; pins_in = select bidir_in_s2 1 0 @: proto_in_s2
        ; rx_pin_in = pee0_rx_pin_in
        ; rx_hist_pair = pee0_rx_hist
        ; se0_detect = pee0_se0
        ; bus_collision = pee0_coll
        ; tx_fifo_dout = pee0_tx_fifo.dout
        ; tx_fifo_empty = pee0_tx_fifo.empty
        ; rx_fifo_full = pee0_rx_fifo.full
        ; mbox_in = pee1_mbox_w
        }
    in
    let pee1 =
      Jpe_pee.hierarchical
        ~instance:"u_pee1"
        scope
        { Jpe_pee.I.clk = i.clk
        ; rst_n = rst_sync_n
        ; run_en = i.ena &: bit sys_ctrl 1 &: ~:sram_load_mode
        ; soft_rst = bit sys_ctrl 3
        ; cfg_reg = host.pee1_cfg
        ; clkdiv_inc = host.pee1_clkdiv
        ; lut_cfg = host.pee1_lut_cfg
        ; codec_ext = host.pee1_codec_ext
        ; crc_width_ext = host.pee1_crc_width_ext
        ; crc_poly = host.pee1_crc_poly
        ; crc_seed = host.pee1_crc_seed
        ; sram_dout = sram1_dout
        ; pins_in = concat_msb [ select bidir_in_s2 3 2; select proto_in_s2 2 0; select proto_in_s2 5 3 ]
        ; rx_pin_in = pee1_rx_pin_in
        ; rx_hist_pair = pee1_rx_hist
        ; se0_detect = pee1_se0
        ; bus_collision = pee1_coll
        ; tx_fifo_dout = pee1_tx_fifo.dout
        ; tx_fifo_empty = pee1_tx_fifo.empty
        ; rx_fifo_full = pee1_rx_fifo.full
        ; mbox_in = pee0_mbox_w
        }
    in

    pee0_mbox_w <== pee0.mbox_out;
    pee1_mbox_w <== pee1.mbox_out;
    pee0_irq_w <== pee0.irq_out;
    pee1_irq_w <== pee1.irq_out;
    pee0_stack_ovf_w <== pee0.stack_ovf;
    pee1_stack_ovf_w <== pee1.stack_ovf;
    pee0_pc_w <== pee0.pc_dbg;
    pee0_status_w <== concat_msb [ zero 3; bit pee0.pc_dbg 8; pee0.stack_ovf; pee0.bad_exec_sticky; pee0.rx_overrun; pee0.tx_underrun ];
    pee1_status_w <== concat_msb [ zero 3; bit pee1.pc_dbg 8; pee1.stack_ovf; pee1.bad_exec_sticky; pee1.rx_overrun; pee1.tx_underrun ];
    pee1_pc_w <== pee1.pc_dbg;
    pee0_tx_pop_w <== pee0.tx_fifo_pop;
    pee0_rx_din_w <== pee0.rx_fifo_din;
    pee0_rx_push_w <== pee0.rx_fifo_push;
    pee1_tx_pop_w <== pee1.tx_fifo_pop;
    pee1_rx_din_w <== pee1.rx_fifo_din;
    pee1_rx_push_w <== pee1.rx_fifo_push;
    pee0_sram_ren_w <== pee0.sram_ren;
    pee0_sram_addr_w <== pee0.sram_addr;
    pee1_sram_ren_w <== pee1.sram_ren;
    pee1_sram_addr_w <== pee1.sram_addr;
    pee0_sram_data_req_w <== pee0.sram_data_req;
    pee0_sram_data_we_w <== pee0.sram_data_we;
    pee0_sram_data_addr_w <== pee0.sram_data_addr;
    pee0_sram_data_wdata_w <== pee0.sram_data_wdata;
    pee1_sram_data_req_w <== pee1.sram_data_req;
    pee1_sram_data_we_w <== pee1.sram_data_we;
    pee1_sram_data_addr_w <== pee1.sram_data_addr;
    pee1_sram_data_wdata_w <== pee1.sram_data_wdata;
    pee0_pins_oe_w <== pee0.pins_oe;
    pee1_pins_oe_w <== pee1.pins_oe;

    let uo_out =
      concat_msb
        [ bit pee0.pins_out 3
        ; select pee1.pins_out 2 0
        ; select pee0.pins_out 2 0
        ; pee0.irq_out |: pee1.irq_out
        ]
    in
    let uio_out =
      concat_msb
        [ select pee1.pins_out 5 4
        ; select pee0.pins_out 5 4
        ; host.host_io_out
        ]
    in
    let uio_oe =
      concat_msb
        [ pee1.pins_oe
        ; pee0.pins_oe
        ; host.host_io_oe
        ]
    in
    { O.uo_out; uio_out; uio_oe }
  ;;
end
