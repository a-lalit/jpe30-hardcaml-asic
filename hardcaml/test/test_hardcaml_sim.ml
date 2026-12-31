open Base
open Hardcaml
open Jpe30_lib

(* Instantiate full tt_um_jpe30 chip with native Hardcaml Behavioral_sim SRAMs *)
module Top_sim = Tt_um_jpe30.Make (Jpe_sram.Behavioral_sim)
module Sim = Cyclesim.With_interface (Tt_um_jpe30.I) (Tt_um_jpe30.O)
module Pee_sim = Cyclesim.With_interface (Jpe_pee.I) (Jpe_pee.O)

(* Mini JPE-3.2 Assembler DSL in OCaml (Hardware-Software Co-Design) *)
module Asm = struct
  let jmp ?(cond = 0) ?(call = false) addr =
    (0 lsl 13) lor ((if call then 1 else 0) lsl 12) lor ((cond land 7) lsl 9) lor (addr land 0x1FF)
  ;;
  let in_ ?(src = 0) ?(cnt = 1) ?(crc = 0) ?(cod = 0) ?(side_dly = 0) () =
    (2 lsl 13) lor ((side_dly land 7) lsl 10) lor ((src land 7) lsl 7) lor ((cnt land 31) lsl 2) lor ((crc land 1) lsl 1) lor (cod land 1)
  ;;
  let out ?(dst = 0) ?(cnt = 1) ?(crc = 0) ?(cod = 0) ?(side_dly = 0) () =
    (3 lsl 13) lor ((side_dly land 7) lsl 10) lor ((dst land 7) lsl 7) lor ((cnt land 31) lsl 2) lor ((crc land 1) lsl 1) lor (cod land 1)
  ;;
  let fifo ~pull ?(block = 1) ?(sel = 0) ?(side_dly = 0) () =
    (4 lsl 13) lor ((side_dly land 7) lsl 10) lor ((if pull then 1 else 0) lsl 9) lor ((block land 1) lsl 8) lor ((sel land 7) lsl 4)
  ;;
  let alu ~dst ~op ~src ?(side_dly = 0) () =
    (5 lsl 13) lor ((side_dly land 7) lsl 10) lor ((dst land 7) lsl 7) lor ((op land 7) lsl 4) lor ((src land 7) lsl 1)
  ;;
  let set ~dst ~imm5 ?(side_dly = 0) () =
    (6 lsl 13) lor ((side_dly land 7) lsl 10) lor ((dst land 7) lsl 7) lor ((imm5 land 0x1F) lsl 2)
  ;;
  let ret ?(side_dly = 0) () =
    (5 lsl 13) lor ((side_dly land 7) lsl 10) lor (4 lsl 7)
  ;;
end

(* ============================================================================
   Independent OCaml Instruction-Level Reference Model for JPE-3.2 PEE
   Used for randomized differential lockstep verification against Cyclesim.
   ============================================================================ *)
