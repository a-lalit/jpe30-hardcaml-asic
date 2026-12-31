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
    ; rx_pin_in : 'a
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
    ; tx_underrun : 'a
    ; rx_overrun : 'a
    ; bad_exec_sticky : 'a
    ; pc_dbg : 'a [@bits 9]
    }
  [@@deriving sexp_of, hardcaml]
end

let bitrev8 v = concat_lsb (List.rev (bits_lsb v))

let create scope (i : _ I.t) =
  let spec = Jpe_crc.reg_spec_active_low ~clock:i.clk ~rst_n:i.rst_n () in

  (* Pipeline, held IR, & formal code-vs-data safety state *)
  let pc = Always.Variable.reg ~width:9 spec in
  let ir = Always.Variable.reg ~width:16 spec in
  let ir_valid = Always.Variable.reg ~width:1 spec in
  let ir_is_code = Always.Variable.reg ~width:1 spec in
  let dout_is_code = Always.Variable.reg ~width:1 spec in
  let dptr = Always.Variable.reg ~width:7 spec in
  let pkt_rd_wait = Always.Variable.reg ~width:1 spec in
  let pkt_pref_valid = Always.Variable.reg ~width:1 spec in
  let pkt_pref_wait = Always.Variable.reg ~width:1 spec in
  let pkt_pref_data = Always.Variable.reg ~width:8 spec in
  let dly_cnt = Always.Variable.reg ~width:3 spec in

  (* Zero-overhead multi-bit OUT/IN, auto-pull/auto-push, & direct ~CRC cursor *)
  let out_rem = Always.Variable.reg ~width:5 spec in
  let in_rem = Always.Variable.reg ~width:5 spec in
  let osr_bits_rem = Always.Variable.reg ~width:4 spec in
  let isr_bits_cnt = Always.Variable.reg ~width:4 spec in
  let crc_bit_idx = Always.Variable.reg ~width:5 spec in
  let tx_underrun = Always.Variable.reg ~width:1 spec in
  let rx_overrun = Always.Variable.reg ~width:1 spec in
  let bad_exec_sticky = Always.Variable.reg ~width:1 spec in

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
  let rx_pin_prev = Always.Variable.reg ~width:1 spec in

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
  let rx_edge = i.rx_pin_in ^: rx_pin_prev.value in

  (* Combinational instruction source: fresh code from SRAM or held IR *)
  let instr = mux2 dout_is_code.value i.sram_dout ir.value in
  let cur_is_code = mux2 dout_is_code.value vdd ir_is_code.value in
  let cur_valid = dout_is_code.value |: ir_valid.value in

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
  let autopull_en = bit i.cfg_reg 14 in
  let autopull_src = bit i.cfg_reg 15 in
  let lut_en = bit i.codec_ext 0 in
  let lut_2phase = bit i.codec_ext 1 in
  let stuff_mode_ext = select i.codec_ext 3 2 in
  let stuff_len_ext = select i.codec_ext 6 4 in
  let crc_msb_first = bit i.codec_ext 7 in
  let crc_w_ext_6 = select i.crc_width_ext 5 0 in
  let autopush_en = bit i.crc_width_ext 6 in
  let autopush_pkt = bit i.crc_width_ext 7 in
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
  let is_wait = cur_valid &: (opcode ==:. 1) &: ~:wait_met in
  let is_fblock =
    cur_valid
    &: (opcode ==:. 4)
    &: bit instr 8
    &: (select instr 6 4 ==:. 0)
    &: mux2 (bit instr 9) i.tx_fifo_empty i.rx_fifo_full
  in
  let out_dst = select instr 9 7 in
  let is_out_stream = (out_dst ==:. 0) |: (out_dst ==:. 1) in
  let is_sram_ap_stall =
    cur_valid
    &: (opcode ==:. 3)
    &: is_out_stream
    &: autopull_en
    &: autopull_src
    &: (osr_bits_rem.value ==:. 0)
    &: ~:(pkt_pref_valid.value)
  in
  let pace_stall = nco_pace_en &: ~:dpll_tick in
  let stall =
    (dly_cnt.value <>:. 0) |: is_wait |: is_fblock |: is_sram_ap_stall |: pace_stall
  in
  let exec_en = active &: ~:(pkt_rd_wait.value) &: cur_valid &: ~:stall in
  let bad_exec = exec_en &: ~:cur_is_code in

  (* Decode OUT/IN sub-modes *)
  let is_cfg = exec_en &: (opcode ==:. 7) in
  let is_in = exec_en &: (opcode ==:. 2) in
  let is_out = exec_en &: (opcode ==:. 3) in
  let is_out_crcn = out_dst ==:. 6 in
  let in_src = select instr 9 7 in
  let is_in_stream = (in_src ==:. 0) |: (in_src ==:. 5) in

  (* Auto-pull byte selection (0-cycle FWFT FIFO or prefetched SRAM packet buffer) *)
  let ap_need_byte = autopull_en &: is_out_stream &: (osr_bits_rem.value ==:. 0) in
  let ap_byte = mux2 autopull_src pkt_pref_data.value i.tx_fifo_dout in
  let ap_valid = mux2 autopull_src pkt_pref_valid.value (~:(i.tx_fifo_empty)) in
  let eff_osr_byte = mux2 ap_need_byte ap_byte osr.value in
  let raw_osr_bit = mux2 shift_r (bit eff_osr_byte 0) (bit eff_osr_byte 7) in

  (* Line coding RX: uses selected rx_pin_in for IN PINS *)
  let raw_in_bit = i.rx_pin_in in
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

  (* Wire forward-declaration for crc_val so OUT PINS_CRCN can read ~crc_val *)
  let crc_val_w = wire 32 in
  let legacy_crc_w =
    mux crc_width
      [ of_int ~width:6 32
      ; of_int ~width:6 16
      ; of_int ~width:6 5
      ; of_int ~width:6 8
      ]
  in
  let eff_crc_w =
    mux2 (crc_w_ext_6 ==:. 0) legacy_crc_w
      (mux2 (crc_w_ext_6 >:. 32) (of_int ~width:6 32) crc_w_ext_6)
  in
  let eff_crc_top = select (eff_crc_w -:. 1) 4 0 in
  let crc_bit_sel = mux2 crc_msb_first (eff_crc_top -: crc_bit_idx.value) crc_bit_idx.value in
  let raw_crcn_bit = ~:(mux crc_bit_sel (bits_lsb crc_val_w)) in
  let raw_out_bit = mux2 is_out_crcn raw_crcn_bit raw_osr_bit in

  (* Combinational CRC & polarity-agnostic bit-stuffing control *)
  let crc_init_c = is_cfg &: (select instr 9 7 ==:. 0) in
  let stuff_clr_c = is_cfg &: (select instr 9 7 ==:. 2) in
  let out_phase_done = ~:(bit instr 0) |: ~:eff_2phase |: manch_phase.value in
  let in_sym_done = ~:(bit instr 0) |: ~:eff_2phase |: manch_phase.value in

  (* Wire forward-declaration for stuff_hit to gate multi-bit advance *)
  let stuff_hit_w = wire 1 in
  let stuff_repeat =
    cur_valid
    &: (opcode ==:. 3)
    &: eff_stuff_active
    &: stuff_hit_w
    &: bit instr 0
    &: ~:eff_2phase
  in
  let out_crc_step = is_out &: bit instr 1 &: out_phase_done &: ~:stuff_repeat in
  let in_crc_step = is_in &: bit instr 1 &: in_sym_done &: ~:(eff_stuff_active &: stuff_hit_w &: bit instr 0) in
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
      ; crc_width_ext = crc_w_ext_6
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
  crc_val_w <== crc_val;
  stuff_hit_w <== stuff_hit;

  let eff_tx_bit =
    mux2 (eff_stuff_active &: stuff_hit &: ~:eff_2phase) stuff_bit raw_out_bit
  in
  let nrzi_enc = mux2 eff_tx_bit nrzi_state.value ~:(nrzi_state.value) in
  let manch_enc = raw_out_bit ^: ~:(manch_phase.value) in
  let lut_idx = concat_msb [ nrzi_state.value; eff_tx_bit; manch_phase.value ] in
  let lut_enc = mux lut_idx (bits_lsb i.lut_cfg) in
  let enc_out_bit = mux2 lut_en lut_enc (mux2 cod_mode manch_enc nrzi_enc) in
  let out_eff_bit = mux2 (bit instr 0) enc_out_bit raw_out_bit in

  (* Multi-bit OUT & IN hold logic (cnt=0 -> 32 bits, cnt=1..31 -> 1..31 bits) *)
  let cnt_field = select instr 6 2 in
  let init_rem = mux2 (cnt_field ==:. 0) (of_int ~width:5 31) (cnt_field -:. 1) in
  let out_advance = out_phase_done &: ~:stuff_repeat in
  let out_multi_capable = is_out_stream |: is_out_crcn in
  (* Multi-bit hold: cnt=1 (init_rem=0) executes 1 phase (100% legacy compatible, except stuff_repeat);
     cnt=2..31 or cnt=0(32) holds across all N bits (and both half-bit phases when eff_2phase=1). *)
  let out_multi_req = out_multi_capable &: (init_rem <>:. 0) in
  let out_hold =
    is_out
    &: ( stuff_repeat
         |: (out_multi_req &: ((out_rem.value <>:. 0) |: ~:out_advance |: vdd)
             &: ~:((out_rem.value ==:. 1) &: out_advance)) )
  in
  (* Wait: trace out_rem carefully!
     - If cnt=1 (init_rem=0) & 1-phase & !stuff_repeat: out_rem=0, init_rem=0, out_advance=1 -> out_hold=0 (finishes in 1 tick!)
     - If cnt=1 (init_rem=0) & 2-phase:
         Phase 0: out_rem=0, out_advance=0 -> out_hold=1 (stays for Phase 1; out_rem stays 0!)
         Phase 1: out_rem=0, init_rem=0, out_advance=1 -> out_hold=0 (finishes!)
     - If cnt=N>1 (init_rem=N-1):
         Bit 0 (out_rem=0):
           If 2-phase Phase 0: out_advance=0 -> out_hold=1, out_rem stays 0!
           On bit 0 out_advance=1: out_hold=1, loads out_rem <= init_rem (N-1)!
         Bits 1..N-2 (out_rem = N-1 down to 2):
           out_hold=1, decrements out_rem on out_advance=1!
         Bit N-1 (last bit, out_rem = 1):
           If 2-phase Phase 0: out_advance=0 -> out_hold=1, out_rem stays 1!
           On last bit out_advance=1: out_hold=0 (finishes!), out_rem <= 0!
     Let's double check: on bit 0 when N=2 (init_rem=1), out_rem=0, so ~(out_rem==1) is TRUE -> out_hold=1, loads out_rem<=1.
     Then on bit 1, out_rem==1 and out_advance=1 -> out_hold=0, clears out_rem<=0!
     EXACT for N=1, N=2, ..., N=32 in both 1-phase and 2-phase AND with stuff_repeat! *)

  let in_destuff_drop = eff_stuff_active &: stuff_hit &: bit instr 0 &: ~:eff_2phase in
  let in_advance = in_sym_done &: ~:in_destuff_drop in
  let in_multi_req = is_in_stream &: (init_rem <>:. 0) in
  let in_hold =
    is_in
    &: in_multi_req
    &: ~:((in_rem.value ==:. 1) &: in_advance)
  in
  let multi_hold = out_hold |: in_hold in

  (* Branch detection (to suppress speculative instruction fetch on taken branch) *)
  let is_jmp_taken =
    exec_en &: (opcode ==:. 0) &: jmp_taken &: ~:(bit instr 12 &: (ret_sp.value ==:. 2))
  in
  let is_ret_taken =
    exec_en &: (opcode ==:. 5) &: (select instr 9 7 ==:. 4) &: (ret_sp.value <>:. 0)
  in
  let is_out_pc = is_out &: (out_dst ==:. 4) in
  let branch_taken = is_jmp_taken |: is_ret_taken |: is_out_pc in

  (* Next ISR value for IN PINS / IN SDA auto-push *)
  let in_bit_for_shift = mux2 (in_src ==:. 5) (bit i.pins_in 6) in_eff_bit in
  let next_isr_shift =
    mux2 shift_r (in_bit_for_shift @: select isr.value 7 1) (select isr.value 6 0 @: in_bit_for_shift)
  in
  let in_autopush_fire =
    is_in &: is_in_stream &: in_advance &: autopush_en &: (isr_bits_cnt.value ==:. 7)
  in

  (* Split-use Hard SRAM Packet Buffer: explicit ST_PKT/LD_PKT + auto-push ST_PKT + background auto-pull prefetch *)
  let is_pkt_st = exec_en &: (opcode ==:. 4) &: ~:(bit instr 9) &: (select instr 6 4 ==:. 6) in
  let is_pkt_ld = exec_en &: (opcode ==:. 4) &: bit instr 9 &: (select instr 6 4 ==:. 6) in
  let is_apush_st = in_autopush_fire &: autopush_pkt in

  (* Instruction fetch request:
     Fetch next instruction when:
       (a) no valid instruction is in pipeline (~cur_valid), OR
       (b) current instruction is completing this cycle (exec_en & ~multi_hold & ~branch_taken & ~is_pkt_ld & ~is_pkt_st & ~is_apush_st)
     Note: never fetch when explicit/auto-push SRAM data access is active. *)
  let want_code_fetch =
    active
    &: ~:pace_stall
    &: ~:(pkt_rd_wait.value)
    &: ~:is_pkt_st
    &: ~:is_pkt_ld
    &: ~:is_apush_st
    &: ( ~:cur_valid
         |: (exec_en &: ~:multi_hold &: ~:branch_taken) )
  in
  (* Background SRAM prefetch for autopull_src=1 whenever SRAM port is free *)
  let pkt_pref_issue =
    active
    &: autopull_en
    &: autopull_src
    &: ~:(pkt_pref_valid.value)
    &: ~:(pkt_pref_wait.value)
    &: ~:(pkt_rd_wait.value)
    &: ~:is_pkt_st
    &: ~:is_pkt_ld
    &: ~:is_apush_st
    &: ~:want_code_fetch
  in

  let sram_data_req = is_pkt_st |: is_pkt_ld |: is_apush_st |: pkt_pref_issue in
  let sram_data_we = is_pkt_st |: is_apush_st in
  let sram_data_addr = of_int ~width:2 3 @: dptr.value in  (* 384..511, provably disjoint from pc < 384 *)
  let sram_data_wdata = zero 8 @: mux2 is_apush_st next_isr_shift isr.value in

  (* F1: Atomic combinational FIFO handshake (explicit + auto-pull + auto-push) *)
  let ap_fifo_pop =
    is_out &: ap_need_byte &: ~:autopull_src &: out_advance &: ~:(i.tx_fifo_empty)
  in
  let tx_fifo_pop =
    (exec_en &: (opcode ==:. 4) &: bit instr 9 &: (select instr 6 4 ==:. 0) &: ~:(i.tx_fifo_empty))
    |: ap_fifo_pop
  in
  let ap_fifo_push = in_autopush_fire &: ~:autopush_pkt &: ~:(i.rx_fifo_full) in
  let rx_fifo_push =
    (exec_en &: (opcode ==:. 4) &: ~:(bit instr 9) &: (select instr 6 4 ==:. 0) &: ~:(i.rx_fifo_full))
    |: ap_fifo_push
  in
  let rx_fifo_din = mux2 ap_fifo_push next_isr_shift isr.value in

  let sram_ren = want_code_fetch in
  let sram_addr = pc.value in
  let pc_dbg = pc.value in
  let pc_next_clamped = mux2 (pc.value >=:. 383) (zero 9) (pc.value +:. 1) in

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
           ; ir <--. 0
           ; ir_valid <--. 0
           ; ir_is_code <--. 0
           ; dout_is_code <--. 0
           ; dptr <--. 0
           ; pkt_rd_wait <--. 0
           ; pkt_pref_valid <--. 0
           ; pkt_pref_wait <--. 0
           ; pkt_pref_data <--. 0
           ; dly_cnt <--. 0
           ; out_rem <--. 0
           ; in_rem <--. 0
           ; osr_bits_rem <--. 0
           ; isr_bits_cnt <--. 0
           ; crc_bit_idx <--. 0
           ; tx_underrun <--. 0
           ; rx_overrun <--. 0
           ; bad_exec_sticky <--. 0
           ; ret_sp <--. 0
           ; stack_ovf <--. 0
           ; manch_phase <--. 0
           ; nrzi_state <--. 0
           ; rx_p0 <--. 0
           ; irq_out <--. 0
           ; nco_acc <--. 0
           ; pins_in_prev <-- i.pins_in
           ; rx_pin_prev <-- i.rx_pin_in
           ; edge_rise_latched <--. 0
           ; edge_fall_latched <--. 0
           ]
           @ List.init 6 ~f:(fun k -> pout.(k) <--. 0)
           @ List.init 2 ~f:(fun k -> poe.(k) <--. 0))
          [ pins_in_prev <-- i.pins_in
          ; rx_pin_prev <-- i.rx_pin_in
          ; when_ bad_exec [ bad_exec_sticky <--. 1 ]

          ; (* (A) SRAM code-vs-data qualifier & 1-cycle SRAM response capture ALWAYS run before stalls *)
            dout_is_code <-- (sram_ren &: ~:sram_data_req &: (sram_addr <:. 384))
          ; when_ dout_is_code.value
              [ ir <-- i.sram_dout
              ; ir_valid <--. 1
              ; ir_is_code <--. 1
              ]
          ; when_ pkt_pref_issue [ pkt_pref_wait <--. 1 ]
          ; when_ pkt_pref_wait.value
              [ pkt_pref_data <-- select i.sram_dout 7 0
              ; pkt_pref_valid <--. 1
              ; dptr <-- (dptr.value +:. 1)
              ; pkt_pref_wait <--. 0
              ]
          ; when_ pkt_rd_wait.value
              [ osr <-- select i.sram_dout 7 0
              ; osr_bits_rem <--. 8
              ; dptr <-- (dptr.value +:. 1)
              ; pkt_rd_wait <--. 0
              ; ir_valid <--. 0
              ]
          ; (* Advance PC whenever an instruction fetch is issued *)
            when_ want_code_fetch [ pc <-- pc_next_clamped ]

          ; (* Fractional NCO / Edge-Sync DPLL *)
            if_ (dpll_res &: rx_edge)
              [ nco_acc <-- Jpe_crc.hex_const ~width:17 "08000" ]
              [ nco_acc <-- ((gnd @: select nco_acc.value 15 0) +: (gnd @: i.clkdiv_inc)) ]

          ; (* (B) Pace stall, delay countdown, and instruction execution *)
            if_ pace_stall
              [ edge_rise_latched
                <-- (edge_rise_latched.value |: (i.pins_in &: ~:(pins_in_prev.value)))
              ; edge_fall_latched
                <-- (edge_fall_latched.value |: (~:(i.pins_in) &: pins_in_prev.value))
              ]
              [ edge_rise_latched <--. 0
              ; edge_fall_latched <--. 0
              ; if_ (dly_cnt.value <>:. 0)
                  [ dly_cnt <-- (dly_cnt.value -:. 1) ]
                  [ when_ exec_en
                      [ (* Clear ir_valid when instruction finishes (next fetch provides fresh code) *)
                        when_ (~:multi_hold) [ ir_valid <--. 0 ]
                      ; (* Side-set drives pout[1], pout[2:1], pout[3:1] *)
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
                                      ; ir_valid <--. 0
                                      ]
                                  ]
                              ]
                          ; (* 3'b001: WAIT (met) *)
                            of_int ~width:3 1, []
                          ; (* 3'b010: IN (supports multi-bit cnt=N, auto-push, and rx_pin_sel) *)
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
                              ; (* Multi-bit IN counter update *)
                                when_ (is_in_stream &: in_advance)
                                  [ if_ (in_rem.value ==:. 0)
                                      [ when_ (init_rem <>:. 0) [ in_rem <-- init_rem ] ]
                                      [ in_rem <-- (in_rem.value -:. 1) ]
                                  ]
                              ; when_ in_advance
                                  [ switch in_src
                                      [ of_int ~width:3 0,
                                          [ isr <-- next_isr_shift
                                          ; when_ autopush_en
                                              [ if_ (isr_bits_cnt.value ==:. 7)
                                                  [ isr_bits_cnt <--. 0
                                                  ; if_ autopush_pkt
                                                      [ dptr <-- (dptr.value +:. 1) ]
                                                      [ when_ i.rx_fifo_full [ rx_overrun <--. 1 ] ]
                                                  ]
                                                  [ isr_bits_cnt <-- (isr_bits_cnt.value +:. 1) ]
                                              ]
                                          ]
                                      ; of_int ~width:3 1, [ isr <-- reg_x.value ]
                                      ; of_int ~width:3 2, [ isr <-- reg_y.value ]
                                      ; of_int ~width:3 3, [ isr <-- select crc_val 7 0 ]
                                      ; of_int ~width:3 4,
                                          [ isr <-- (select isr.value 5 0 @: i.rx_hist_pair) ]
                                      ; of_int ~width:3 5,
                                          [ isr <-- next_isr_shift
                                          ; when_ autopush_en
                                              [ if_ (isr_bits_cnt.value ==:. 7)
                                                  [ isr_bits_cnt <--. 0
                                                  ; if_ autopush_pkt
                                                      [ dptr <-- (dptr.value +:. 1) ]
                                                      [ when_ i.rx_fifo_full [ rx_overrun <--. 1 ] ]
                                                  ]
                                                  [ isr_bits_cnt <-- (isr_bits_cnt.value +:. 1) ]
                                              ]
                                          ]
                                      ; of_int ~width:3 6, [ isr <-- i.pins_in ]
                                      ; of_int ~width:3 7, [ isr <-- i.pins_in ]
                                      ]
                                  ]
                              ]
                          ; (* 3'b011: OUT (supports multi-bit cnt=N, auto-pull FIFO/SRAM, and PINS_CRCN) *)
                            of_int ~width:3 3,
                              [ when_ (bit instr 0)
                                  [ if_ eff_2phase
                                      [ manch_phase <-- ~:(manch_phase.value)
                                      ; when_ manch_phase.value [ nrzi_state <-- enc_out_bit ]
                                      ]
                                      [ nrzi_state <-- enc_out_bit ]
                                  ]
                              ; (* Multi-bit OUT counter update *)
                                when_ (out_multi_capable &: out_advance)
                                  [ if_ (out_rem.value ==:. 0)
                                      [ when_ (init_rem <>:. 0) [ out_rem <-- init_rem ] ]
                                      [ out_rem <-- (out_rem.value -:. 1) ]
                                  ]
                              ; switch out_dst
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
                                      [ pc <-- mux2 (osr.value >=:. 384) (zero 9) (gnd @: osr.value)
                                      ; ir_valid <--. 0
                                      ]
                                  ; of_int ~width:3 5,
                                      List.init 6 ~f:(fun k -> pout.(k) <-- bit osr.value k)
                                  ; of_int ~width:3 6,
                                      [ (* PINS_CRCN: drive ~crc_val directly with zero loop/ALU overhead *)
                                        pout.(0) <-- out_eff_bit
                                      ; when_ usb_diff
                                          [ poe.(0) <--. 1
                                          ; poe.(1) <--. 1
                                          ; pout.(4) <-- out_eff_bit
                                          ; pout.(5) <-- ~:out_eff_bit
                                          ]
                                      ]
                                  ; of_int ~width:3 7,
                                      List.init 6 ~f:(fun k -> pout.(k) <-- bit osr.value k)
                                  ]
                              ; (* Shift OSR / consume auto-pull byte / advance CRC cursor *)
                                when_ out_advance
                                  [ if_ is_out_crcn
                                      [ crc_bit_idx <-- (crc_bit_idx.value +:. 1) ]
                                      [ if_ ap_need_byte
                                          [ if_ ap_valid
                                              [ osr <--
                                                  mux2 shift_r
                                                    (gnd @: select ap_byte 7 1)
                                                    (select ap_byte 6 0 @: gnd)
                                              ; osr_bits_rem <--. 7
                                              ; when_ autopull_src [ pkt_pref_valid <--. 0 ]
                                              ]
                                              [ tx_underrun <--. 1
                                              ; osr <--. 0
                                              ; osr_bits_rem <--. 0
                                              ]
                                          ]
                                          [ osr <--
                                              mux2
                                                shift_r
                                                (gnd @: select osr.value 7 1)
                                                (select osr.value 6 0 @: gnd)
                                          ; when_ (osr_bits_rem.value <>:. 0)
                                              [ osr_bits_rem <-- (osr_bits_rem.value -:. 1) ]
                                          ]
                                      ]
                                  ]
                              ]
                          ; (* 3'b100: FIFO PUSH / PULL *)
                            of_int ~width:3 4,
                              [ if_ (bit instr 9)
                                  [ switch (select instr 6 4)
                                      [ of_int ~width:3 0,
                                          [ when_ (~:(i.tx_fifo_empty))
                                              [ osr <-- i.tx_fifo_dout
                                              ; osr_bits_rem <--. 8
                                              ]
                                          ]
                                      ; of_int ~width:3 1, [ osr <-- i.mbox_in; osr_bits_rem <--. 8 ]
                                      ; of_int ~width:3 2, [ osr <-- select crc_val 7 0; osr_bits_rem <--. 8 ]
                                      ; of_int ~width:3 3, [ osr <-- select crc_val 15 8; osr_bits_rem <--. 8 ]
                                      ; of_int ~width:3 4, [ osr <-- select crc_val 23 16; osr_bits_rem <--. 8 ]
                                      ; of_int ~width:3 5, [ osr <-- select crc_val 31 24; osr_bits_rem <--. 8 ]
                                      ; of_int ~width:3 6,
                                          [ (* LD_PKT: 1-cycle SRAM read from 384+dptr; ir_valid cleared *)
                                            pkt_rd_wait <--. 1
                                          ; ir_valid <--. 0
                                          ]
                                      ; of_int ~width:3 7, [ osr <--. 0; osr_bits_rem <--. 8 ]
                                      ]
                                  ]
                                  [ when_ (select instr 6 4 ==:. 0) [ isr_bits_cnt <--. 0 ]
                                  ; when_ (select instr 6 4 ==:. 1) [ mbox_out <-- isr.value ]
                                  ; when_ (select instr 6 4 ==:. 6)
                                      [ (* ST_PKT: 1-cycle SRAM write to 384+dptr; ir_valid cleared *)
                                        dptr <-- (dptr.value +:. 1)
                                      ; ir_valid <--. 0
                                      ]
                                  ]
                              ]
                          ; (* 3'b101: ALU / RET *)
                            of_int ~width:3 5,
                              [ switch (select instr 9 7)
                                  [ of_int ~width:3 0, [ reg_x <-- alu_res ]
                                  ; of_int ~width:3 1, [ reg_y <-- alu_res ]
                                  ; of_int ~width:3 2, [ isr <-- alu_res; isr_bits_cnt <--. 0 ]
                                  ; of_int ~width:3 3, [ osr <-- alu_res; osr_bits_rem <--. 8 ]
                                  ; of_int ~width:3 4,
                                      [ when_ (ret_sp.value <>:. 0)
                                          [ pc <-- ret_stack_0.value
                                          ; ret_stack_0 <-- ret_stack_1.value
                                          ; ret_sp <-- (ret_sp.value -:. 1)
                                          ; ir_valid <--. 0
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
                                  [ of_int ~width:3 0, [ crc_bit_idx <--. 0 ]
                                  ; of_int ~width:3 1,
                                      [ nco_acc <-- Jpe_crc.hex_const ~width:17 "08000" ]
                                  ; of_int ~width:3 2, []
                                  ; of_int ~width:3 3, [ nrzi_state <-- bit instr 0 ]
                                  ; of_int ~width:3 4, [ manch_phase <-- bit instr 0 ]
                                  ; of_int ~width:3 5,
                                      [ dptr <-- select instr 6 0
                                      ; pkt_pref_valid <--. 0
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
  ; tx_underrun = tx_underrun.value
  ; rx_overrun = rx_overrun.value
  ; bad_exec_sticky = bad_exec_sticky.value
  ; pc_dbg
  }
;;

let hierarchical ?instance scope i =
  let module H = Hierarchy.In_scope (I) (O) in
  H.hierarchical ~scope ~name:"jpe_pee" ?instance create i
;;
