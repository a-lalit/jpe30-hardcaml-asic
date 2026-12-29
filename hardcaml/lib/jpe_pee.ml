open Base
open Hardcaml
open Signal

module I = struct
  type 'a t =
    { clk : 'a
    ; rst_n : 'a
    ; run_en : 'a
    ; soft_rst : 'a
    ; cfg_reg : 'a [@bits 16]
    ; clkdiv_inc : 'a [@bits 16]
    ; lut_cfg : 'a [@bits 8]
    ; codec_ext : 'a [@bits 8]
    ; crc_width_ext : 'a [@bits 8]
    ; crc_poly : 'a [@bits 32]
    ; crc_seed : 'a [@bits 32]
    ; sram_dout : 'a [@bits 16]
    ; pins_in : 'a [@bits 8]
    ; rx_hist_pair : 'a [@bits 2]
    ; se0_detect : 'a
    ; bus_collision : 'a
    ; tx_fifo_dout : 'a [@bits 8]
    ; tx_fifo_empty : 'a
    ; rx_fifo_full : 'a
    ; mbox_in : 'a [@bits 8]
    }
  [@@deriving sexp_of, hardcaml]
end

module O = struct
  type 'a t =
    { sram_ren : 'a
    ; sram_addr : 'a [@bits 9]
    ; sram_data_req : 'a
    ; sram_data_we : 'a
    ; sram_data_addr : 'a [@bits 9]
    ; sram_data_wdata : 'a [@bits 16]
    ; pins_out : 'a [@bits 6]
    ; pins_oe : 'a [@bits 2]
    ; tx_fifo_pop : 'a
    ; rx_fifo_din : 'a [@bits 8]
    ; rx_fifo_push : 'a
    ; mbox_out : 'a [@bits 8]
    ; irq_out : 'a
    ; stack_ovf : 'a
    ; pc_dbg : 'a [@bits 9]
    }
  [@@deriving sexp_of, hardcaml]
end

let bitrev8 v = concat_lsb (List.rev (bits_lsb v))

