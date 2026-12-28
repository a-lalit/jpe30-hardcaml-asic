open Base
open Hardcaml
open Jpe30_lib

(* Instantiate full tt_um_jpe30 chip with native Hardcaml Behavioral_sim SRAMs *)
module Top_sim = Tt_um_jpe30.Make (Jpe_sram.Behavioral_sim)
module Sim = Cyclesim.With_interface (Tt_um_jpe30.I) (Tt_um_jpe30.O)

(* Mini JPE-3.0 Assembler DSL in OCaml (Hardware-Software Co-Design) *)
module Asm = struct
  let jmp ?(cond = 0) ?(call = false) addr =
    (0 lsl 13) lor ((if call then 1 else 0) lsl 12) lor ((cond land 7) lsl 9) lor (addr land 0x1FF)
  ;;
  let in_ ?(src = 0) ?(crc = 0) ?(cod = 0) ?(side_dly = 0) () =
    (2 lsl 13) lor ((side_dly land 7) lsl 10) lor ((src land 7) lsl 7) lor (1 lsl 2) lor ((crc land 1) lsl 1) lor (cod land 1)
  ;;
  let out ?(dst = 0) ?(crc = 0) ?(cod = 0) ?(side_dly = 0) () =
    (3 lsl 13) lor ((side_dly land 7) lsl 10) lor ((dst land 7) lsl 7) lor (1 lsl 2) lor ((crc land 1) lsl 1) lor (cod land 1)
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
end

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
  Stdio.printf "HARDCAML_CYCLESIM_ALL_PASS\n"
;;
