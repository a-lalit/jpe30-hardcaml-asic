open Hardcaml
open Signal

module I = struct
  type 'a t =
    { clk : 'a
    ; rst_n : 'a
    ; host_cs_n : 'a
    ; host_sclk : 'a
    ; host_io_in : 'a [@bits 4]
    ; sys_status : 'a [@bits 8]
    ; pee0_pc : 'a [@bits 9]
    ; pee1_pc : 'a [@bits 9]
    ; pee0_status : 'a [@bits 8]
    ; pee1_status : 'a [@bits 8]
    ; sram0_rdata : 'a [@bits 16]
    ; sram1_rdata : 'a [@bits 16]
    ; pee0_rx_dout : 'a [@bits 8]
    ; pee1_rx_dout : 'a [@bits 8]
    }
  [@@deriving sexp_of, hardcaml]
end

module O = struct
  type 'a t =
    { host_io_out : 'a [@bits 4]
    ; host_io_oe : 'a [@bits 4]
    ; sys_ctrl : 'a [@bits 8]
    ; sram_addr : 'a [@bits 9]
    ; sram_wdata : 'a [@bits 16]
    ; sram0_we : 'a
    ; sram1_we : 'a
    ; sram0_re : 'a
    ; sram1_re : 'a
    ; pee0_cfg : 'a [@bits 16]
    ; pee0_clkdiv : 'a [@bits 16]
    ; pee0_lut_cfg : 'a [@bits 8]
    ; pee0_codec_ext : 'a [@bits 8]
    ; pee0_crc_width_ext : 'a [@bits 8]
    ; pee0_io_ext : 'a [@bits 8]
    ; pee0_crc_poly : 'a [@bits 32]
    ; pee0_crc_seed : 'a [@bits 32]
    ; pee0_tx_din : 'a [@bits 8]
    ; pee0_tx_push : 'a
    ; pee0_rx_pop : 'a
    ; pee1_cfg : 'a [@bits 16]
    ; pee1_clkdiv : 'a [@bits 16]
    ; pee1_lut_cfg : 'a [@bits 8]
    ; pee1_codec_ext : 'a [@bits 8]
    ; pee1_crc_width_ext : 'a [@bits 8]
    ; pee1_io_ext : 'a [@bits 8]
    ; pee1_crc_poly : 'a [@bits 32]
    ; pee1_crc_seed : 'a [@bits 32]
    ; pee1_tx_din : 'a [@bits 8]
    ; pee1_tx_push : 'a
    ; pee1_rx_pop : 'a
    }
  [@@deriving sexp_of, hardcaml]
end