let create scope (i : _ I.t) =
  let spec = Jpe_crc.reg_spec_active_low ~clock:i.clk ~rst_n:i.rst_n () in

  (* Pipeline & control state *)
  let pc = Always.Variable.reg ~width:9 spec in
  let pipe_valid = Always.Variable.reg ~width:1 spec in
  let dptr = Always.Variable.reg ~width:7 spec in
  let pkt_rd_wait = Always.Variable.reg ~width:1 spec in
  let dly_cnt = Always.Variable.reg ~width:3 spec in

  (* 2-deep hardware CALL/RET stack *)
  let ret_stack_0 = Always.Variable.reg ~width:9 spec in
  let ret_stack_1 = Always.Variable.reg ~width:9 spec in
  let ret_sp = Always.Variable.reg ~width:2 spec in
  let stack_ovf = Always.Variable.reg ~width:1 spec in

  (* Datapath registers *)
  let reg_x = Always.Variable.reg ~width:8 spec in
  let reg_y = Always.Variable.reg ~width:8 spec in
  let isr = Always.Variable.reg ~width:8 spec in
  let osr = Always.Variable.reg ~width:8 spec in
  let nrzi_state = Always.Variable.reg ~width:1 spec in
  let manch_phase = Always.Variable.reg ~width:1 spec in
  let rx_p0 = Always.Variable.reg ~width:1 spec in
  let pins_in_prev = Always.Variable.reg ~width:8 spec in

  (* F5: Edge-wait latches so WAIT EDGE never misses edges between NCO pace ticks *)
  let edge_rise_latched = Always.Variable.reg ~width:8 spec in
  let edge_fall_latched = Always.Variable.reg ~width:8 spec in

  (* Individual 1-bit pin regs so side-set and OUT/SET never clobber each other *)
  let pout = Array.init 6 ~f:(fun _ -> Always.Variable.reg ~width:1 spec) in
  let poe = Array.init 2 ~f:(fun _ -> Always.Variable.reg ~width:1 spec) in
  let pins_out_r = concat_lsb (Array.to_list (Array.map pout ~f:(fun r -> r.value))) in
  let pins_oe_r = concat_lsb (Array.to_list (Array.map poe ~f:(fun r -> r.value))) in

  let mbox_out = Always.Variable.reg ~width:8 spec in
  let irq_out = Always.Variable.reg ~width:1 spec in

  (* Fractional NCO / Edge-Sync DPLL *)
  let nco_acc = Always.Variable.reg ~width:17 spec in
  let dpll_tick = bit nco_acc.value 16 in
  let rx_edge =
    (bit i.pins_in 0 ^: bit pins_in_prev.value 0)
    |: (bit i.rx_hist_pair 0 ^: bit i.rx_hist_pair 1)
  in

  (* Decode fields of fetched 16-bit instruction *)
  let instr = i.sram_dout in
  let opcode = select instr 15 13 in
  let side_dly = select instr 12 10 in
  let ss_bits = select i.cfg_reg 1 0 in
  let shift_r = bit i.cfg_reg 2 in
  let cod_mode = bit i.cfg_reg 3 in
  let stuff_en = bit i.cfg_reg 4 in
  let dpll_res = bit i.cfg_reg 5 in
  let jmp_pin = select i.cfg_reg 8 6 in
  let usb_diff = bit i.cfg_reg 9 in
  let usb_se0 = bit i.cfg_reg 10 in
  let crc_width = select i.cfg_reg 12 11 in
  let nco_pace_en = bit i.cfg_reg 13 in
  let lut_en = bit i.codec_ext 0 in
  let lut_2phase = bit i.codec_ext 1 in
  let stuff_mode_ext = select i.codec_ext 3 2 in
  let stuff_len_ext = select i.codec_ext 6 4 in
  let crc_msb_first = bit i.codec_ext 7 in
  let eff_2phase = mux2 lut_en lut_2phase cod_mode in
  let eff_stuff_active = stuff_en |: (stuff_mode_ext <>:. 0) in

  (* F4 & F6: Immediate 0-cycle pin release on halt/soft_rst + live USB SE0 override *)
  let active = i.run_en &: ~:(i.soft_rst) in
  let se0_override = active &: usb_diff &: usb_se0 in
  let pins_out =
    mux2 se0_override (zero 2 @: select pins_out_r 3 0) pins_out_r
  in
  let pins_oe =
    mux2 (~:active) (zero 2) (mux2 se0_override (ones 2) pins_oe_r)
  in

  let instr_dly =
    mux2
      (opcode ==:. 0)
      (zero 3)
      (mux ss_bits
         [ side_dly
         ; gnd @: select side_dly 1 0
         ; zero 2 @: bit side_dly 0
         ; zero 3
         ])
  in

  (* Jump condition evaluation *)
  let jmp_cond = select instr 11 9 in
  let pins_in_list = bits_lsb i.pins_in in
  let pins_in_prev_list = bits_lsb pins_in_prev.value in
  let rise_latched_list = bits_lsb edge_rise_latched.value in
  let fall_latched_list = bits_lsb edge_fall_latched.value in
  let jmp_pin_val = mux jmp_pin pins_in_list in
  let jmp_taken =
    mux jmp_cond
      [ vdd
      ; reg_x.value ==:. 0
      ; reg_x.value <>:. 0
      ; reg_y.value ==:. 0
      ; reg_y.value <>:. 0
      ; jmp_pin_val
      ; i.se0_detect
      ; i.bus_collision
      ]
  in

  (* WAIT condition evaluation (F5: combines live edge with NCO-latched edge) *)
  let wait_pol = bit instr 9 in
  let wait_src = select instr 8 7 in
  let wait_idx = select instr 6 4 in
  let wait_pin_now = mux wait_idx pins_in_list in
  let wait_pin_prev = mux wait_idx pins_in_prev_list in
  let wait_rise = (wait_pin_now &: ~:wait_pin_prev) |: mux wait_idx rise_latched_list in
  let wait_fall = (~:wait_pin_now &: wait_pin_prev) |: mux wait_idx fall_latched_list in
  let wait_met =
    mux wait_src
      [ wait_pin_now ==: wait_pol
      ; mux2 wait_pol wait_rise wait_fall
      ; dpll_tick
      ; i.se0_detect ==: wait_pol
      ]
  in

  (* Stall & atomic execution enable *)
  let is_wait = pipe_valid.value &: (opcode ==:. 1) &: ~:wait_met in
  let is_fblock =
    pipe_valid.value
    &: (opcode ==:. 4)
    &: bit instr 8
    &: (select instr 6 4 ==:. 0)
    &: mux2 (bit instr 9) i.tx_fifo_empty i.rx_fifo_full
  in
  let pace_stall = nco_pace_en &: ~:dpll_tick in
  let stall = (dly_cnt.value <>:. 0) |: is_wait |: is_fblock |: pace_stall in
  let exec_en = active &: ~:(pkt_rd_wait.value) &: pipe_valid.value &: ~:stall in

  (* Split-use Hard SRAM Packet Buffer: PUSH sel=6 (ST_PKT), PULL sel=6 (LD_PKT) *)
  let is_pkt_st = exec_en &: (opcode ==:. 4) &: ~:(bit instr 9) &: (select instr 6 4 ==:. 6) in
  let is_pkt_ld = exec_en &: (opcode ==:. 4) &: bit instr 9 &: (select instr 6 4 ==:. 6) in
  let sram_data_req = is_pkt_st |: is_pkt_ld in
  let sram_data_we = is_pkt_st in
  let sram_data_addr = of_int ~width:2 3 @: dptr.value in  (* 384..511, provably disjoint from pc < 384 *)
  let sram_data_wdata = zero 8 @: isr.value in

  (* Line coding: Legacy NRZI/Manchester + JPE-3.0 Universal 8-entry LUT (symmetric TX & RX) *)
  let raw_in_bit = bit i.pins_in 0 in
  let nrzi_dec = ~:(raw_in_bit ^: nrzi_state.value) in
  let manch_dec = raw_in_bit ^: ~:(manch_phase.value) in
  let lut_bits = bits_lsb i.lut_cfg in
  let lut_d1_p0 = mux (concat_msb [ nrzi_state.value; vdd; gnd ]) lut_bits in
  let lut_d1_p1 = mux (concat_msb [ nrzi_state.value; vdd; vdd ]) lut_bits in
  let lut_rx_1p = raw_in_bit ==: lut_d1_p0 in
  let lut_rx_2p = (rx_p0.value ==: lut_d1_p0) &: (raw_in_bit ==: lut_d1_p1) in
  let lut_dec = mux2 eff_2phase lut_rx_2p lut_rx_1p in
  let legacy_dec = mux2 eff_2phase manch_dec nrzi_dec in
  let dec_in_bit = mux2 lut_en lut_dec legacy_dec in
  let in_eff_bit = mux2 (bit instr 0) dec_in_bit raw_in_bit in

  let raw_out_bit = mux2 shift_r (bit osr.value 0) (bit osr.value 7) in

  (* Combinational CRC & polarity-agnostic bit-stuffing control *)
  let is_cfg = exec_en &: (opcode ==:. 7) in
  let is_in = exec_en &: (opcode ==:. 2) in
  let is_out = exec_en &: (opcode ==:. 3) in
  let crc_init_c = is_cfg &: (select instr 9 7 ==:. 0) in
  let stuff_clr_c = is_cfg &: (select instr 9 7 ==:. 2) in
  let out_crc_step =
    is_out
    &: bit instr 1
    &: (~:(bit instr 0) |: ~:eff_2phase |: manch_phase.value)
  in
  let in_sym_done = ~:(bit instr 0) |: ~:eff_2phase |: manch_phase.value in
  let in_crc_step = is_in &: bit instr 1 &: in_sym_done in
  let crc_step_c = out_crc_step |: in_crc_step in
  let stuff_step_c =
    (is_out &: bit instr 0 &: ~:eff_2phase &: eff_stuff_active)
    |: (is_in &: bit instr 0 &: ~:eff_2phase &: eff_stuff_active)
  in
  let crc_bit_c = mux2 is_in in_eff_bit raw_out_bit in

  (* JPE-3.0 Universal 1..32-bit MSB/LSB CRC & Polarity-Agnostic Stuffer *)
  let crc_o =
    Jpe_crc.hierarchical
      (Scope.sub_scope scope "u_crc")
      { Jpe_crc.I.clk = i.clk
      ; rst_n = i.rst_n
      ; crc_init = crc_init_c
      ; crc_step = crc_step_c
      ; stuff_step = stuff_step_c
      ; bit_in = crc_bit_c
      ; stuff_en
      ; stuff_clr = stuff_clr_c
      ; crc_width
      ; crc_width_ext = select i.crc_width_ext 5 0
      ; crc_msb_first
      ; stuff_mode_ext
      ; stuff_len = stuff_len_ext
      ; poly = i.crc_poly
      ; seed = i.crc_seed
      }
  in
  let crc_val = crc_o.crc_val in
  let stuff_hit = crc_o.stuff_hit in
  let stuff_bit = crc_o.stuff_bit in

  (* Hardware auto-repeat on OUT stuff-slot (holds PC & OSR, emits polarity-agnostic stuff_bit) *)
  let stuff_repeat =
    pipe_valid.value
    &: (opcode ==:. 3)
    &: eff_stuff_active
    &: stuff_hit
    &: bit instr 0
    &: ~:eff_2phase
  in

  let eff_tx_bit =
    mux2 (eff_stuff_active &: stuff_hit &: ~:eff_2phase) stuff_bit raw_out_bit
  in
  let nrzi_enc = mux2 eff_tx_bit nrzi_state.value ~:(nrzi_state.value) in
  let manch_enc = raw_out_bit ^: ~:(manch_phase.value) in
  let lut_idx = concat_msb [ nrzi_state.value; eff_tx_bit; manch_phase.value ] in
  let lut_enc = mux lut_idx (bits_lsb i.lut_cfg) in
  let enc_out_bit = mux2 lut_en lut_enc (mux2 cod_mode manch_enc nrzi_enc) in
  let out_eff_bit = mux2 (bit instr 0) enc_out_bit raw_out_bit in

  (* F1: Atomic combinational FIFO handshake *)
  let tx_fifo_pop =
    exec_en
    &: (opcode ==:. 4)
    &: bit instr 9
    &: (select instr 6 4 ==:. 0)
    &: ~:(i.tx_fifo_empty)
  in
  let rx_fifo_push =
    exec_en
    &: (opcode ==:. 4)
    &: ~:(bit instr 9)
    &: (select instr 6 4 ==:. 0)
    &: ~:(i.rx_fifo_full)
  in
  let rx_fifo_din = isr.value in

  (* Hold SRAM output on stall OR stuff_repeat so current OUT repeats cleanly *)
  let sram_ren = active &: ~:stall &: ~:stuff_repeat in
  let sram_addr = pc.value in
  let pc_dbg = pc.value in

  (* ALU *)
  let alu_src_val =
    mux (select instr 3 1)
      [ reg_x.value
      ; reg_y.value
      ; isr.value
      ; osr.value
      ; i.pins_in
      ; select crc_val 7 0
      ; i.mbox_in
      ; zero 8
      ]
  in
  let alu_res =
    mux (select instr 6 4)
      [ alu_src_val
      ; ~:alu_src_val
      ; reg_x.value ^: alu_src_val
      ; reg_x.value &: alu_src_val
      ; alu_src_val +:. 1
      ; alu_src_val -:. 1
      ; bitrev8 alu_src_val
      ; alu_src_val
      ]
  in

  Always.(
    compile
      [ if_ (~:active)
          ([ pc <--. 0
           ; pipe_valid <--. 0
          ; dptr <--. 0
          ; pkt_rd_wait <--. 0
           ; dly_cnt <--. 0
           ; ret_sp <--. 0
           ; stack_ovf <--. 0
           ; manch_phase <--. 0
           ; nrzi_state <--. 0
           ; rx_p0 <--. 0
           ; irq_out <--. 0
           ; nco_acc <--. 0
           ; pins_in_prev <-- i.pins_in
           ; edge_rise_latched <--. 0
           ; edge_fall_latched <--. 0
           ]
           @ List.init 6 ~f:(fun k -> pout.(k) <--. 0)
           @ List.init 2 ~f:(fun k -> poe.(k) <--. 0))
          [ pins_in_prev <-- i.pins_in
          ; if_ (dpll_res &: rx_edge)
              [ nco_acc <-- Jpe_crc.hex_const ~width:17 "08000" ]
              [ nco_acc <-- ((gnd @: select nco_acc.value 15 0) +: (gnd @: i.clkdiv_inc)) ]
          ; if_ pace_stall
              [ pc <-- pc.value
              ; edge_rise_latched
                <-- (edge_rise_latched.value |: (i.pins_in &: ~:(pins_in_prev.value)))
              ; edge_fall_latched
                <-- (edge_fall_latched.value |: (~:(i.pins_in) &: pins_in_prev.value))
              ]
              [ edge_rise_latched <--. 0
              ; edge_fall_latched <--. 0
              ; if_ pkt_rd_wait.value
                  [ (* JPE-3.1 (RT-08): latch SRAM data BEFORE any delay stall *)
                    osr <-- select i.sram_dout 7 0
                  ; dptr <-- (dptr.value +:. 1)
                  ; pkt_rd_wait <--. 0
                  ; pipe_valid <--. 1
                  ; pc <-- mux2 (pc.value >=:. 383) (zero 9) (pc.value +:. 1)
                  ]
                  [ if_ (dly_cnt.value <>:. 0)
                      [ dly_cnt <-- (dly_cnt.value -:. 1) ]
                      [ if_ (~:(pipe_valid.value))
                          [ pipe_valid <--. 1
                          ; pc <-- mux2 (pc.value >=:. 383) (zero 9) (pc.value +:. 1)
                          ]
                      [ if_ (is_wait |: is_fblock)
                          [ pc <-- pc.value ]
                          [ (* Side-set drives pout[1], pout[2:1], pout[3:1] *)
                            when_ (opcode <>:. 0)
                              [ switch ss_bits
                                  [ of_int ~width:2 1, [ pout.(1) <-- bit side_dly 2 ]
                                  ; of_int ~width:2 2,
                                      [ pout.(1) <-- bit side_dly 1
                                      ; pout.(2) <-- bit side_dly 2
                                      ]
                                  ; of_int ~width:2 3,
                                      [ pout.(1) <-- bit side_dly 0
                                      ; pout.(2) <-- bit side_dly 1
                                      ; pout.(3) <-- bit side_dly 2
                                      ]
                                  ]
                              ]
                          ; dly_cnt <-- instr_dly
                          ; when_ (~:stuff_repeat) [ pc <-- mux2 (pc.value >=:. 383) (zero 9) (pc.value +:. 1) ]
                          ; switch opcode
                              [ (* 3'b000: JMP / CALL (F8: overflow sets flag without corrupting stack or branching) *)
                                of_int ~width:3 0,
                                  [ when_ ((jmp_cond ==:. 2) &: (reg_x.value <>:. 0))
                                      [ reg_x <-- (reg_x.value -:. 1) ]
                                  ; when_ ((jmp_cond ==:. 4) &: (reg_y.value <>:. 0))
                                      [ reg_y <-- (reg_y.value -:. 1) ]
                                  ; when_ jmp_taken
                                      [ if_ (bit instr 12 &: (ret_sp.value ==:. 2))
                                          [ stack_ovf <--. 1 ]
                                          [ when_ (bit instr 12)
                                              [ ret_stack_1 <-- ret_stack_0.value
                                              ; ret_stack_0 <-- pc.value
                                              ; ret_sp <-- (ret_sp.value +:. 1)
                                              ]
                                          ; pc <-- mux2 (select instr 8 0 >=:. 384) (zero 9) (select instr 8 0)
                                          ; pipe_valid <--. 0
                                          ]
                                      ]
                                  ]
                              ; (* 3'b001: WAIT (met) *)
                                of_int ~width:3 1, []
                              ; (* 3'b010: IN *)
                                of_int ~width:3 2,
                                  [ when_ (bit instr 0)
                                      [ if_ eff_2phase
                                          [ manch_phase <-- ~:(manch_phase.value)
                                          ; if_ (~:(manch_phase.value))
                                              [ rx_p0 <-- raw_in_bit ]
                                              [ nrzi_state <-- raw_in_bit ]
                                          ]
                                          [ nrzi_state <-- raw_in_bit ]
                                      ]
                                  ; when_ (in_sym_done &: ~:(eff_stuff_active &: stuff_hit &: bit instr 0))
                                      [ switch (select instr 9 7)
                                          [ of_int ~width:3 0,
                                              [ isr <--
                                                  mux2
                                                    shift_r
                                                    (in_eff_bit @: select isr.value 7 1)
                                                    (select isr.value 6 0 @: in_eff_bit)
                                              ]
                                          ; of_int ~width:3 1, [ isr <-- reg_x.value ]
                                          ; of_int ~width:3 2, [ isr <-- reg_y.value ]
                                          ; of_int ~width:3 3, [ isr <-- select crc_val 7 0 ]
                                          ; of_int ~width:3 4,
                                              [ isr <-- (select isr.value 5 0 @: i.rx_hist_pair) ]
                                          ; of_int ~width:3 5,
                                              [ isr <--
                                                  mux2
                                                    shift_r
                                                    (bit i.pins_in 6 @: select isr.value 7 1)
                                                    (select isr.value 6 0 @: bit i.pins_in 6)
                                              ]
                                          ; of_int ~width:3 6, [ isr <-- i.pins_in ]
                                          ; of_int ~width:3 7, [ isr <-- i.pins_in ]
                                          ]
                                      ]
                                  ]
                              ; (* 3'b011: OUT *)
                                of_int ~width:3 3,
                                  [ when_ (bit instr 0)
                                      [ if_ eff_2phase
                                          [ manch_phase <-- ~:(manch_phase.value)
                                          ; when_ manch_phase.value [ nrzi_state <-- enc_out_bit ]
                                          ]
                                          [ nrzi_state <-- enc_out_bit ]
                                      ]
                                  ; switch (select instr 9 7)
                                      [ of_int ~width:3 0,
                                          [ pout.(0) <-- out_eff_bit
                                          ; when_ usb_diff
                                              [ poe.(0) <--. 1
                                              ; poe.(1) <--. 1
                                              ; pout.(4) <-- out_eff_bit
                                              ; pout.(5) <-- ~:out_eff_bit
                                              ]
                                          ]
                                      ; of_int ~width:3 1, [ poe.(0) <-- ~:out_eff_bit ]
                                      ; of_int ~width:3 2, [ reg_x <-- osr.value ]
                                      ; of_int ~width:3 3, [ reg_y <-- osr.value ]
                                      ; of_int ~width:3 4,
                                          [ pc <-- (gnd @: osr.value)
                                          ; pipe_valid <--. 0
                                          ]
                                      ; of_int ~width:3 5,
                                          List.init 6 ~f:(fun k -> pout.(k) <-- bit osr.value k)
                                      ; of_int ~width:3 6,
                                          List.init 6 ~f:(fun k -> pout.(k) <-- bit osr.value k)
                                      ; of_int ~width:3 7,
                                          List.init 6 ~f:(fun k -> pout.(k) <-- bit osr.value k)
                                      ]
                                  ; when_
                                      (~:( stuff_repeat
                                           |: (bit instr 0 &: eff_2phase &: ~:(manch_phase.value)) ))
                                      [ osr <--
                                          mux2
                                            shift_r
                                            (gnd @: select osr.value 7 1)
                                            (select osr.value 6 0 @: gnd)
                                      ]
                                  ]
                              ; (* 3'b100: FIFO PUSH / PULL *)
                                of_int ~width:3 4,
                                  [ if_ (bit instr 9)
                                      [ switch (select instr 6 4)
                                          [ of_int ~width:3 0,
                                              [ when_ (~:(i.tx_fifo_empty))
                                                  [ osr <-- i.tx_fifo_dout ]
                                              ]
                                          ; of_int ~width:3 1, [ osr <-- i.mbox_in ]
                                          ; of_int ~width:3 2, [ osr <-- select crc_val 7 0 ]
                                          ; of_int ~width:3 3, [ osr <-- select crc_val 15 8 ]
                                          ; of_int ~width:3 4, [ osr <-- select crc_val 23 16 ]
                                          ; of_int ~width:3 5, [ osr <-- select crc_val 31 24 ]
                                          ; of_int ~width:3 6,
                                              [ (* LD_PKT: 1-cycle SRAM read from 384+dptr *)
                                                pkt_rd_wait <--. 1
                                              ; pipe_valid <--. 0
                                              ; pc <-- pc.value
                                              ]
                                          ; of_int ~width:3 7, [ osr <--. 0 ]
                                          ]
                                      ]
                                      [ when_ (select instr 6 4 ==:. 1) [ mbox_out <-- isr.value ]
                                      ; when_ (select instr 6 4 ==:. 6)
                                          [ (* ST_PKT: 1-cycle SRAM write to 384+dptr *)
                                            dptr <-- (dptr.value +:. 1)
                                          ; pipe_valid <--. 0
                                          ; pc <-- pc.value
                                          ]
                                      ]
                                  ]
                              ; (* 3'b101: ALU / RET *)
                                of_int ~width:3 5,
                                  [ switch (select instr 9 7)
                                      [ of_int ~width:3 0, [ reg_x <-- alu_res ]
                                      ; of_int ~width:3 1, [ reg_y <-- alu_res ]
                                      ; of_int ~width:3 2, [ isr <-- alu_res ]
                                      ; of_int ~width:3 3, [ osr <-- alu_res ]
                                      ; of_int ~width:3 4,
                                          [ when_ (ret_sp.value <>:. 0)
                                              [ pc <-- ret_stack_0.value
                                              ; ret_stack_0 <-- ret_stack_1.value
                                              ; ret_sp <-- (ret_sp.value -:. 1)
                                              ; pipe_valid <--. 0
                                              ]
                                          ]
                                      ]
                                  ]
                              ; (* 3'b110: SET *)
                                of_int ~width:3 6,
                                  [ switch (select instr 9 7)
                                      [ of_int ~width:3 0,
                                          (List.init 5 ~f:(fun k -> pout.(k) <-- bit instr (k + 2))
                                           @ [ when_ usb_diff
                                                 [ poe.(0) <--. 1
                                                 ; poe.(1) <--. 1
                                                 ; if_ (select instr 6 2 ==:. 0)
                                                     [ pout.(4) <--. 0; pout.(5) <--. 0 ]
                                                     [ pout.(4) <-- bit instr 2
                                                     ; pout.(5) <-- ~:(bit instr 2)
                                                     ]
                                                 ]
                                             ])
                                      ; of_int ~width:3 1,
                                          [ if_ (bit instr 4)
                                              [ poe.(1) <-- bit instr 3 ]
                                              [ poe.(0) <-- bit instr 2
                                              ; poe.(1) <-- bit instr 3
                                              ]
                                          ]
                                      ; of_int ~width:3 2, [ reg_x <-- (zero 3 @: select instr 6 2) ]
                                      ; of_int ~width:3 3, [ reg_y <-- (zero 3 @: select instr 6 2) ]
                                      ; of_int ~width:3 4, [ irq_out <-- bit instr 2 ]
                                      ; of_int ~width:3 5,
                                          [ pout.(4) <-- bit instr 2
                                          ; pout.(5) <-- bit instr 3
                                          ]
                                      ]
                                  ]
                              ; (* 3'b111: CFG *)
                                of_int ~width:3 7,
                                  [ switch (select instr 9 7)
                                      [ of_int ~width:3 0, []
                                      ; of_int ~width:3 1,
                                          [ nco_acc <-- Jpe_crc.hex_const ~width:17 "08000" ]
                                      ; of_int ~width:3 2, []
                                      ; of_int ~width:3 3, [ nrzi_state <-- bit instr 0 ]
                                      ; of_int ~width:3 4, [ manch_phase <-- bit instr 0 ]
                                      ; of_int ~width:3 5, [ dptr <-- select instr 6 0 ]
                                      ]
                                  ]
                              ]
                          ]
                      ]
                      ]
                  ]
              ]
          ]
      ]);

  { O.sram_ren
  ; sram_addr
  ; sram_data_req
  ; sram_data_we
  ; sram_data_addr
  ; sram_data_wdata
  ; pins_out
  ; pins_oe
  ; tx_fifo_pop
  ; rx_fifo_din
  ; rx_fifo_push
  ; mbox_out = mbox_out.value
  ; irq_out = irq_out.value
  ; stack_ovf = stack_ovf.value
  ; pc_dbg
  }
;;

let hierarchical ~instance scope =
  let module Scoped = Hierarchy.In_scope (I) (O) in
  Scoped.hierarchical ~scope ~name:"jpe_pee" ~instance create
;;