module Ref_pee = struct
  type t =
    { mutable pc : int
    ; mutable ir : int
    ; mutable ir_valid : bool
    ; mutable dout_is_code : bool
    ; mutable dly_cnt : int
    ; mutable pkt_rd_wait : bool
    ; mutable x : int
    ; mutable y : int
    ; mutable osr : int
    ; mutable isr : int
    ; mutable dptr : int
    ; mutable pins_out0 : int
    ; mutable pins_out1 : int
    ; mutable pins_oe : int
    ; mutable sram_dout : int
    ; mutable sp : int
    ; stack : int array
    ; sram : int array
    ; tx_q : int Queue.t
    ; rx_q : int Queue.t
    }

  let create prog tx_bytes =
    let sram = Array.create ~len:512 0 in
    Array.iteri prog ~f:(fun i w -> if i < 384 then sram.(i) <- w land 0xFFFF);
    let tx_q = Queue.create () in
    List.iter tx_bytes ~f:(fun b -> Queue.enqueue tx_q (b land 0xFF));
    { pc = 0
    ; ir = 0
    ; ir_valid = false
    ; dout_is_code = false
    ; dly_cnt = 0
    ; pkt_rd_wait = false
    ; x = 0
    ; y = 0
    ; osr = 0
    ; isr = 0
    ; dptr = 0
    ; pins_out0 = 0
    ; pins_out1 = 0
    ; pins_oe = 0
    ; sram_dout = 0
    ; sp = 0
    ; stack = Array.create ~len:2 0
    ; sram
    ; tx_q
    ; rx_q = Queue.create ()
    }
  ;;

  let clamp_pc p = if p >= 384 then 0 else p land 0x1FF

  let step (m : t) =
    let cur_valid = m.dout_is_code || m.ir_valid in
    let instr = if m.dout_is_code then m.sram_dout else m.ir in
    let op = (instr lsr 13) land 7 in
    let dly = (instr lsr 10) land 7 in
    let fld_a = (instr lsr 7) land 7 in
    let fld_b = (instr lsr 4) land 7 in
    let fld_c = (instr lsr 1) land 7 in
    let imm5 = (instr lsr 2) land 0x1F in
    let addr = instr land 0x1FF in
    let is_fifo = op = 4 in
    let fifo_pull = ((instr lsr 9) land 1) = 1 in
    let fifo_blk = ((instr lsr 8) land 1) = 1 in
    let tx_empty = Queue.is_empty m.tx_q in
    let rx_full = Queue.length m.rx_q >= 16 in
    let is_fblock =
      cur_valid && is_fifo && fifo_blk && fld_b = 0 && (if fifo_pull then tx_empty else rx_full)
    in
    let stall = (m.dly_cnt <> 0) || is_fblock in
    let exec_en = (not m.pkt_rd_wait) && cur_valid && not stall in
    let is_st_pkt = exec_en && is_fifo && (not fifo_pull) && fld_b = 6 in
    let is_ld_pkt = exec_en && is_fifo && fifo_pull && fld_b = 6 in
    let sram_data_req = is_st_pkt || is_ld_pkt in
    let data_addr = 384 + (m.dptr land 0x7F) in

    (* Branch check *)
    let cond = (instr lsr 9) land 7 in
    let is_call = ((instr lsr 12) land 1) = 1 in
    let do_jmp =
      exec_en && op = 0 && (not (is_call && m.sp = 2)) &&
      match cond with
      | 0 -> true
      | 1 -> m.x = 0
      | 2 -> m.x <> 0
      | 3 -> m.y = 0
      | 4 -> m.y <> 0
      | _ -> false
    in
    let do_ret = exec_en && op = 5 && fld_a = 4 && m.sp > 0 in
    let branch_taken = do_jmp || do_ret in
    let want_code_fetch =
      (not m.pkt_rd_wait) && (not is_st_pkt) && (not is_ld_pkt)
      && ((not cur_valid) || (exec_en && not branch_taken))
    in

    (* Next SRAM dout *)
    let next_sram_dout =
      if sram_data_req then (
        if is_st_pkt then (
          m.sram.(data_addr) <- m.isr land 0xFF;
          m.sram_dout
        ) else
          m.sram.(data_addr)
      ) else if want_code_fetch then
        m.sram.(m.pc)
      else
        m.sram_dout
    in

    (* Sequential updates matching jpe_pee.ml *)
    let prev_dout_is_code = m.dout_is_code in
    let prev_sram_dout = m.sram_dout in
    let prev_pkt_rd_wait = m.pkt_rd_wait in
    m.dout_is_code <- want_code_fetch && (m.pc < 384);
    if prev_dout_is_code then (
      m.ir <- prev_sram_dout;
      m.ir_valid <- true
    );
    if prev_pkt_rd_wait then (
      m.osr <- prev_sram_dout land 0xFF;
      m.dptr <- (m.dptr + 1) land 0x7F;
      m.pkt_rd_wait <- false;
      m.ir_valid <- false
    );
    if want_code_fetch then m.pc <- clamp_pc (m.pc + 1);

    if m.dly_cnt <> 0 then
      m.dly_cnt <- m.dly_cnt - 1
    else if exec_en then (
      if op <> 0 then m.dly_cnt <- dly;
      (match op with
       | 0 ->
         if cond = 2 && m.x <> 0 then m.x <- (m.x - 1) land 0xFF;
         if cond = 4 && m.y <> 0 then m.y <- (m.y - 1) land 0xFF;
         if do_jmp then (
           if is_call && m.sp < 2 then (
             m.stack.(m.sp) <- clamp_pc m.pc;
             m.sp <- m.sp + 1
           );
           m.ir_valid <- false;
           m.pc <- clamp_pc addr
         )
       | 3 ->
         let prev_osr = m.osr in
         let out_bit = prev_osr land 1 in
         m.osr <- (prev_osr lsr 1) land 0xFF;
         (match fld_a with
          | 0 -> m.pins_out0 <- out_bit
          | 1 -> m.pins_oe <- (m.pins_oe land 2) lor (1 - out_bit)
          | 2 -> m.x <- prev_osr
          | 3 -> m.y <- prev_osr
          | _ -> ())
       | 4 ->
         if fifo_pull then (
           if fld_b = 0 then (
             if not tx_empty then m.osr <- Queue.dequeue_exn m.tx_q
           ) else if fld_b = 6 then (
             m.pkt_rd_wait <- true;
             m.ir_valid <- false
           )
         ) else (
           if fld_b = 0 then (
             if not rx_full then Queue.enqueue m.rx_q (m.isr land 0xFF)
           ) else if fld_b = 6 then (
             m.dptr <- (m.dptr + 1) land 0x7F;
             m.ir_valid <- false
           )
         )
       | 5 ->
         if fld_a = 4 then (
           if do_ret then (
             m.sp <- m.sp - 1;
             m.ir_valid <- false;
             m.pc <- clamp_pc m.stack.(m.sp)
           )
         ) else (
           let src_v =
             match fld_c with 0 -> m.x | 1 -> m.y | 2 -> m.isr | 3 -> m.osr | _ -> 0
           in
           let bitrev8 v =
             let r = ref 0 in
             for b = 0 to 7 do
               if ((v lsr b) land 1) = 1 then r := !r lor (1 lsl (7 - b))
             done;
             !r
           in
           let res =
             (match fld_b with
              | 0 -> src_v
              | 1 -> lnot src_v
              | 2 -> m.x lxor src_v
              | 3 -> m.x land src_v
              | 4 -> src_v + 1
              | 5 -> src_v - 1
              | 6 -> bitrev8 src_v
              | _ -> src_v)
             land 0xFF
           in
           match fld_a with
           | 0 -> m.x <- res | 1 -> m.y <- res | 2 -> m.isr <- res | 3 -> m.osr <- res
           | _ -> ())
       | 6 ->
         (match fld_a with
          | 0 -> m.pins_out0 <- imm5 land 1; m.pins_out1 <- (imm5 lsr 1) land 1
          | 1 ->
            if ((imm5 lsr 2) land 1) = 1 then
              m.pins_oe <- (m.pins_oe land 1) lor ((imm5 land 2))
            else
              m.pins_oe <- imm5 land 3
          | 2 -> m.x <- imm5
          | 3 -> m.y <- imm5
          | _ -> ())
       | 7 ->
         if do_ret then (
           m.sp <- m.sp - 1;
           m.ir_valid <- false;
           m.pc <- clamp_pc m.stack.(m.sp)
         )
       | _ -> ())
    );
    m.sram_dout <- next_sram_dout
  ;;