let create _scope (i : _ I.t) =
  let spec0 = Jpe_crc.reg_spec_active_low ~clock:i.clk ~rst_n:i.rst_n () in
  let spec_cs =
    Jpe_crc.reg_spec_active_low ~clock:i.clk ~rst_n:i.rst_n ~reset_to:(ones 3) ()
  in
  let spec_clkdiv =
    Jpe_crc.reg_spec_active_low
      ~clock:i.clk
      ~rst_n:i.rst_n
      ~reset_to:(Jpe_crc.hex_const ~width:16 "0100")
      ()
  in
  let spec_poly =
    Jpe_crc.reg_spec_active_low
      ~clock:i.clk
      ~rst_n:i.rst_n
      ~reset_to:(Jpe_crc.hex_const ~width:32 "EDB88320")
      ()
  in
  let spec_seed =
    Jpe_crc.reg_spec_active_low
      ~clock:i.clk
      ~rst_n:i.rst_n
      ~reset_to:(ones 32)
      ()
  in

  (* JPE-3.1 (RT-02): Uniform 3-FF CDC synchronizer alignment across CS_N, SCLK, and IO *)
  let cs_sync = Always.Variable.reg ~width:3 spec_cs in
  let sclk_sync = Always.Variable.reg ~width:3 spec0 in
  let io_s1 = Always.Variable.reg ~width:4 spec0 in
  let io_s2 = Always.Variable.reg ~width:4 spec0 in
  let io_s3 = Always.Variable.reg ~width:4 spec0 in
  (* JPE-3.1 (RT-01): QSPI turnaround dead-cycle guard before driving host_io_oe = 4'b1111 *)
  let qspi_rd_armed = Always.Variable.reg ~width:1 spec0 in

  let host_io_out = Always.Variable.reg ~width:4 spec0 in
  let host_io_oe = Always.Variable.reg ~width:4 spec0 in
  let sys_ctrl = Always.Variable.reg ~width:8 spec0 in

  let sram_addr = Always.Variable.reg ~width:9 spec0 in
  let sram_wdata = Always.Variable.reg ~width:16 spec0 in
  let sram0_we = Always.Variable.reg ~width:1 spec0 in
  let sram1_we = Always.Variable.reg ~width:1 spec0 in
  let sram0_re = Always.Variable.reg ~width:1 spec0 in
  let sram1_re = Always.Variable.reg ~width:1 spec0 in
  let sram_rd_d1 = Always.Variable.reg ~width:1 spec0 in
  let sram_rd_latch = Always.Variable.reg ~width:16 spec0 in

  let pee0_cfg = Always.Variable.reg ~width:16 spec0 in
  let pee0_clkdiv = Always.Variable.reg ~width:16 spec_clkdiv in
  let pee0_lut_cfg = Always.Variable.reg ~width:8 spec0 in
  let pee0_codec_ext = Always.Variable.reg ~width:8 spec0 in
  let pee0_crc_width_ext = Always.Variable.reg ~width:8 spec0 in
  let pee0_io_ext = Always.Variable.reg ~width:8 spec0 in
  let pee0_crc_poly = Always.Variable.reg ~width:32 spec_poly in
  let pee0_crc_seed = Always.Variable.reg ~width:32 spec_seed in
  let pee0_tx_din = Always.Variable.reg ~width:8 spec0 in
  let pee0_tx_push = Always.Variable.reg ~width:1 spec0 in
  let pee0_rx_pop = Always.Variable.reg ~width:1 spec0 in

  let pee1_cfg = Always.Variable.reg ~width:16 spec0 in
  let pee1_clkdiv = Always.Variable.reg ~width:16 spec_clkdiv in
  let pee1_lut_cfg = Always.Variable.reg ~width:8 spec0 in
  let pee1_codec_ext = Always.Variable.reg ~width:8 spec0 in
  let pee1_crc_width_ext = Always.Variable.reg ~width:8 spec0 in
  let pee1_io_ext = Always.Variable.reg ~width:8 spec0 in
  let pee1_crc_poly = Always.Variable.reg ~width:32 spec_poly in
  let pee1_crc_seed = Always.Variable.reg ~width:32 spec_seed in
  let pee1_tx_din = Always.Variable.reg ~width:8 spec0 in
  let pee1_tx_push = Always.Variable.reg ~width:1 spec0 in
  let pee1_rx_pop = Always.Variable.reg ~width:1 spec0 in

  let bit_cnt = Always.Variable.reg ~width:3 spec0 in
  let shift_in = Always.Variable.reg ~width:8 spec0 in
  let shift_out = Always.Variable.reg ~width:8 spec0 in
  let got_cmd = Always.Variable.reg ~width:1 spec0 in
  let cmd_wr = Always.Variable.reg ~width:1 spec0 in
  let reg_addr = Always.Variable.reg ~width:7 spec0 in
  let sram_sel = Always.Variable.reg ~width:1 spec0 in
  let sram_hi_byte = Always.Variable.reg ~width:1 spec0 in
  let sram_lo_buf = Always.Variable.reg ~width:8 spec0 in

  let cs_active = ~:(bit cs_sync.value 2) in
  let sclk_rise = select sclk_sync.value 2 1 ==: of_string "2'b01" in
  let sclk_fall = select sclk_sync.value 2 1 ==: of_string "2'b10" in
  let qspi_en = bit sys_ctrl.value 5 in

  let next_shift_in =
    mux2
      qspi_en
      (select shift_in.value 3 0 @: io_s3.value)
      (select shift_in.value 6 0 @: bit io_s3.value 0)
  in
  let byte_done = mux2 qspi_en (bit_cnt.value ==:. 1) (bit_cnt.value ==:. 7) in

  let read_mux_for addr =
    let w = Always.Variable.wire ~default:(Jpe_crc.hex_const ~width:8 "A5") in
    Always.(
      compile
        [ switch addr
            [ of_int ~width:7 0x00, [ w <-- sys_ctrl.value ]
            ; of_int ~width:7 0x04, [ w <-- i.sys_status ]
            ; of_int ~width:7 0x06, [ w <-- i.pee0_status ]
            ; of_int ~width:7 0x07, [ w <-- i.pee1_status ]
            ; of_int ~width:7 0x0A, [ w <-- select sram_rd_latch.value 7 0 ]
            ; of_int ~width:7 0x0B, [ w <-- select sram_rd_latch.value 15 8 ]
            ; of_int ~width:7 0x0E, [ w <-- select i.pee0_pc 7 0 ]
            ; of_int ~width:7 0x0F, [ w <-- select i.pee1_pc 7 0 ]
            ; of_int ~width:7 0x24, [ w <-- i.pee0_rx_dout ]
            ; of_int ~width:7 0x44, [ w <-- i.pee1_rx_dout ]
            ]
        ]);
    w.value
  in
  let rd_mux = read_mux_for reg_addr.value in
  let cmd_addr = select next_shift_in 6 0 in
  let cmd_rd_mux = read_mux_for cmd_addr in

  let set_byte16 (r : Always.Variable.t) ~hi byte_val =
    Always.(
      if hi
      then r <-- (byte_val @: select r.value 7 0)
      else r <-- (select r.value 15 8 @: byte_val))
  in
  let set_byte32 (r : Always.Variable.t) ~idx byte_val =
    let b3 = select r.value 31 24 in
    let b2 = select r.value 23 16 in
    let b1 = select r.value 15 8 in
    let b0 = select r.value 7 0 in
    Always.(
      match idx with
      | 0 -> r <-- concat_msb [ b3; b2; b1; byte_val ]
      | 1 -> r <-- concat_msb [ b3; b2; byte_val; b0 ]
      | 2 -> r <-- concat_msb [ b3; byte_val; b1; b0 ]
      | _ -> r <-- concat_msb [ byte_val; b2; b1; b0 ])
  in

  Always.(
    compile
      [ (* Post-write auto-increment *)
        when_ (sram0_we.value |: sram1_we.value) [ sram_addr <-- (sram_addr.value +:. 1) ]
      ; (* Capture SRAM readback 1 cycle after strobe *)
        sram_rd_d1 <-- (sram0_re.value |: sram1_re.value)
      ; when_ sram_rd_d1.value
          [ sram_rd_latch <-- mux2 sram_sel.value i.sram1_rdata i.sram0_rdata ]
      ; (* Single-cycle strobe defaults *)
        sram0_we <--. 0
      ; sram1_we <--. 0
      ; sram0_re <--. 0
      ; sram1_re <--. 0
      ; pee0_tx_push <--. 0
      ; pee0_rx_pop <--. 0
      ; pee1_tx_push <--. 0
      ; pee1_rx_pop <--. 0
      ; (* Input synchronizers *)
        cs_sync <-- (select cs_sync.value 1 0 @: i.host_cs_n)
      ; sclk_sync <-- (select sclk_sync.value 1 0 @: i.host_sclk)
      ; io_s1 <-- i.host_io_in
      ; io_s2 <-- io_s1.value
      ; io_s3 <-- io_s2.value
      ; if_ (~:cs_active)
          [ bit_cnt <--. 0
          ; got_cmd <--. 0
          ; sram_hi_byte <--. 0
          ; host_io_oe <--. 0
          ; qspi_rd_armed <--. 0
          ]
          [ when_ sclk_rise
              [ shift_in <-- next_shift_in
              ; if_ byte_done
                  [ bit_cnt <--. 0
                  ; if_ (~:(got_cmd.value))
                      [ got_cmd <--. 1
                      ; cmd_wr <-- bit next_shift_in 7
                      ; reg_addr <-- cmd_addr
                      ; if_ (~:(bit next_shift_in 7))
                          [ shift_out <-- cmd_rd_mux
                          ; if_ qspi_en
                              [ (* JPE-3.1 (RT-01): hold IO Hi-Z until sclk_fall dead cycle preloads host_io_out *)
                                host_io_oe <--. 0
                              ; qspi_rd_armed <--. 1
                              ]
                              [ host_io_oe <-- of_string "4'b0010"
                              ; qspi_rd_armed <--. 0
                              ]
                          ]
                          [ host_io_oe <--. 0
                          ; qspi_rd_armed <--. 0
                          ]
                      ]
                      [ if_ cmd_wr.value
                          [ switch reg_addr.value
                              [ of_int ~width:7 0x00, [ sys_ctrl <-- next_shift_in ]
                              ; of_int ~width:7 0x08,
                                  [ sram_addr <-- (bit sram_addr.value 8 @: next_shift_in)
                                  ; sram_hi_byte <--. 0
                                  ]
                              ; of_int ~width:7 0x09,
                                  [ sram_addr <-- (bit next_shift_in 0 @: select sram_addr.value 7 0)
                                  ; sram_sel <-- bit next_shift_in 1
                                  ; sram_hi_byte <--. 0
                                  ; when_ (bit next_shift_in 7)
                                      [ sram0_re <-- ~:(bit next_shift_in 1)
                                      ; sram1_re <-- bit next_shift_in 1
                                      ]
                                  ]
                              ; of_int ~width:7 0x0C,
                                  [ if_ (~:(sram_hi_byte.value))
                                      [ sram_lo_buf <-- next_shift_in
                                      ; sram_hi_byte <--. 1
                                      ]
                                      [ sram_wdata <-- (next_shift_in @: sram_lo_buf.value)
                                      ; sram0_we <-- ~:(sram_sel.value)
                                      ; sram1_we <-- sram_sel.value
                                      ; sram_hi_byte <--. 0
                                      ]
                                  ]
                              ; of_int ~width:7 0x10, [ set_byte16 pee0_cfg ~hi:false next_shift_in ]
                              ; of_int ~width:7 0x11, [ set_byte16 pee0_cfg ~hi:true next_shift_in ]
                              ; of_int ~width:7 0x12, [ pee0_lut_cfg <-- next_shift_in ]
                              ; of_int ~width:7 0x13, [ pee0_codec_ext <-- next_shift_in ]
                              ; of_int ~width:7 0x16, [ pee0_crc_width_ext <-- next_shift_in ]
                              ; of_int ~width:7 0x17, [ pee0_io_ext <-- next_shift_in ]
                              ; of_int ~width:7 0x14, [ set_byte16 pee0_clkdiv ~hi:false next_shift_in ]
                              ; of_int ~width:7 0x15, [ set_byte16 pee0_clkdiv ~hi:true next_shift_in ]
                              ; of_int ~width:7 0x18, [ set_byte32 pee0_crc_poly ~idx:0 next_shift_in ]
                              ; of_int ~width:7 0x19, [ set_byte32 pee0_crc_poly ~idx:1 next_shift_in ]
                              ; of_int ~width:7 0x1A, [ set_byte32 pee0_crc_poly ~idx:2 next_shift_in ]
                              ; of_int ~width:7 0x1B, [ set_byte32 pee0_crc_poly ~idx:3 next_shift_in ]
                              ; of_int ~width:7 0x1C, [ set_byte32 pee0_crc_seed ~idx:0 next_shift_in ]
                              ; of_int ~width:7 0x1D, [ set_byte32 pee0_crc_seed ~idx:1 next_shift_in ]
                              ; of_int ~width:7 0x1E, [ set_byte32 pee0_crc_seed ~idx:2 next_shift_in ]
                              ; of_int ~width:7 0x1F, [ set_byte32 pee0_crc_seed ~idx:3 next_shift_in ]
                              ; of_int ~width:7 0x20,
                                  [ pee0_tx_din <-- next_shift_in
                                  ; pee0_tx_push <--. 1
                                  ]
                              ; of_int ~width:7 0x30, [ set_byte16 pee1_cfg ~hi:false next_shift_in ]
                              ; of_int ~width:7 0x31, [ set_byte16 pee1_cfg ~hi:true next_shift_in ]
                              ; of_int ~width:7 0x32, [ pee1_lut_cfg <-- next_shift_in ]
                              ; of_int ~width:7 0x33, [ pee1_codec_ext <-- next_shift_in ]
                              ; of_int ~width:7 0x36, [ pee1_crc_width_ext <-- next_shift_in ]
                              ; of_int ~width:7 0x37, [ pee1_io_ext <-- next_shift_in ]
                              ; of_int ~width:7 0x34, [ set_byte16 pee1_clkdiv ~hi:false next_shift_in ]
                              ; of_int ~width:7 0x35, [ set_byte16 pee1_clkdiv ~hi:true next_shift_in ]
                              ; of_int ~width:7 0x38, [ set_byte32 pee1_crc_poly ~idx:0 next_shift_in ]
                              ; of_int ~width:7 0x39, [ set_byte32 pee1_crc_poly ~idx:1 next_shift_in ]
                              ; of_int ~width:7 0x3A, [ set_byte32 pee1_crc_poly ~idx:2 next_shift_in ]
                              ; of_int ~width:7 0x3B, [ set_byte32 pee1_crc_poly ~idx:3 next_shift_in ]
                              ; of_int ~width:7 0x3C, [ set_byte32 pee1_crc_seed ~idx:0 next_shift_in ]
                              ; of_int ~width:7 0x3D, [ set_byte32 pee1_crc_seed ~idx:1 next_shift_in ]
                              ; of_int ~width:7 0x3E, [ set_byte32 pee1_crc_seed ~idx:2 next_shift_in ]
                              ; of_int ~width:7 0x3F, [ set_byte32 pee1_crc_seed ~idx:3 next_shift_in ]
                              ; of_int ~width:7 0x40,
                                  [ pee1_tx_din <-- next_shift_in
                                  ; pee1_tx_push <--. 1
                                  ]
                              ]
                          ]
                          [ (* JPE-3.1 (RT-04): pop RX FIFO on data-byte completion, not command byte *)
                            when_ (reg_addr.value ==:. 0x24) [ pee0_rx_pop <--. 1 ]
                          ; when_ (reg_addr.value ==:. 0x44) [ pee1_rx_pop <--. 1 ]
                          ; shift_out <-- rd_mux
                          ]
                      ]
                  ]
                  [ bit_cnt <-- (bit_cnt.value +:. 1) ]
              ]
          ; when_ (sclk_fall &: got_cmd.value &: ~:(cmd_wr.value))
              [ if_ qspi_en
                  [ host_io_out <-- select shift_out.value 7 4
                  ; shift_out <-- (select shift_out.value 3 0 @: zero 4)
                  ; when_ qspi_rd_armed.value
                      [ host_io_oe <-- of_string "4'b1111"
                      ; qspi_rd_armed <--. 0
                      ]
                  ]
                  [ host_io_out <-- concat_msb [ zero 2; bit shift_out.value 7; gnd ]
                  ; shift_out <-- (select shift_out.value 6 0 @: gnd)
                  ]
              ]
          ]
      ]);

  { O.host_io_out = host_io_out.value
  ; host_io_oe = host_io_oe.value
  ; sys_ctrl = sys_ctrl.value
  ; sram_addr = sram_addr.value
  ; sram_wdata = sram_wdata.value
  ; sram0_we = sram0_we.value
  ; sram1_we = sram1_we.value
  ; sram0_re = sram0_re.value
  ; sram1_re = sram1_re.value
  ; pee0_cfg = pee0_cfg.value
  ; pee0_clkdiv = pee0_clkdiv.value
  ; pee0_lut_cfg = pee0_lut_cfg.value
  ; pee0_codec_ext = pee0_codec_ext.value
  ; pee0_crc_width_ext = pee0_crc_width_ext.value
  ; pee0_io_ext = pee0_io_ext.value
  ; pee0_crc_poly = pee0_crc_poly.value
  ; pee0_crc_seed = pee0_crc_seed.value
  ; pee0_tx_din = pee0_tx_din.value
  ; pee0_tx_push = pee0_tx_push.value
  ; pee0_rx_pop = pee0_rx_pop.value
  ; pee1_cfg = pee1_cfg.value
  ; pee1_clkdiv = pee1_clkdiv.value
  ; pee1_lut_cfg = pee1_lut_cfg.value
  ; pee1_codec_ext = pee1_codec_ext.value
  ; pee1_crc_width_ext = pee1_crc_width_ext.value
  ; pee1_io_ext = pee1_io_ext.value
  ; pee1_crc_poly = pee1_crc_poly.value
  ; pee1_crc_seed = pee1_crc_seed.value
  ; pee1_tx_din = pee1_tx_din.value
  ; pee1_tx_push = pee1_tx_push.value
  ; pee1_rx_pop = pee1_rx_pop.value
  }
;;

let hierarchical scope =
  let module Scoped = Hierarchy.In_scope (I) (O) in
  Scoped.hierarchical ~scope ~name:"jpe_host" ~instance:"u_host" create
;;