end

let run_lockstep_fuzzer () =
  let scope = Scope.create ~flatten_design:true () in
  let sim = Pee_sim.create (Jpe_pee.create scope) in
  let i = Cyclesim.inputs sim in
  let o = Cyclesim.outputs sim in
  let ob = Cyclesim.outputs ~clock_edge:Before sim in

  (* Deterministic PRNG (LCG) for reproducible CI fuzzing *)
  let rng_state = ref 0x20270118 in
  let rand n =
    rng_state := ((!rng_state * 1103515245) + 12345) land 0x7FFFFFFF;
    Int.rem (!rng_state lsr 16) n
  in

  let num_progs = 50 in
  let cycles_per_prog = 120 in
  let total_rx_checked = ref 0 in
  let total_st_pkt = ref 0 in
  let total_ld_pkt = ref 0 in

  for prog_idx = 0 to num_progs - 1 do
    let prog_len = 24 in
    let prog = Array.create ~len:prog_len 0 in
    for pc = 0 to prog_len - 1 do
      let dly = rand 8 in
      let kind = rand 11 in
      prog.(pc) <-
        match kind with
        | 0 | 1 ->
          let dst = rand 4 in
          Asm.set ~dst ~imm5:(rand 32) ~side_dly:dly ()
        | 2 | 3 ->
          let dst = rand 4 in
          let src = rand 4 in
          let op = rand 8 in
          Asm.alu ~dst ~op ~src ~side_dly:dly ()
        | 4 ->
          (* ST_PKT with random delay *)
          Asm.fifo ~pull:false ~block:0 ~sel:6 ~side_dly:dly ()
        | 5 ->
          (* LD_PKT with random delay 0..7 — directly stresses PR #2 regression class *)
          Asm.fifo ~pull:true ~block:0 ~sel:6 ~side_dly:dly ()
        | 6 ->
          (* Non-blocking TX FIFO PULL *)
          Asm.fifo ~pull:true ~block:0 ~sel:0 ~side_dly:dly ()
        | 7 ->
          (* Non-blocking RX FIFO PUSH *)
          Asm.fifo ~pull:false ~block:0 ~sel:0 ~side_dly:dly ()
        | 8 ->
          (* OUT cnt=1 to pins/oe *)
          Asm.out ~dst:(rand 4) ~cnt:1 ~side_dly:dly ()
        | 9 ->
          (* RET *)
          Asm.ret ~side_dly:dly ()
        | _ ->
          (* Conditional or unconditional JMP inside [0, prog_len-1] *)
          let cond = rand 5 in
          let target = rand prog_len in
          Asm.jmp ~cond ~call:(rand 3 = 0) target
    done;

    (* Seed packet buffer with adversarial bytes including 0x07 (JMP 7) *)
    let tx_bytes = List.init 16 ~f:(fun _ -> rand 256) in
    let ref_m = Ref_pee.create prog tx_bytes in
    let dut_sram = Array.copy ref_m.sram in
    for k = 0 to 127 do
      let v = if Int.rem k 4 = 0 then 0x07 else rand 256 in
      ref_m.sram.(384 + k) <- v;
      dut_sram.(384 + k) <- v
    done;
    let dut_tx_q = Queue.copy ref_m.tx_q in
    let dut_rx_q = Queue.create () in
    let dut_sram_dout = ref 0 in

    (* Reset DUT *)
    Cyclesim.reset sim;
    i.rst_n := Bits.gnd;
    i.run_en := Bits.gnd;
    i.soft_rst := Bits.gnd;
    i.cfg_reg := Bits.of_int ~width:16 0x0004; (* shift_r=1, ss_bits=0, unpaced *)
    i.clkdiv_inc := Bits.zero 16;
    i.codec_ext := Bits.zero 8;
    i.lut_cfg := Bits.of_int ~width:8 0xCC;
    i.crc_width_ext := Bits.zero 8;
    i.crc_poly := Bits.zero 32;
    i.crc_seed := Bits.zero 32;
    i.sram_dout := Bits.zero 16;
    i.tx_fifo_dout := Bits.zero 8;
    i.tx_fifo_empty := Bits.vdd;
    i.rx_fifo_full := Bits.gnd;
    i.pins_in := Bits.zero 8;
    i.rx_pin_in := Bits.gnd;
    i.rx_hist_pair := Bits.zero 2;
    i.se0_detect := Bits.gnd;
    i.bus_collision := Bits.gnd;
    i.mbox_in := Bits.zero 8;
    for _ = 1 to 3 do Cyclesim.cycle sim done;
    i.rst_n := Bits.vdd;
    i.run_en := Bits.vdd;

    for cyc = 0 to cycles_per_prog - 1 do
      i.sram_dout := Bits.of_int ~width:16 !dut_sram_dout;
      i.tx_fifo_empty := if Queue.is_empty dut_tx_q then Bits.vdd else Bits.gnd;
      i.tx_fifo_dout := Bits.of_int ~width:8 (Option.value (Queue.peek dut_tx_q) ~default:0);
      i.rx_fifo_full := if Queue.length dut_rx_q >= 16 then Bits.vdd else Bits.gnd;
      Cyclesim.cycle_before_clock_edge sim;

      let bad_exec = Bits.to_int !(ob.bad_exec_sticky) in
      let pc_dut = Bits.to_int !(ob.pc_dbg) in
      if bad_exec <> 0 then
        failwith (Printf.sprintf "Lockstep prog %d cyc %d: bad_exec_sticky=1!" prog_idx cyc);
      if pc_dut >= 384 then
        failwith (Printf.sprintf "Lockstep prog %d cyc %d: pc=%d >= 384!" prog_idx cyc pc_dut);

      let pop = Bits.to_int !(ob.tx_fifo_pop) = 1 in
      let push = Bits.to_int !(ob.rx_fifo_push) = 1 in
      let rx_din = Bits.to_int !(ob.rx_fifo_din) in
      let dreq = Bits.to_int !(ob.sram_data_req) = 1 in
      let dwe = Bits.to_int !(ob.sram_data_we) = 1 in
      let daddr = Bits.to_int !(ob.sram_data_addr) in
      let dwdata = Bits.to_int !(ob.sram_data_wdata) in
      let sren = Bits.to_int !(ob.sram_ren) = 1 in
      let saddr = Bits.to_int !(ob.sram_addr) in

      let next_dout =
        if dreq then (
          if dwe then (
            dut_sram.(daddr) <- dwdata;
            Int.incr total_st_pkt;
            !dut_sram_dout
          ) else (
            Int.incr total_ld_pkt;
            dut_sram.(daddr)
          )
        ) else if sren then
          dut_sram.(saddr)
        else
          !dut_sram_dout
      in

      if pop && not (Queue.is_empty dut_tx_q) then ignore (Queue.dequeue_exn dut_tx_q);
      if push && Queue.length dut_rx_q < 16 then Queue.enqueue dut_rx_q rx_din;

      Cyclesim.cycle_at_clock_edge sim;
      Cyclesim.cycle_after_clock_edge sim;
      dut_sram_dout := next_dout;

      (* Step independent OCaml reference model *)
      Ref_pee.step ref_m;

      (* Check architectural state lockstep *)
      let dut_oe = Bits.to_int !(o.pins_oe) in
      let dut_p0 = Bits.to_int !(o.pins_out) land 1 in
      let dut_p1 = (Bits.to_int !(o.pins_out) lsr 1) land 1 in
      let pc_after = Bits.to_int !(o.pc_dbg) in
      if pc_after <> ref_m.pc || dut_oe <> ref_m.pins_oe || dut_p0 <> ref_m.pins_out0 || dut_p1 <> ref_m.pins_out1 then
        failwith
          (Printf.sprintf
             "Lockstep mismatch prog=%d cyc=%d: pc DUT=%d REF=%d | pins DUT=(oe=%d p0=%d p1=%d) REF=(oe=%d p0=%d p1=%d) prog2=0x%04X prog3=0x%04X prog4=0x%04X ref_y=%d ref_osr=%d"
             prog_idx cyc pc_after ref_m.pc dut_oe dut_p0 dut_p1 ref_m.pins_oe ref_m.pins_out0 ref_m.pins_out1 prog.(2) prog.(3) prog.(4) ref_m.y ref_m.osr)
    done;

    (* Verify RX FIFO and entire SRAM[384..511] packet buffer match 100% *)
    let dut_rx = Queue.to_list dut_rx_q in
    let ref_rx = Queue.to_list ref_m.rx_q in
    if not (List.equal Int.equal dut_rx ref_rx) then
      failwith
        (Printf.sprintf "Lockstep RX FIFO mismatch prog=%d: DUT=%d items REF=%d items"
           prog_idx (List.length dut_rx) (List.length ref_rx));
    total_rx_checked := !total_rx_checked + List.length dut_rx;
    for k = 384 to 511 do
      if dut_sram.(k) <> ref_m.sram.(k) then
        failwith
          (Printf.sprintf "Lockstep SRAM[%d] mismatch prog=%d: DUT=0x%04X REF=0x%04X"
             k prog_idx dut_sram.(k) ref_m.sram.(k))
    done
  done;
  Stdio.printf
    "CYCLESIM TEST 4 PASS: OCaml Reference-Model Lockstep Fuzzer (%d random programs x %d cycles, %d RX bytes, %d ST_PKT, %d LD_PKT, 0 mismatches, bad_exec=0)\n"
    num_progs cycles_per_prog !total_rx_checked !total_st_pkt !total_ld_pkt
;;

let () =
  let scope = Scope.create ~flatten_design:true () in
  let sim = Sim.create (Top_sim.create scope) in
  let inputs = Cyclesim.inputs sim in
  let outputs = Cyclesim.outputs sim in

  let cur_ui = ref 0x01 in
  let cur_uio = ref 0x00 in
  let hook : (unit -> unit) ref = ref (fun () -> ()) in

  let tick () =
    inputs.ui_in := Bits.of_int ~width:8 !cur_ui;
    inputs.uio_in := Bits.of_int ~width:8 !cur_uio;
    inputs.ena := Bits.vdd;
    Cyclesim.cycle sim;
    !hook ()
  in

  let reset_chip () =
    inputs.rst_n := Bits.gnd;
    cur_ui := 0x01;
    cur_uio := 0x00;
    for _ = 1 to 6 do tick () done;
    inputs.rst_n := Bits.vdd;
    for _ = 1 to 6 do tick () done
  in

  let spi_xfer_byte tx =
    let rx = ref 0 in
    for bit_i = 7 downto 0 do
      let mosi = (tx lsr bit_i) land 1 in
      cur_uio := (!cur_uio land 0xFE) lor mosi;
      cur_ui := !cur_ui land (lnot 0x02);
      for _ = 1 to 6 do tick () done;
      cur_ui := !cur_ui lor 0x02;
      for _ = 1 to 6 do tick () done;
      let miso = (Bits.to_int !(outputs.uio_out) lsr 1) land 1 in
      rx := (!rx lsl 1) lor miso
    done;
    cur_ui := !cur_ui land (lnot 0x02);
    for _ = 1 to 4 do tick () done;
    !rx
  in

  let host_write reg data =
    cur_ui := !cur_ui land (lnot 0x01);
    for _ = 1 to 5 do tick () done;
    ignore (spi_xfer_byte (0x80 lor (reg land 0x7F)));
    ignore (spi_xfer_byte (data land 0xFF));
    cur_ui := !cur_ui lor 0x01;
    for _ = 1 to 6 do tick () done
  in

  let host_read reg =
    cur_ui := !cur_ui land (lnot 0x01);
    for _ = 1 to 5 do tick () done;
    ignore (spi_xfer_byte (reg land 0x7F));
    let v = spi_xfer_byte 0x00 in
    cur_ui := !cur_ui lor 0x01;
    for _ = 1 to 6 do tick () done;
    v
  in

  let load_sram sram_id words =
    host_write 0x00 0x10;
    host_write 0x08 0x00;
    host_write 0x09 ((sram_id land 1) lsl 1);
    cur_ui := !cur_ui land (lnot 0x01);
    for _ = 1 to 5 do tick () done;
    ignore (spi_xfer_byte (0x80 lor 0x0C));
    List.iter words ~f:(fun w ->
      ignore (spi_xfer_byte (w land 0xFF));
      ignore (spi_xfer_byte ((w lsr 8) land 0xFF)));
    cur_ui := !cur_ui lor 0x01;
    for _ = 1 to 6 do tick () done
  in

  reset_chip ();

  (* 1. Host SPI + Behavioral_sim SRAM write/readback *)
  let test_prog = [ 0xC004; 0x8300; 0xC11C; 0x6004 ] in
  load_sram 0 test_prog;
  List.iteri test_prog ~f:(fun addr exp ->
    host_write 0x08 (addr land 0xFF);
    host_write 0x09 (0x80 lor ((addr lsr 8) land 1));
    for _ = 1 to 6 do tick () done;
    let lo = host_read 0x0A in
    let hi = host_read 0x0B in
    let got = (hi lsl 8) lor lo in
    if got <> exp then failwith (Printf.sprintf "SRAM0[%d] mismatch: got 0x%04X exp 0x%04X" addr got exp));
  Stdio.printf "CYCLESIM TEST 1 PASS: Host SPI + Behavioral_sim SRAM0 write/readback (4/4 words)\n";

  (* 2. Program PEE0 with cycle-exact UART 8N1 TX firmware (bit_dly=5 -> 8 cyc/bit) *)
  let bit_dly = 5 in
  let uart_prog =
    [ Asm.set ~dst:0 ~imm5:1 ()
    ; Asm.fifo ~pull:true ~block:1 ()
    ; Asm.set ~dst:0 ~imm5:0 ~side_dly:(bit_dly + 1) ()
    ; Asm.set ~dst:2 ~imm5:7 ()
    ; Asm.out ~dst:0 ~side_dly:bit_dly ()
    ; Asm.jmp ~cond:2 4
    ; Asm.alu ~dst:1 ~op:0 ~src:1 ()
    ; Asm.set ~dst:0 ~imm5:1 ~side_dly:(bit_dly + 2) ()
    ; Asm.set ~dst:4 ~imm5:1 ()
    ; Asm.jmp ~cond:0 1
    ]
  in
  load_sram 0 uart_prog;
  host_write 0x10 0x04; (* shift_r=1, ss_bits=0 *)
  host_write 0x11 0x00;
  host_write 0x20 (Char.to_int 'H');
  host_write 0x20 (Char.to_int 'C');
  let samples = ref [] in
  hook := (fun () ->
    let tx = (Bits.to_int !(outputs.uo_out) lsr 1) land 1 in
    samples := tx :: !samples);
  host_write 0x00 0x01; (* run PEE0 *)
  for _ = 1 to 260 do tick () done;
  hook := (fun () -> ());
  let wave = Array.of_list (List.rev !samples) in
  let decoded = ref [] in
  let idx = ref 1 in
  while !idx < Array.length wave - 80 do
    if wave.(!idx - 1) = 1 && wave.(!idx) = 0 then (
      let b = ref 0 in
      for bit_i = 0 to 7 do
        let sample_pos = !idx + 12 + (bit_i * 8) in
        if sample_pos < Array.length wave then
          b := !b lor (wave.(sample_pos) lsl bit_i)
      done;
      decoded := Char.of_int_exn !b :: !decoded;
      idx := !idx + 76
    ) else
      Int.incr idx
  done;
  let uart_str = String.of_char_list (List.rev !decoded) in
  if not (String.equal uart_str "HC") then
    failwith (Printf.sprintf "UART Cyclesim mismatch: got %S expected \"HC\"" uart_str);
  Stdio.printf "CYCLESIM TEST 2 PASS: Live UART 8N1 TX decoded %S (0.00%% baud error, 8 cyc/bit)\n" uart_str;

  (* 3. Hot-reprogram the EXACT SAME PEE0 into SPI Mode 0 Master (MSB-first, side-set SCK) *)
  let spi_prog =
    [ Asm.fifo ~pull:true ~block:1 ~side_dly:0 ()
    ; Asm.set ~dst:2 ~imm5:7 ~side_dly:0 ()
    ; Asm.out ~dst:0 ~side_dly:3 ()
    ; Asm.in_ ~src:0 ~side_dly:6 ()
    ; Asm.jmp ~cond:2 2
    ; Asm.fifo ~pull:false ~block:0 ~side_dly:0 ()
    ; Asm.set ~dst:4 ~imm5:1 ~side_dly:0 ()
    ; Asm.jmp ~cond:0 7
    ]
  in
  load_sram 0 spi_prog;
  host_write 0x10 0x01; (* ss_bits=1, shift_r=0 (MSB-first) *)
  host_write 0x11 0x00;
  host_write 0x20 0xA5;
  let prev_sck = ref 0 in
  let spi_rx = ref 0 in
  let spi_edges = ref 0 in
  hook := (fun () ->
    let uo = Bits.to_int !(outputs.uo_out) in
    let mosi = (uo lsr 1) land 1 in
    let sck = (uo lsr 2) land 1 in
    if !prev_sck = 0 && sck = 1 && !spi_edges < 8 then (
      spi_rx := (!spi_rx lsl 1) lor mosi;
      Int.incr spi_edges
    );
    prev_sck := sck);
  host_write 0x00 0x01; (* run PEE0 *)
  for _ = 1 to 140 do tick () done;
  hook := (fun () -> ());
  if !spi_edges <> 8 || !spi_rx <> 0xA5 then
    failwith (Printf.sprintf "SPI Cyclesim mismatch: edges=%d rx=0x%02X" !spi_edges !spi_rx);
  Stdio.printf "CYCLESIM TEST 3 PASS: Hot-reprogrammed same silicon to SPI Mode 0 Master -> MOSI=0x%02X (%d/8 SCK edges)\n" !spi_rx !spi_edges;

  (* 4. Independent OCaml Reference-Model Lockstep Fuzzer (50 random programs x 120 cycles) *)
  run_lockstep_fuzzer ();

  Stdio.printf "HARDCAML_CYCLESIM_ALL_PASS\n"
;;
